
import csv
import io
from collections import Counter, defaultdict
from datetime import date, datetime, timedelta

from flask import Blueprint, render_template, request, redirect, url_for, flash, abort, Response, jsonify
from flask_login import current_user
from sqlalchemy import or_, func

from app.extensions import db
from app.models import (Paciente, Tratamiento, Pago, Servicio, Medicamento, Receta, RecetaItem, Proveedor,
                        Insumo, MovimientoInventario, Gasto, Consentimiento, DiaNoLaborable,
                        METODOS_PAGO, CATEGORIAS_INSUMO, CATEGORIAS_GASTO, TIPOS_MOVIMIENTO, AREAS)
from app.utils import (rol_requerido, registrar, parse_fecha, notificar_rol, notificar_paciente,
                       siguiente_numero, dinero, MESES)

bp = Blueprint("gestion", __name__, template_folder="templates")


@bp.before_request
@rol_requerido("admin", "doctor")
def proteger():
    pass


def solo(*roles):
    if current_user.rol not in roles:
        abort(403)


def _float(v, defecto=0.0):
    try:
        return float(str(v).replace(",", "."))
    except (TypeError, ValueError):
        return defecto


def _volver(defecto):
    return redirect(request.form.get("volver") or request.referrer or defecto)


def _csv(nombre, cabecera, filas):
    out = io.StringIO()
    w = csv.writer(out, delimiter=";")
    w.writerow(cabecera)
    w.writerows(filas)
    registrar(f"Exportó {nombre} a Excel (CSV)", "reportes", commit=True)
    return Response("﻿" + out.getvalue(), mimetype="text/csv",
                    headers={"Content-Disposition": f"attachment; filename={nombre}_{date.today().isoformat()}.csv"})


def _meses(n):
    hoy = date.today().replace(day=1)
    y, m, out = hoy.year, hoy.month, []
    for _ in range(n):
        out.append((y, m))
        m -= 1
        if m == 0:
            y, m = y - 1, 12
    return list(reversed(out))


def saldo_paciente(p):
    
    costo = sum(t.costo or 0 for t in p.tratamientos if t.estado != "suspendido")
    pagado = sum(x.monto for x in p.pagos if not x.anulado)
    return {"costo": costo, "pagado": pagado, "saldo": max(0, costo - pagado), "a_favor": max(0, pagado - costo)}


def pagado_tratamiento(t):
    return sum(x.monto for x in t.pagos if not x.anulado)


@bp.route("/caja")
def caja():
    hoy = date.today()
    desde = parse_fecha(request.args.get("desde")) or hoy.replace(day=1)
    hasta = parse_fecha(request.args.get("hasta")) or hoy
    metodo = request.args.get("metodo", "")
    q = request.args.get("q", "").strip()
    query = Pago.query.join(Paciente).filter(Pago.fecha >= desde, Pago.fecha <= hasta)
    if metodo:
        query = query.filter(Pago.metodo == metodo)
    if q:
        like = f"%{q}%"
        query = query.filter(or_(Paciente.nombres.ilike(like), Paciente.apellidos.ilike(like),
                                 Paciente.ci.ilike(like), Pago.numero.ilike(like)))
    pagos = query.order_by(Pago.fecha.desc(), Pago.id.desc()).all()
    validos = [x for x in pagos if not x.anulado]
    por_metodo = Counter()
    for x in validos:
        por_metodo[x.metodo] += x.monto
    stats = {
        "total": sum(x.monto for x in validos),
        "hoy": sum(x.monto for x in Pago.query.filter_by(fecha=hoy, anulado=False)),
        "cantidad": len(validos),
        "anulados": len(pagos) - len(validos),
    }
    if request.args.get("exportar"):
        return _csv("caja", ["Recibo", "Fecha", "Paciente", "CI", "Concepto", "Método", "Monto (Bs)", "Estado"],
                    [[x.numero, x.fecha.isoformat(), x.paciente.nombre_completo, x.paciente.ci or "", x.concepto or "",
                      x.metodo_nombre, f"{x.monto:.2f}", "Anulado" if x.anulado else "Válido"] for x in pagos])
    pacientes = Paciente.query.filter_by(activo=True).order_by(Paciente.apellidos, Paciente.nombres).all()
    # Pacientes con saldo pendiente (deudores)
    deudores = []
    for p in Paciente.query.all():
        s = saldo_paciente(p)
        if s["saldo"] > 0 and s["pagado"] > 0:
            deudores.append((p, s))
    deudores.sort(key=lambda x: -x[1]["saldo"])
    return render_template("gestion/caja.html", pagos=pagos, stats=stats, por_metodo=por_metodo, desde=desde,
                           hasta=hasta, metodo=metodo, q=q, pacientes=pacientes, deudores=deudores[:8],
                           METODOS=METODOS_PAGO, hoy=hoy, preseleccion=request.args.get("paciente", type=int))


