import os

BASE_DIR = os.path.abspath(os.path.dirname(__file__))


def _database_url():
    """En la nube se usa DATABASE_URL (PostgreSQL). En local, la base SQLite incluida en database/."""
    url = os.environ.get("DATABASE_URL")
    if not url:
        return "sqlite:///" + os.path.join(BASE_DIR, "database", "clinica.db")
    # Render y otros proveedores entregan "postgres://" o "postgresql://";
    # se fija el driver psycopg (v3) para que SQLAlchemy use el paquete instalado.
    for prefijo in ("postgres://", "postgresql://"):
        if url.startswith(prefijo):
            url = "postgresql+psycopg://" + url[len(prefijo):]
    return url


class Config:
    SECRET_KEY = os.environ.get("SECRET_KEY", "cambia-esta-clave-en-produccion")
    SQLALCHEMY_DATABASE_URI = _database_url()
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    # Evita errores por conexiones cerradas por el servidor de base de datos tras un rato inactivo
    SQLALCHEMY_ENGINE_OPTIONS = {"pool_pre_ping": True}

    # Datos visibles de la clínica (también editables desde Administrador > Configuración)
    CLINICA_NOMBRE = "Cristel"
    CLINICA_SUBTITULO = "Odontología"
    CLINICA_INSTITUCION = "Clínica Odontológica · UPEA"
