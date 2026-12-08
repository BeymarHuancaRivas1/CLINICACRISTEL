from functools import wraps
from datetime import date, datetime

from flask import abort, flash, redirect, url_for
from flask_login import current_user

from app.extensions import db
from app.models import Actividad


def rol_requerido(*roles):
    """Restringe una vista a uno o más roles."""
    def deco(f):
        @wraps(f)
        def wrapper(*a, **kw):
            if not current_user.is_authenticated:
                return redirect(url_for("auth.login"))
            if current_user.rol not in roles:
                abort(403)
            return f(*a, **kw)
        return wrapper
    return deco


def registrar(mensaje, modulo="general", commit=False):
    uid = current_user.id if current_user and current_user.is_authenticated else None
    db.session.add(Actividad(usuario_id=uid, mensaje=mensaje, modulo=modulo))
    if commit:
        db.session.commit()


def parse_fecha(valor):
    if not valor:
        return None
    try:
        return datetime.strptime(valor, "%Y-%m-%d").date()
    except ValueError:
        return None


MESES = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"]
MESES_LARGO = ["enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto",
               "septiembre", "octubre", "noviembre", "diciembre"]
DIAS = ["Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado", "Domingo"]
DIAS_CORTO = ["LUN", "MAR", "MIÉ", "JUE", "VIE", "SÁB", "DOM"]


def fecha_corta(d):
    if not d:
        return "—"
    return f"{d.day:02d} {MESES[d.month - 1]} {d.year}"


def fecha_larga(d):
    if not d:
        return "—"
    return f"{DIAS[d.weekday()]}, {d.day} de {MESES_LARGO[d.month - 1]} de {d.year}"


def mes_anio(d):
    return f"{MESES_LARGO[d.month - 1]} de {d.year}" if d else ""


def hace(dt):
    if not dt:
        return ""
    s = int((datetime.now() - dt).total_seconds())
    if s < 60:
        return "Hace un momento"
    if s < 3600:
        return f"Hace {s // 60} min"
    if s < 86400:
        return f"Hace {s // 3600} h"
    dias = s // 86400
    return "Ayer" if dias == 1 else f"Hace {dias} días"


def saludo():
    h = datetime.now().hour
    return "Buenos días" if h < 12 else ("Buenas tardes" if h < 19 else "Buenas noches")


HORARIOS = [f"{h:02d}:{m:02d}" for h in range(8, 19) for m in (0, 30)]


def notificar(usuario_id, titulo, mensaje=None, url=None, icono="bi-bell"):
    """Crea un aviso interno para un usuario (no hace commit)."""
    if not usuario_id:
        return
    from app.models import Notificacion
    db.session.add(Notificacion(usuario_id=usuario_id, titulo=titulo, mensaje=mensaje, url=url, icono=icono))


def notificar_rol(rol, titulo, mensaje=None, url=None, icono="bi-bell"):
    """Avisa a todos los usuarios activos de un rol (admin o doctor)."""
    from app.models import Usuario
    for (uid,) in db.session.query(Usuario.id).filter_by(rol=rol, activo=True).all():
        notificar(uid, titulo, mensaje, url, icono)


def notificar_paciente(paciente, titulo, mensaje=None, endpoint=None, icono="bi-bell"):
    """Avisa al paciente solo si tiene cuenta en línea."""
    if paciente and paciente.usuario_id:
        notificar(paciente.usuario_id, titulo, mensaje, url_for(endpoint) if endpoint else None, icono)


def siguiente_numero(modelo, inicio):
    """Número correlativo para documentos (recibos, recetas, consentimientos)."""
    from sqlalchemy import func
    ultimo = db.session.query(func.max(modelo.id)).scalar() or 0
    return str(inicio + ultimo + 1)


def dinero(v):
    """Formato monetario boliviano: 1.250,50"""
    try:
        v = float(v or 0)
    except (TypeError, ValueError):
        v = 0
    entero, dec = f"{v:,.2f}".split(".")
    return f"Bs {entero.replace(',', '.')},{dec}"