@bp.route("/caja/paciente/<int:pid>.json")
def caja_paciente_json(pid):
    """Tratamientos y saldo de un paciente (para el formulario de cobro)."""
    p = db.session.get(Paciente, pid) or abort(404)
    trats = [{"id": t.id, "texto": f"{t.descripcion}{' · Pieza ' + t.pieza if t.pieza and t.pieza != '—' else ''}",
              "costo": t.costo or 0, "pagado": pagado_tratamiento(t),
              "saldo": max(0, (t.costo or 0) - pagado_tratamiento(t))}
             for t in p.tratamientos if t.estado != "suspendido"]
    s = saldo_paciente(p)
    return jsonify(tratamientos=trats, saldo=s["saldo"], pagado=s["pagado"], costo=s["costo"])


@bp.route("/caja/nuevo", methods=["POST"])
def pago_nuevo():
    f = request.form
    p = db.session.get(Paciente, f.get("paciente_id", type=int) or 0)
    monto = _float(f.get("monto"))
    if not p:
        flash("Selecciona un paciente.", "error")
    elif monto <= 0:
        flash("El monto debe ser mayor a cero.", "error")
    elif f.get("metodo") not in METODOS_PAGO:
        flash("Método de pago no válido.", "error")
    else:
        t = db.session.get(Tratamiento, f.get("tratamiento_id", type=int) or 0)
        if t and t.paciente_id != p.id:
            t = None
        pago = Pago(paciente=p, tratamiento=t, monto=round(monto, 2), metodo=f["metodo"],
                    fecha=parse_fecha(f.get("fecha")) or date.today(),
                    concepto=(f.get("concepto") or "").strip() or (t.descripcion if t else "Pago a cuenta"),
                    numero=siguiente_numero(Pago, 1000), registrado_por=current_user.id)
        db.session.add(pago)
        registrar(f"Registró el pago N° {pago.numero} de {p.nombre_completo} por {dinero(pago.monto)}", "caja")
        notificar_paciente(p, "Pago registrado", f"Recibo N° {pago.numero} por {dinero(pago.monto)}",
                           "paciente.pagos", "bi-cash-coin")
        db.session.commit()
        flash(f"Pago registrado. Recibo N° {pago.numero}.", "success")
        return redirect(url_for("gestion.recibo", pid=pago.id))
    return _volver(url_for("gestion.caja"))


@bp.route("/caja/<int:pid>/recibo")
def recibo(pid):
    pago = db.session.get(Pago, pid) or abort(404)
    return render_template("gestion/recibo.html", pago=pago, s=saldo_paciente(pago.paciente),
                           volver=request.args.get("volver") or url_for("gestion.caja"))


@bp.route("/caja/<int:pid>/anular", methods=["POST"])
def pago_anular(pid):
    pago = db.session.get(Pago, pid) or abort(404)
    if pago.anulado:
        flash("Ese pago ya estaba anulado.", "info")
    else:
        pago.anulado = True
        pago.motivo_anulacion = (request.form.get("motivo") or "").strip() or "Sin motivo"
        registrar(f"Anuló el recibo N° {pago.numero} de {pago.paciente.nombre_completo}", "caja")
        db.session.commit()
        flash(f"Recibo N° {pago.numero} anulado.", "success")
    return _volver(url_for("gestion.caja"))



