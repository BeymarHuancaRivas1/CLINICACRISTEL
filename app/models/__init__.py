from datetime import datetime, date

from flask_login import UserMixin
from werkzeug.security import generate_password_hash, check_password_hash

from app.extensions import db, login_manager

ROLES = {"admin": "Administrador", "doctor": "Odontólogo(a)", "paciente": "Paciente"}

AREAS = [
    "Historia Clínica", "Periodoncia", "Cirugía", "Operatoria", "Endodoncia",
    "Odontopediatría", "Prótesis Fija", "Prótesis Removible", "Ortodoncia", "Quirófano",
]

ESTADOS_CITA = {
    "pendiente": ("Por confirmar", "rose"),
    "confirmada": ("Confirmada", "green"),
    "espera": ("En espera", "amber"),
    "atendida": ("Atendida", "blue"),
    "cancelada": ("Cancelada", "gray"),
}

ESTADOS_TRATAMIENTO = {
    "planificado": ("Planificado", "amber"),
    "en_curso": ("En curso", "blue"),
    "completado": ("Completado", "green"),
    "suspendido": ("Suspendido", "gray"),
}


class Usuario(UserMixin, db.Model):
    __tablename__ = "usuarios"
    id = db.Column(db.Integer, primary_key=True)
    email = db.Column(db.String(120), unique=True, nullable=False, index=True)
    password_hash = db.Column(db.String(256), nullable=False)
    rol = db.Column(db.String(20), nullable=False, default="paciente")
    nombre = db.Column(db.String(120), nullable=False)
    telefono = db.Column(db.String(30))
    especialidad = db.Column(db.String(120))  # solo doctor
    activo = db.Column(db.Boolean, default=True)
    creado = db.Column(db.DateTime, default=datetime.now)
    ultimo_acceso = db.Column(db.DateTime)

    paciente = db.relationship("Paciente", back_populates="usuario", uselist=False)

    def set_password(self, pw):
        self.password_hash = generate_password_hash(pw)

    def check_password(self, pw):
        return check_password_hash(self.password_hash, pw)

    @property
    def rol_nombre(self):
        return ROLES.get(self.rol, self.rol)

    @property
    def inicial(self):
        return (self.nombre or "?")[0].upper()

    def is_active(self):  # Flask-Login
        return bool(self.activo)


@login_manager.user_loader
def load_user(uid):
    return db.session.get(Usuario, int(uid))


class Paciente(db.Model):
    __tablename__ = "pacientes"
    id = db.Column(db.Integer, primary_key=True)
    usuario_id = db.Column(db.Integer, db.ForeignKey("usuarios.id"), unique=True)
    nombres = db.Column(db.String(120), nullable=False)
    apellidos = db.Column(db.String(120), nullable=False)
    ci = db.Column(db.String(30), unique=True)
    fecha_nacimiento = db.Column(db.Date)
    sexo = db.Column(db.String(1))
    estado_civil = db.Column(db.String(30))
    grado_instruccion = db.Column(db.String(60))
    ocupacion = db.Column(db.String(80))
    direccion = db.Column(db.String(200))
    telefono = db.Column(db.String(30))
    emergencia_contacto = db.Column(db.String(120))
    emergencia_telefono = db.Column(db.String(30))
    activo = db.Column(db.Boolean, default=True)
    creado = db.Column(db.DateTime, default=datetime.now)

    usuario = db.relationship("Usuario", back_populates="paciente")
    citas = db.relationship("Cita", back_populates="paciente", cascade="all, delete-orphan",
                            order_by="desc(Cita.fecha), desc(Cita.hora)")
    historias = db.relationship("HistoriaClinica", back_populates="paciente",
                                cascade="all, delete-orphan", order_by="desc(HistoriaClinica.fecha)")
    fichas = db.relationship("FichaAdmision", back_populates="paciente",
                             cascade="all, delete-orphan", order_by="desc(FichaAdmision.fecha)")
    evoluciones = db.relationship("Evolucion", back_populates="paciente",
                                  cascade="all, delete-orphan", order_by="desc(Evolucion.fecha)")
    tratamientos = db.relationship("Tratamiento", back_populates="paciente",
                                   cascade="all, delete-orphan", order_by="desc(Tratamiento.creado)")
    odontograma = db.relationship("Odontograma", back_populates="paciente", uselist=False,
                                  cascade="all, delete-orphan")

    @property
    def nombre_completo(self):
        return f"{self.nombres} {self.apellidos}"

    @property
    def inicial(self):
        return self.nombres[0].upper() if self.nombres else "?"

    @property
    def edad(self):
        if not self.fecha_nacimiento:
            return None
        h = date.today()
        n = self.fecha_nacimiento
        return h.year - n.year - ((h.month, h.day) < (n.month, n.day))

    @property
    def ultima_atencion(self):
        atendidas = [c for c in self.citas if c.estado == "atendida"]
        return atendidas[0].fecha if atendidas else None

    @property
    def ci_oculto(self):
        if not self.ci:
            return "—"
        return f"CI •••• {self.ci[-3:]}"


