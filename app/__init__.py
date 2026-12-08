from flask import Flask, render_template, redirect, url_for, abort
from flask_login import current_user

from config import Config
from app.extensions import db, migrate, login_manager


def create_app(config_class=Config):
    app = Flask(__name__)
    app.config.from_object(config_class)

    db.init_app(app)
    migrate.init_app(app, db)
    login_manager.init_app(app)

    from app import models  # noqa: F401  (registra los modelos)
    from app.auth.routes import bp as auth_bp
    from app.admin.routes import bp as admin_bp
    from app.doctor.routes import bp as doctor_bp
    from app.paciente.routes import bp as paciente_bp
    from app.gestion.routes import bp as gestion_bp

    app.register_blueprint(auth_bp)
    app.register_blueprint(admin_bp, url_prefix="/admin")
    app.register_blueprint(doctor_bp, url_prefix="/doctor")
    app.register_blueprint(paciente_bp, url_prefix="/paciente")
    app.register_blueprint(gestion_bp, url_prefix="/gestion")

    from app import utils
    from app.models import Configuracion, ESTADOS_CITA, ESTADOS_TRATAMIENTO, AREAS
    from app.especialidades import ESPECIALIDADES, POR_SLUG

    app.jinja_env.filters["fcorta"] = utils.fecha_corta
    app.jinja_env.filters["flarga"] = utils.fecha_larga
    app.jinja_env.filters["hace"] = utils.hace
    app.jinja_env.filters["mes_anio"] = utils.mes_anio
    app.jinja_env.filters["dinero"] = utils.dinero

    @app.context_processor
    def globales():
        try:
            nombre = Configuracion.get("clinica_nombre", app.config["CLINICA_NOMBRE"])
            sub = Configuracion.get("clinica_subtitulo", app.config["CLINICA_SUBTITULO"])
            inst = Configuracion.get("clinica_institucion", app.config["CLINICA_INSTITUCION"])
        except Exception:
            nombre, sub, inst = (app.config["CLINICA_NOMBRE"], app.config["CLINICA_SUBTITULO"],
                                 app.config["CLINICA_INSTITUCION"])
        def citas_pendientes():
            from app.models import Cita
            return Cita.query.filter_by(estado="pendiente").count()

        def cfg(clave, defecto=None):
            from app.admin.routes import CONFIG_CAMPOS
            if defecto is None:
                defecto = next((d for k, _, d in CONFIG_CAMPOS if k == clave), "")
            try:
                return Configuracion.get(clave, defecto)
            except Exception:
                return defecto

        def avisos():
            """Notificaciones sin leer del usuario actual (para la campana)."""
            from flask_login import current_user as cu
            from app.models import Notificacion
            if not cu.is_authenticated:
                return []
            try:
                return (Notificacion.query.filter_by(usuario_id=cu.id, leida=False)
                        .order_by(Notificacion.fecha.desc()).limit(20).all())
            except Exception:
                return []

        def alertas_stock():
            from app.models import Insumo
            try:
                return sum(1 for i in Insumo.query.filter_by(activo=True) if i.bajo_stock)
            except Exception:
                return 0

        return dict(cfg=cfg, avisos=avisos, alertas_stock=alertas_stock, CLINICA=nombre, CLINICA_SUB=sub, CLINICA_INST=inst, citas_pendientes=citas_pendientes,
                    ESPECIALIDADES=ESPECIALIDADES, ANIO=__import__("datetime").date.today().year,
                    ESTADOS_CITA=ESTADOS_CITA, ESTADOS_TRAT=ESTADOS_TRATAMIENTO, AREAS=AREAS,
                    saludo=utils.saludo)

    @app.route("/")
    def publico():
        """Sitio público de la clínica (antes de iniciar sesión)."""
        datos = {"especialidades": len(ESPECIALIDADES)}
        return render_template("publico.html", datos=datos)

    @app.route("/especialidades/<slug>")
    def especialidad(slug):
        """Página informativa de una especialidad."""
        esp = POR_SLUG.get(slug)
        if not esp:
            abort(404)
        return render_template("especialidad.html", esp=esp)

    @app.route("/panel")
    def index():
        if current_user.is_authenticated:
            return redirect(url_for(f"{current_user.rol}.inicio"))
        return redirect(url_for("auth.login"))

    @app.errorhandler(403)
    def prohibido(e):
        return render_template("error.html", codigo=403,
                               mensaje="No tienes permiso para ver esta sección."), 403

    @app.errorhandler(404)
    def no_encontrado(e):
        return render_template("error.html", codigo=404,
                               mensaje="La página que buscas no existe."), 404

    from app.seed import seed_command, sembrar, completar_pacientes, completar_modulos
    app.cli.add_command(seed_command)

    with app.app_context():
        db.create_all()  # crea también las tablas nuevas en una base ya existente
        sembrar()
        completar_pacientes()
        completar_modulos()

    return app