@bp.route("/gastos", methods=["GET", "POST"])
def gastos():
    solo("admin")
    if request.method == "POST":
        f = request.form
        monto = _float(f.get("monto"))
        if not f.get("descripcion") or monto <= 0:
            flash("Describe el gasto e indica un monto mayor a cero.", "error")
        else:
            g = Gasto(fecha=parse_fecha(f.get("fecha")) or date.today(), categoria=f.get("categoria"),
                      descripcion=f["descripcion"].strip(), monto=round(monto, 2), comprobante=f.get("comprobante"),
                      proveedor_id=f.get("proveedor_id", type=int) or None, usuario_id=current_user.id)
            db.session.add(g)
            registrar(f"Registró el gasto '{g.descripcion}' por {dinero(g.monto)}", "gastos")
            db.session.commit()
            flash("Gasto registrado.", "success")
        return redirect(url_for("gestion.gastos"))

    hoy = date.today()
    desde = parse_fecha(request.args.get("desde")) or hoy.replace(day=1)
    hasta = parse_fecha(request.args.get("hasta")) or hoy
    cat = request.args.get("categoria", "")
    query = Gasto.query.filter(Gasto.fecha >= desde, Gasto.fecha <= hasta)
    if cat:
        query = query.filter_by(categoria=cat)
    items = query.order_by(Gasto.fecha.desc(), Gasto.id.desc()).all()
    if request.args.get("exportar"):
        return _csv("gastos", ["Fecha", "Categoría", "Descripción", "Proveedor", "Comprobante", "Monto (Bs)"],
                    [[g.fecha.isoformat(), g.categoria or "", g.descripcion, g.proveedor.nombre if g.proveedor else "",
                      g.comprobante or "", f"{g.monto:.2f}"] for g in items])
    por_cat = Counter()
    for g in items:
        por_cat[g.categoria or "Otros"] += g.monto
    total_gastos = sum(g.monto for g in items)
    total_ingresos = sum(x.monto for x in Pago.query.filter(Pago.fecha >= desde, Pago.fecha <= hasta, Pago.anulado.is_(False)))

    # Balance de los últimos 6 meses
    balance = []
    for y, m in _meses(6):
        ini = date(y, m, 1)
        fin = date(y + (m == 12), (m % 12) + 1, 1)
        ing = db.session.query(func.coalesce(func.sum(Pago.monto), 0)).filter(
            Pago.fecha >= ini, Pago.fecha < fin, Pago.anulado.is_(False)).scalar()
        egr = db.session.query(func.coalesce(func.sum(Gasto.monto), 0)).filter(Gasto.fecha >= ini, Gasto.fecha < fin).scalar()
        balance.append((f"{MESES[m - 1].capitalize()} {str(y)[2:]}", float(ing), float(egr)))
    tope = max([max(i, e) for _, i, e in balance] + [1])
    return render_template("gestion/gastos.html", items=items, por_cat=por_cat.most_common(), desde=desde, hasta=hasta,
                           cat=cat, total_gastos=total_gastos, total_ingresos=total_ingresos, balance=balance,
                           tope=tope, CATEGORIAS=CATEGORIAS_GASTO, hoy=hoy,
                           proveedores=Proveedor.query.filter_by(activo=True).order_by(Proveedor.nombre).all())


@bp.route("/gastos/<int:gid>/eliminar", methods=["POST"])
def gasto_eliminar(gid):
    solo("admin")
    g = db.session.get(Gasto, gid) or abort(404)
    registrar(f"Eliminó el gasto '{g.descripcion}' ({dinero(g.monto)})", "gastos")
    db.session.delete(g)
    db.session.commit()
    flash("Gasto eliminado.", "success")
    return _volver(url_for("gestion.gastos"))