class Cita(db.Model):
    __tablename__ = "citas"
    id = db.Column(db.Integer, primary_key=True)
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    fecha = db.Column(db.Date, nullable=False)
    hora = db.Column(db.String(5), nullable=False)  # "09:30"
    duracion = db.Column(db.Integer, default=30)
    motivo = db.Column(db.String(200))
    area = db.Column(db.String(60))
    estado = db.Column(db.String(20), default="pendiente")
    notas = db.Column(db.Text)
    solicitada_por_paciente = db.Column(db.Boolean, default=False)
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", back_populates="citas")

    @property
    def estado_label(self):
        return ESTADOS_CITA.get(self.estado, (self.estado, "gray"))


class HistoriaClinica(db.Model):
 
    __tablename__ = "historias"
    id = db.Column(db.Integer, primary_key=True)
    numero = db.Column(db.String(20))
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    fecha = db.Column(db.Date, default=date.today)
    area = db.Column(db.String(60), default="Historia Clínica")
    operador = db.Column(db.String(120))
    docente = db.Column(db.String(120))
    datos = db.Column(db.JSON, default=dict)
    odontograma = db.Column(db.JSON, default=dict)  # copia al momento de guardar
    creado = db.Column(db.DateTime, default=datetime.now)
    actualizado = db.Column(db.DateTime, default=datetime.now, onupdate=datetime.now)

    paciente = db.relationship("Paciente", back_populates="historias")


class FichaAdmision(db.Model):
   
    __tablename__ = "fichas_admision"
    id = db.Column(db.Integer, primary_key=True)
    numero = db.Column(db.String(20))
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    fecha = db.Column(db.Date, default=date.today)
    operador = db.Column(db.String(120))
    docente = db.Column(db.String(120))
    datos = db.Column(db.JSON, default=dict)
    odontograma = db.Column(db.JSON, default=dict)
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", back_populates="fichas")


class Odontograma(db.Model):
  
    __tablename__ = "odontogramas"
    id = db.Column(db.Integer, primary_key=True)
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), unique=True, nullable=False)
    datos = db.Column(db.JSON, default=dict)
    desdentado_total = db.Column(db.Boolean, default=False)
    observaciones = db.Column(db.Text)
    actualizado = db.Column(db.DateTime, default=datetime.now, onupdate=datetime.now)

    paciente = db.relationship("Paciente", back_populates="odontograma")


class Evolucion(db.Model):
    __tablename__ = "evoluciones"
    id = db.Column(db.Integer, primary_key=True)
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    fecha = db.Column(db.Date, default=date.today)
    pieza = db.Column(db.String(20))
    procedimiento = db.Column(db.String(150), nullable=False)
    descripcion = db.Column(db.Text)
    indicaciones = db.Column(db.Text)
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", back_populates="evoluciones")