@bp.route("/servicios", methods=["GET", "POST"])
def servicios():
    if request.method == "POST":
        solo("admin")
        f = request.form
        s = db.session.get(Servicio, f.get("id", type=int) or 0) or Servicio()
        codigo = (f.get("codigo") or "").strip().upper() or None
        if not f.get("nombre"):
            flash("El nombre del servicio es obligatorio.", "error")
        elif codigo and Servicio.query.filter(Servicio.codigo == codigo, Servicio.id != (s.id or 0)).first():
            flash("Ese código ya está en uso.", "error")
        else:
            nuevo = s.id is None
            s.codigo, s.nombre, s.area = codigo, f["nombre"].strip(), f.get("area")
            s.precio, s.sesiones = _float(f.get("precio")), f.get("sesiones", 1, type=int)
            s.duracion, s.descripcion = f.get("duracion", 30, type=int), f.get("descripcion")
            s.activo = bool(f.get("activo")) if not nuevo else True
            db.session.add(s)
            registrar(f"{'Creó' if nuevo else 'Editó'} el servicio '{s.nombre}' ({dinero(s.precio)})", "servicios")
            db.session.commit()
            flash("Servicio guardado.", "success")
        return redirect(url_for("gestion.servicios", area=request.args.get("area", "")))
    area = request.args.get("area", "")
    query = Servicio.query
    if area:
        query = query.filter_by(area=area)
    items = query.order_by(Servicio.area, Servicio.nombre).all()
    if request.args.get("exportar"):
        return _csv("aranceles", ["Código", "Servicio", "Área", "Sesiones", "Duración (min)", "Precio (Bs)", "Activo"],
                    [[s.codigo or "", s.nombre, s.area or "", s.sesiones, s.duracion, f"{s.precio:.2f}",
                      "Sí" if s.activo else "No"] for s in items])
    editar = db.session.get(Servicio, request.args.get("editar", type=int) or 0)
    return render_template("gestion/servicios.html", items=items, area=area, editar=editar)


@bp.route("/servicios.json")
def servicios_json():
    return jsonify([{"id": s.id, "nombre": s.nombre, "area": s.area, "precio": s.precio, "sesiones": s.sesiones}
                    for s in Servicio.query.filter_by(activo=True).order_by(Servicio.nombre)])



@bp.route("/proveedores", methods=["GET", "POST"])
def proveedores():
    solo("admin")
    if request.method == "POST":
        f = request.form
        pv = db.session.get(Proveedor, f.get("id", type=int) or 0) or Proveedor()
        if not f.get("nombre"):
            flash("El nombre del proveedor es obligatorio.", "error")
        else:
            nuevo = pv.id is None
            for k in ("nombre", "nit", "contacto", "telefono", "email", "direccion", "rubro"):
                setattr(pv, k, (f.get(k) or "").strip() or None)
            pv.activo = bool(f.get("activo")) if not nuevo else True
            db.session.add(pv)
            registrar(f"{'Registró' if nuevo else 'Editó'} al proveedor {pv.nombre}", "inventario")
            db.session.commit()
            flash("Proveedor guardado.", "success")
        return redirect(url_for("gestion.proveedores"))
    items = Proveedor.query.order_by(Proveedor.activo.desc(), Proveedor.nombre).all()
    editar = db.session.get(Proveedor, request.args.get("editar", type=int) or 0)
    return render_template("gestion/proveedores.html", items=items, editar=editar)



@bp.route("/inventario")
def inventario():
    cat = request.args.get("categoria", "")
    filtro = request.args.get("filtro", "")
    q = request.args.get("q", "").strip()
    query = Insumo.query.filter_by(activo=True)
    if cat:
        query = query.filter_by(categoria=cat)
    if q:
        query = query.filter(or_(Insumo.nombre.ilike(f"%{q}%"), Insumo.codigo.ilike(f"%{q}%")))
    items = query.order_by(Insumo.categoria, Insumo.nombre).all()
    if filtro == "bajo":
        items = [i for i in items if i.bajo_stock]
    elif filtro == "vencer":
        items = [i for i in items if i.por_vencer]
    todos = Insumo.query.filter_by(activo=True).all()
    stats = {"total": len(todos), "bajo": sum(1 for i in todos if i.bajo_stock),
             "vencer": sum(1 for i in todos if i.por_vencer),
             "valor": sum((i.stock or 0) * (i.costo_unitario or 0) for i in todos)}
    if request.args.get("exportar"):
        return _csv("inventario", ["Código", "Insumo", "Categoría", "Unidad", "Stock", "Stock mínimo",
                                   "Costo unit. (Bs)", "Valor (Bs)", "Vence", "Proveedor"],
                    [[i.codigo or "", i.nombre, i.categoria or "", i.unidad or "", f"{i.stock:g}", f"{i.stock_minimo:g}",
                      f"{i.costo_unitario:.2f}", f"{(i.stock or 0) * (i.costo_unitario or 0):.2f}",
                      i.vencimiento.isoformat() if i.vencimiento else "", i.proveedor.nombre if i.proveedor else ""]
                     for i in items])
    movs = MovimientoInventario.query.order_by(MovimientoInventario.fecha.desc()).limit(8).all()
    return render_template("gestion/inventario.html", items=items, stats=stats, cat=cat, filtro=filtro, q=q,
                           CATEGORIAS=CATEGORIAS_INSUMO, movs=movs, TIPOS=TIPOS_MOVIMIENTO,
                           pacientes=Paciente.query.filter_by(activo=True).order_by(Paciente.apellidos).all())