class Tratamiento(db.Model):
    __tablename__ = "tratamientos"
    id = db.Column(db.Integer, primary_key=True)
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    area = db.Column(db.String(60))
    pieza = db.Column(db.String(20))
    descripcion = db.Column(db.String(200), nullable=False)
    estado = db.Column(db.String(20), default="planificado")
    sesiones = db.Column(db.Integer, default=1)
    costo = db.Column(db.Float, default=0)
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", back_populates="tratamientos")

    @property
    def estado_label(self):
        return ESTADOS_TRATAMIENTO.get(self.estado, (self.estado, "gray"))


class Actividad(db.Model):
 
    __tablename__ = "actividad"
    id = db.Column(db.Integer, primary_key=True)
    usuario_id = db.Column(db.Integer, db.ForeignKey("usuarios.id"))
    mensaje = db.Column(db.String(255), nullable=False)
    modulo = db.Column(db.String(40))
    fecha = db.Column(db.DateTime, default=datetime.now)

    usuario = db.relationship("Usuario")


class Configuracion(db.Model):
    __tablename__ = "configuracion"
    clave = db.Column(db.String(60), primary_key=True)
    valor = db.Column(db.String(500))

    @staticmethod
    def get(clave, defecto=""):
        c = db.session.get(Configuracion, clave)
        return c.valor if c else defecto

    @staticmethod
    def set(clave, valor):
        c = db.session.get(Configuracion, clave)
        if not c:
            c = Configuracion(clave=clave)
            db.session.add(c)
        c.valor = valor



METODOS_PAGO = {"efectivo": "Efectivo", "qr": "QR / Pago móvil", "transferencia": "Transferencia",
                "tarjeta": "Tarjeta"}

CATEGORIAS_INSUMO = ["Material de restauración", "Anestésicos", "Descartables", "Instrumental",
                     "Bioseguridad", "Endodoncia", "Radiología", "Otros"]

CATEGORIAS_GASTO = ["Insumos", "Servicios básicos", "Alquiler", "Mantenimiento", "Sueldos",
                    "Laboratorio dental", "Impuestos", "Otros"]

TIPOS_MOVIMIENTO = {"entrada": ("Entrada", "green"), "salida": ("Salida", "rose"), "ajuste": ("Ajuste", "amber")}


class Servicio(db.Model):
    """Catálogo de servicios / aranceles de la clínica."""
    __tablename__ = "servicios"
    id = db.Column(db.Integer, primary_key=True)
    codigo = db.Column(db.String(20), unique=True)
    nombre = db.Column(db.String(150), nullable=False)
    area = db.Column(db.String(60))
    precio = db.Column(db.Float, default=0)
    sesiones = db.Column(db.Integer, default=1)
    duracion = db.Column(db.Integer, default=30)
    descripcion = db.Column(db.String(255))
    activo = db.Column(db.Boolean, default=True)
    creado = db.Column(db.DateTime, default=datetime.now)


class Pago(db.Model):
    """Pagos de los pacientes. Opcionalmente asociados a un tratamiento."""
    __tablename__ = "pagos"
    id = db.Column(db.Integer, primary_key=True)
    numero = db.Column(db.String(20), index=True)  # N° de recibo
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    tratamiento_id = db.Column(db.Integer, db.ForeignKey("tratamientos.id"))
    fecha = db.Column(db.Date, default=date.today)
    monto = db.Column(db.Float, nullable=False)
    metodo = db.Column(db.String(20), default="efectivo")
    concepto = db.Column(db.String(200))
    anulado = db.Column(db.Boolean, default=False)
    motivo_anulacion = db.Column(db.String(200))
    registrado_por = db.Column(db.Integer, db.ForeignKey("usuarios.id"))
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", backref=db.backref("pagos", order_by="desc(Pago.fecha)",
                                                              cascade="all, delete-orphan"))
    tratamiento = db.relationship("Tratamiento", backref="pagos")
    usuario = db.relationship("Usuario")

    @property
    def metodo_nombre(self):
        return METODOS_PAGO.get(self.metodo, self.metodo)