@bp.route("/inventario/nuevo", methods=["GET", "POST"])
@bp.route("/inventario/<int:iid>/editar", methods=["GET", "POST"])
def insumo_form(iid=None):
    solo("admin")
    i = db.session.get(Insumo, iid) if iid else None
    if iid and not i:
        abort(404)
    if request.method == "POST":
        f = request.form
        codigo = (f.get("codigo") or "").strip().upper() or None
        if not f.get("nombre"):
            flash("El nombre es obligatorio.", "error")
        elif codigo and Insumo.query.filter(Insumo.codigo == codigo, Insumo.id != (iid or 0)).first():
            flash("Ese código ya está en uso.", "error")
        else:
            nuevo = i is None
            if nuevo:
                i = Insumo(stock=0)
                db.session.add(i)
            i.codigo, i.nombre, i.categoria = codigo, f["nombre"].strip(), f.get("categoria")
            i.unidad = f.get("unidad") or "unidad"
            i.stock_minimo, i.costo_unitario = _float(f.get("stock_minimo")), _float(f.get("costo_unitario"))
            i.vencimiento = parse_fecha(f.get("vencimiento"))
            i.proveedor_id = f.get("proveedor_id", type=int) or None
            if nuevo and _float(f.get("stock_inicial")) > 0:
                cant = _float(f.get("stock_inicial"))
                i.stock = cant
                db.session.add(MovimientoInventario(insumo=i, tipo="entrada", cantidad=cant, stock_resultante=cant,
                                                    costo_unitario=i.costo_unitario, motivo="Stock inicial",
                                                    usuario_id=current_user.id))
            registrar(f"{'Registró' if nuevo else 'Editó'} el insumo {i.nombre}", "inventario")
            db.session.commit()
            flash("Insumo guardado.", "success")
            return redirect(url_for("gestion.kardex", iid=i.id))
    return render_template("gestion/insumo_form.html", i=i, f=request.form, CATEGORIAS=CATEGORIAS_INSUMO,
                           proveedores=Proveedor.query.filter_by(activo=True).order_by(Proveedor.nombre).all())


@bp.route("/inventario/<int:iid>/baja", methods=["POST"])
def insumo_baja(iid):
    solo("admin")
    i = db.session.get(Insumo, iid) or abort(404)
    i.activo = False
    registrar(f"Dio de baja el insumo {i.nombre}", "inventario")
    db.session.commit()
    flash("Insumo dado de baja (su historial se conserva).", "success")
    return redirect(url_for("gestion.inventario"))


@bp.route("/inventario/<int:iid>")
def kardex(iid):
    i = db.session.get(Insumo, iid) or abort(404)
    return render_template("gestion/kardex.html", i=i, TIPOS=TIPOS_MOVIMIENTO,
                           pacientes=Paciente.query.filter_by(activo=True).order_by(Paciente.apellidos).all())