class Medicamento(db.Model):
    """Vademécum básico usado al emitir recetas."""
    __tablename__ = "medicamentos"
    id = db.Column(db.Integer, primary_key=True)
    nombre = db.Column(db.String(120), nullable=False)
    presentacion = db.Column(db.String(80))   # Tabletas, cápsulas, suspensión…
    concentracion = db.Column(db.String(60))  # 500 mg
    grupo = db.Column(db.String(80))          # Analgésico, antibiótico…
    dosis_sugerida = db.Column(db.String(150))
    activo = db.Column(db.Boolean, default=True)

    @property
    def etiqueta(self):
        return " ".join(x for x in (self.nombre, self.concentracion, self.presentacion) if x)


class Receta(db.Model):
    __tablename__ = "recetas"
    id = db.Column(db.Integer, primary_key=True)
    numero = db.Column(db.String(20))
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    doctor_id = db.Column(db.Integer, db.ForeignKey("usuarios.id"))
    fecha = db.Column(db.Date, default=date.today)
    diagnostico = db.Column(db.String(255))
    indicaciones = db.Column(db.Text)
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", backref=db.backref("recetas", order_by="desc(Receta.fecha)",
                                                              cascade="all, delete-orphan"))
    doctor = db.relationship("Usuario")
    items = db.relationship("RecetaItem", back_populates="receta", cascade="all, delete-orphan",
                            order_by="RecetaItem.id")


class RecetaItem(db.Model):
    __tablename__ = "receta_items"
    id = db.Column(db.Integer, primary_key=True)
    receta_id = db.Column(db.Integer, db.ForeignKey("recetas.id"), nullable=False)
    medicamento_id = db.Column(db.Integer, db.ForeignKey("medicamentos.id"))
    medicamento = db.Column(db.String(150), nullable=False)  # texto tal como se imprime
    dosis = db.Column(db.String(80))
    frecuencia = db.Column(db.String(80))
    duracion = db.Column(db.String(60))
    via = db.Column(db.String(40), default="Oral")
    cantidad = db.Column(db.String(40))

    receta = db.relationship("Receta", back_populates="items")
    catalogo = db.relationship("Medicamento")


class Proveedor(db.Model):
    __tablename__ = "proveedores"
    id = db.Column(db.Integer, primary_key=True)
    nombre = db.Column(db.String(150), nullable=False)
    nit = db.Column(db.String(30))
    contacto = db.Column(db.String(120))
    telefono = db.Column(db.String(30))
    email = db.Column(db.String(120))
    direccion = db.Column(db.String(200))
    rubro = db.Column(db.String(100))
    activo = db.Column(db.Boolean, default=True)
    creado = db.Column(db.DateTime, default=datetime.now)


class Insumo(db.Model):
    """Materiales e insumos odontológicos en inventario."""
    __tablename__ = "insumos"
    id = db.Column(db.Integer, primary_key=True)
    codigo = db.Column(db.String(20), unique=True)
    nombre = db.Column(db.String(150), nullable=False)
    categoria = db.Column(db.String(60))
    unidad = db.Column(db.String(30), default="unidad")
    stock = db.Column(db.Float, default=0)
    stock_minimo = db.Column(db.Float, default=0)
    costo_unitario = db.Column(db.Float, default=0)
    vencimiento = db.Column(db.Date)
    proveedor_id = db.Column(db.Integer, db.ForeignKey("proveedores.id"))
    activo = db.Column(db.Boolean, default=True)
    creado = db.Column(db.DateTime, default=datetime.now)

    proveedor = db.relationship("Proveedor", backref="insumos")
    movimientos = db.relationship("MovimientoInventario", back_populates="insumo", cascade="all, delete-orphan",
                                  order_by="desc(MovimientoInventario.fecha)")

    @property
    def bajo_stock(self):
        return (self.stock or 0) <= (self.stock_minimo or 0)

    @property
    def por_vencer(self):
        return bool(self.vencimiento and (self.vencimiento - date.today()).days <= 60)