@bp.route("/inventario/movimiento", methods=["POST"])
def movimiento():
    f = request.form
    i = db.session.get(Insumo, f.get("insumo_id", type=int) or 0) or abort(404)
    tipo = f.get("tipo")
    cant = _float(f.get("cantidad"))
    if tipo not in TIPOS_MOVIMIENTO:
        flash("Tipo de movimiento no válido.", "error")
    elif current_user.rol == "doctor" and tipo != "salida":
        abort(403)
    elif (tipo != "ajuste" and cant <= 0) or (tipo == "ajuste" and cant < 0):
        flash("Indica una cantidad válida.", "error")
    elif tipo == "salida" and cant > (i.stock or 0):
        flash(f"Stock insuficiente: solo hay {i.stock:g} {i.unidad}.", "error")
    else:
        antes = i.stock or 0
        if tipo == "entrada":
            i.stock = antes + cant
            if _float(f.get("costo_unitario")) > 0:
                i.costo_unitario = _float(f.get("costo_unitario"))
        elif tipo == "salida":
            i.stock = antes - cant
        else:  
            i.stock = cant
            cant = cant - antes
        db.session.add(MovimientoInventario(
            insumo=i, tipo=tipo, cantidad=cant, stock_resultante=i.stock, costo_unitario=i.costo_unitario,
            motivo=(f.get("motivo") or "").strip() or None, usuario_id=current_user.id,
            paciente_id=f.get("paciente_id", type=int) or None))
        registrar(f"{TIPOS_MOVIMIENTO[tipo][0]} de {abs(cant):g} {i.unidad} de {i.nombre}", "inventario")
        if i.bajo_stock and antes > (i.stock_minimo or 0):
            notificar_rol("admin", "Stock bajo", f"{i.nombre}: quedan {i.stock:g} {i.unidad}",
                          url_for("gestion.kardex", iid=i.id), "bi-box-seam")
        db.session.commit()
        flash("Movimiento registrado.", "success")
    return _volver(url_for("gestion.kardex", iid=i.id))



@bp.route("/medicamentos", methods=["GET", "POST"])
def medicamentos():
    if request.method == "POST":
        f = request.form
        m = db.session.get(Medicamento, f.get("id", type=int) or 0) or Medicamento()
        if not f.get("nombre"):
            flash("El nombre es obligatorio.", "error")
        else:
            nuevo = m.id is None
            for k in ("nombre", "presentacion", "concentracion", "grupo", "dosis_sugerida"):
                setattr(m, k, (f.get(k) or "").strip() or None)
            m.activo = bool(f.get("activo")) if not nuevo else True
            db.session.add(m)
            registrar(f"{'Añadió' if nuevo else 'Editó'} el medicamento {m.etiqueta}", "recetas")
            db.session.commit()
            flash("Medicamento guardado.", "success")
        return redirect(url_for("gestion.medicamentos"))
    q = request.args.get("q", "").strip()
    query = Medicamento.query
    if q:
        query = query.filter(or_(Medicamento.nombre.ilike(f"%{q}%"), Medicamento.grupo.ilike(f"%{q}%")))
    items = query.order_by(Medicamento.grupo, Medicamento.nombre).all()
    editar = db.session.get(Medicamento, request.args.get("editar", type=int) or 0)
    return render_template("gestion/medicamentos.html", items=items, q=q, editar=editar)



@bp.route("/recetas")
def recetas():
    solo("doctor")
    q = request.args.get("q", "").strip()
    query = Receta.query.join(Paciente)
    if q:
        like = f"%{q}%"
        query = query.filter(or_(Paciente.nombres.ilike(like), Paciente.apellidos.ilike(like),
                                 Paciente.ci.ilike(like), Receta.numero.ilike(like)))
    page = query.order_by(Receta.fecha.desc(), Receta.id.desc()).paginate(
        page=request.args.get("page", 1, type=int), per_page=15, error_out=False)
    return render_template("gestion/recetas.html", page=page, q=q)