class MovimientoInventario(db.Model):
    __tablename__ = "movimientos_inventario"
    id = db.Column(db.Integer, primary_key=True)
    insumo_id = db.Column(db.Integer, db.ForeignKey("insumos.id"), nullable=False)
    tipo = db.Column(db.String(10), nullable=False)  # entrada | salida | ajuste
    cantidad = db.Column(db.Float, nullable=False)
    stock_resultante = db.Column(db.Float)
    costo_unitario = db.Column(db.Float)
    motivo = db.Column(db.String(200))
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"))  # uso en un paciente (opcional)
    usuario_id = db.Column(db.Integer, db.ForeignKey("usuarios.id"))
    fecha = db.Column(db.DateTime, default=datetime.now)

    insumo = db.relationship("Insumo", back_populates="movimientos")
    paciente = db.relationship("Paciente")
    usuario = db.relationship("Usuario")

    @property
    def tipo_label(self):
        return TIPOS_MOVIMIENTO.get(self.tipo, (self.tipo, "gray"))


class Gasto(db.Model):
    """Egresos de la clínica."""
    __tablename__ = "gastos"
    id = db.Column(db.Integer, primary_key=True)
    fecha = db.Column(db.Date, default=date.today)
    categoria = db.Column(db.String(60))
    descripcion = db.Column(db.String(200), nullable=False)
    monto = db.Column(db.Float, nullable=False)
    comprobante = db.Column(db.String(40))  # N° de factura / recibo
    proveedor_id = db.Column(db.Integer, db.ForeignKey("proveedores.id"))
    usuario_id = db.Column(db.Integer, db.ForeignKey("usuarios.id"))
    creado = db.Column(db.DateTime, default=datetime.now)

    proveedor = db.relationship("Proveedor", backref="gastos")
    usuario = db.relationship("Usuario")


class Consentimiento(db.Model):
    """Consentimiento informado firmado antes de un procedimiento."""
    __tablename__ = "consentimientos"
    id = db.Column(db.Integer, primary_key=True)
    numero = db.Column(db.String(20))
    paciente_id = db.Column(db.Integer, db.ForeignKey("pacientes.id"), nullable=False)
    tratamiento_id = db.Column(db.Integer, db.ForeignKey("tratamientos.id"))
    fecha = db.Column(db.Date, default=date.today)
    procedimiento = db.Column(db.String(200), nullable=False)
    descripcion = db.Column(db.Text)
    riesgos = db.Column(db.Text)
    alternativas = db.Column(db.Text)
    responsable = db.Column(db.String(120))      # si el paciente es menor o no puede firmar
    responsable_ci = db.Column(db.String(30))
    parentesco = db.Column(db.String(40))
    aceptado = db.Column(db.Boolean, default=True)
    firmado = db.Column(db.Boolean, default=False)  # ya se recogió la firma en papel
    creado = db.Column(db.DateTime, default=datetime.now)

    paciente = db.relationship("Paciente", backref=db.backref("consentimientos", order_by="desc(Consentimiento.fecha)",
                                                              cascade="all, delete-orphan"))
    tratamiento = db.relationship("Tratamiento")


class Notificacion(db.Model):
    """Avisos internos para cada usuario (campana de la barra superior)."""
    __tablename__ = "notificaciones"
    id = db.Column(db.Integer, primary_key=True)
    usuario_id = db.Column(db.Integer, db.ForeignKey("usuarios.id"), nullable=False, index=True)
    titulo = db.Column(db.String(120), nullable=False)
    mensaje = db.Column(db.String(255))
    url = db.Column(db.String(255))
    icono = db.Column(db.String(40), default="bi-bell")
    leida = db.Column(db.Boolean, default=False)
    fecha = db.Column(db.DateTime, default=datetime.now)

    usuario = db.relationship("Usuario", backref=db.backref("notificaciones", cascade="all, delete-orphan",
                                                            order_by="desc(Notificacion.fecha)"))


class DiaNoLaborable(db.Model):
    """Feriados, vacaciones o cierres: no se pueden agendar citas en estas fechas."""
    __tablename__ = "dias_no_laborables"
    id = db.Column(db.Integer, primary_key=True)
    fecha = db.Column(db.Date, unique=True, nullable=False)
    motivo = db.Column(db.String(150))

    @staticmethod
    def es_cerrado(fecha):
        return DiaNoLaborable.query.filter_by(fecha=fecha).first()