@bp.route("/pacientes/<int:pid>/recetas/nueva", methods=["GET", "POST"])
def receta_nueva(pid):
    solo("doctor")
    p = db.session.get(Paciente, pid) or abort(404)
    if request.method == "POST":
        f = request.form
        filas = []
        for med, mid, dosis, frec, dur, via, cant in zip(
                f.getlist("medicamento"), f.getlist("medicamento_id"), f.getlist("dosis"), f.getlist("frecuencia"),
                f.getlist("duracion"), f.getlist("via"), f.getlist("cantidad")):
            if med.strip():
                filas.append(RecetaItem(medicamento=med.strip(), medicamento_id=int(mid) if mid.isdigit() else None,
                                        dosis=dosis or None, frecuencia=frec or None, duracion=dur or None,
                                        via=via or "Oral", cantidad=cant or None))
        if not filas:
            flash("Añade al menos un medicamento.", "error")
        else:
            r = Receta(paciente=p, doctor_id=current_user.id, numero=siguiente_numero(Receta, 500),
                       fecha=parse_fecha(f.get("fecha")) or date.today(), diagnostico=f.get("diagnostico"),
                       indicaciones=f.get("indicaciones"), items=filas)
            db.session.add(r)
            registrar(f"Emitió la receta N° {r.numero} para {p.nombre_completo}", "recetas")
            notificar_paciente(p, "Nueva receta", f"Receta N° {r.numero} con {len(filas)} medicamento(s)",
                               "paciente.recetas", "bi-capsule")
            db.session.commit()
            flash("Receta emitida.", "success")
            return redirect(url_for("gestion.receta_ver", rid=r.id))
    ultima = p.historias[0] if p.historias else None
    diag = ((ultima.datos or {}).get("diagnostico") if ultima else "") or ""
    meds = Medicamento.query.filter_by(activo=True).order_by(Medicamento.nombre).all()
    return render_template("gestion/receta_form.html", p=p, meds=meds, diag=diag, hoy=date.today(),
                           numero=siguiente_numero(Receta, 500))


@bp.route("/recetas/<int:rid>")
def receta_ver(rid):
    solo("doctor")
    r = db.session.get(Receta, rid) or abort(404)
    return render_template("gestion/receta_ver.html", r=r, p=r.paciente,
                           volver=url_for("doctor.expediente", pid=r.paciente_id, tab="recetas"))


@bp.route("/recetas/<int:rid>/eliminar", methods=["POST"])
def receta_eliminar(rid):
    solo("doctor")
    r = db.session.get(Receta, rid) or abort(404)
    pid = r.paciente_id
    registrar(f"Eliminó la receta N° {r.numero} de {r.paciente.nombre_completo}", "recetas")
    db.session.delete(r)
    db.session.commit()
    flash("Receta eliminada.", "success")
    return redirect(url_for("doctor.expediente", pid=pid, tab="recetas"))



PLANTILLAS_CONSENTIMIENTO = {
    "Exodoncia": ("Extracción de la pieza dental indicada bajo anestesia local.",
                  "Dolor e inflamación postoperatoria, sangrado, infección del alvéolo (alveolitis), "
                  "parestesia temporal o permanente del labio o lengua, fractura de raíces o de tabla ósea, "
                  "comunicación bucosinusal en piezas superiores.",
                  "Mantener la pieza con controles; tratamiento de conducto si es restaurable."),
    "Tratamiento de conducto": ("Eliminación del tejido pulpar, limpieza, conformación y obturación de los conductos radiculares.",
                                "Dolor postoperatorio, fractura de instrumentos dentro del conducto, perforaciones, "
                                "fractura de la pieza, necesidad de retratamiento o cirugía apical.",
                                "Extracción de la pieza dental."),
    "Anestesia local": ("Aplicación de anestésico local para realizar el procedimiento sin dolor.",
                        "Hematoma, mordedura accidental de labio o lengua mientras dura el efecto, reacción alérgica, "
                        "taquicardia transitoria, parestesia.",
                        "Realizar el procedimiento sin anestesia, cuando sea posible."),
    "Cirugía periodontal": ("Procedimiento quirúrgico sobre encías y hueso de soporte de los dientes.",
                            "Dolor, inflamación, sangrado, sensibilidad dental, retracción de encías, movilidad temporal.",
                            "Tratamiento periodontal no quirúrgico y controles periódicos."),
    "Ortodoncia": ("Colocación de aparatología fija o removible para corregir la posición de los dientes.",
                   "Molestias, aftas, descalcificaciones por mala higiene, reabsorción radicular, recidiva si no se usa contención.",
                   "No realizar tratamiento; tratamiento con alineadores."),
}


@bp.route("/pacientes/<int:pid>/consentimientos/nuevo", methods=["GET", "POST"])
def consentimiento_nuevo(pid):
    solo("doctor")
    p = db.session.get(Paciente, pid) or abort(404)
    if request.method == "POST":
        f = request.form
        if not f.get("procedimiento"):
            flash("Indica el procedimiento.", "error")
        else:
            t = db.session.get(Tratamiento, f.get("tratamiento_id", type=int) or 0)
            c = Consentimiento(paciente=p, tratamiento=t if t and t.paciente_id == p.id else None,
                               numero=siguiente_numero(Consentimiento, 200),
                               fecha=parse_fecha(f.get("fecha")) or date.today(),
                               procedimiento=f["procedimiento"].strip(), descripcion=f.get("descripcion"),
                               riesgos=f.get("riesgos"), alternativas=f.get("alternativas"),
                               responsable=f.get("responsable") or None, responsable_ci=f.get("responsable_ci") or None,
                               parentesco=f.get("parentesco") or None, aceptado=f.get("aceptado", "1") == "1")
            db.session.add(c)
            registrar(f"Generó el consentimiento N° {c.numero} ({c.procedimiento}) de {p.nombre_completo}", "historias")
            db.session.commit()
            flash("Consentimiento generado. Imprímelo para recoger las firmas.", "success")
            return redirect(url_for("gestion.consentimiento_ver", cid=c.id))
    return render_template("gestion/consentimiento_form.html", p=p, PLANTILLAS=PLANTILLAS_CONSENTIMIENTO,
                           hoy=date.today(), tratamientos=[t for t in p.tratamientos if t.estado != "suspendido"])


@bp.route("/consentimientos/<int:cid>")
def consentimiento_ver(cid):
    solo("doctor")
    c = db.session.get(Consentimiento, cid) or abort(404)
    return render_template("gestion/consentimiento_ver.html", c=c, p=c.paciente)


@bp.route("/consentimientos/<int:cid>/firmado", methods=["POST"])
def consentimiento_firmado(cid):
    solo("doctor")
    c = db.session.get(Consentimiento, cid) or abort(404)
    c.firmado = not c.firmado
    registrar(f"Marcó el consentimiento N° {c.numero} como {'firmado' if c.firmado else 'pendiente de firma'}", "historias")
    db.session.commit()
    flash("Estado de firma actualizado.", "success")
    return _volver(url_for("doctor.expediente", pid=c.paciente_id, tab="consentimientos"))



@bp.route("/calendario", methods=["GET", "POST"])
def calendario():
    solo("admin")
    if request.method == "POST":
        desde = parse_fecha(request.form.get("desde"))
        hasta = parse_fecha(request.form.get("hasta")) or desde
        motivo = (request.form.get("motivo") or "").strip() or "Clínica cerrada"
        if not desde or hasta < desde or (hasta - desde).days > 60:
            flash("Indica un rango de fechas válido (máximo 60 días).", "error")
        else:
            n = 0
            d = desde
            while d <= hasta:
                if not DiaNoLaborable.query.filter_by(fecha=d).first():
                    db.session.add(DiaNoLaborable(fecha=d, motivo=motivo))
                    n += 1
                d += timedelta(days=1)
            registrar(f"Registró {n} día(s) no laborable(s): {motivo}", "configuracion")
            db.session.commit()
            flash(f"{n} día(s) bloqueado(s) para citas.", "success")
        return redirect(url_for("gestion.calendario"))
    hoy = date.today()
    dias = DiaNoLaborable.query.order_by(DiaNoLaborable.fecha).all()
    from app.models import Cita
    choques = {d.id: Cita.query.filter_by(fecha=d.fecha).filter(Cita.estado.in_(["pendiente", "confirmada", "espera"])).count()
               for d in dias if d.fecha >= hoy}
    return render_template("gestion/calendario.html", futuros=[d for d in dias if d.fecha >= hoy],
                           pasados=[d for d in dias if d.fecha < hoy][-10:], choques=choques, hoy=hoy)


@bp.route("/calendario/<int:did>/eliminar", methods=["POST"])
def calendario_eliminar(did):
    solo("admin")
    d = db.session.get(DiaNoLaborable, did) or abort(404)
    registrar(f"Habilitó nuevamente el {d.fecha.strftime('%d/%m/%Y')}", "configuracion")
    db.session.delete(d)
    db.session.commit()
    flash("Día habilitado para citas.", "success")
    return redirect(url_for("gestion.calendario"))
