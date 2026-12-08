# Cristel Odontología · Sistema clínico (Flask)

Sistema web para la Clínica Odontológica (UPEA) con **tres accesos**: Paciente, Doctor(a) y Administrador.
Diseño basado en la propuesta visual (azul marino + turquesa, tarjetas limpias, tipografía Inter) y
formularios clínicos que reproducen las fichas en papel (Historia Clínica Capítulo I y Ficha de Admisión).

## Cómo ejecutarlo

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate     ·  Linux/Mac: source .venv/bin/activate
pip install -r requirements.txt
python run.py
```
Abre http://127.0.0.1:5000 → verás el **sitio público** de la clínica; desde ahí se entra a *Iniciar sesión* o *Reservar cita*. En local se usa la base SQLite incluida en `database/clinica.db` (si no existe, se crea sola con datos de demostración ficticios).

Para reiniciar la base con los datos de ejemplo: `flask --app run seed`

Las cuentas iniciales de demostración se crean en `app/seed.py`. **Cambia sus contraseñas** desde *Mi cuenta* antes de publicar el sistema.

> Cambia `SECRET_KEY` en `config.py` (o variable de entorno) antes de usarlo en serio.

## Estructura (igual que tus blueprints)

```
app/
  __init__.py          ← fábrica de la app, registra blueprints
  extensions.py        ← db, migrate, login_manager
  models/__init__.py   ← los 22 modelos (tablas) del sistema
  gestion/             ← caja, gastos, aranceles, inventario, proveedores, vademécum,
                         recetas, consentimientos y días no laborables
  clinico/esquemas.py  ← definición de los formularios clínicos (mismo orden que el papel)
  auth/                ← login con 3 pestañas, registro de paciente, cambio de contraseña
  doctor/              ← agenda, pacientes, expediente, historia, ficha, odontograma, tratamientos
  paciente/            ← portal del paciente
  admin/               ← usuarios, pacientes, citas, reportes, bitácora, configuración
  templates/           ← base, parciales compartidos (odontograma, formularios, vistas imprimibles)
  static/css/app.css   ← estilos  ·  static/js/odontograma.js ← odontograma interactivo
database/              ← base de datos del proyecto (ver abajo)
config.py · run.py · requirements.txt · render.yaml · Procfile
```

## Base de datos

La carpeta `database/` contiene la base de datos del sistema (**22 tablas** con datos de demostración ficticios):

| Archivo | Contenido |
|---|---|
| `clinica.db` | Base SQLite lista para usar en local |
| `clinica_dental_postgresql.sql` | Script PostgreSQL: crea las 22 tablas, claves y datos |
| `clinica_dental_sqlite.sql` | El mismo contenido en formato SQLite |

Para cargar el script en PostgreSQL: `psql "URL_DE_LA_BASE" -f database/clinica_dental_postgresql.sql`.
No es obligatorio: al arrancar, la aplicación crea las tablas que falten y carga los datos de demostración
en las tablas vacías. Una base de la versión anterior (10 tablas) se actualiza sola, sin perder datos.

### Tablas

| # | Tabla | Para qué sirve | Se relaciona con |
|---|---|---|---|
| 1 | `usuarios` | Cuentas de acceso (admin, odontólogo, paciente) | pacientes, notificaciones |
| 2 | `pacientes` | Datos de filiación del paciente | casi todas las tablas clínicas |
| 3 | `citas` | Agenda y solicitudes de cita | pacientes |
| 4 | `historias` | Historia clínica Capítulo I (JSON) | pacientes |
| 5 | `fichas_admision` | Ficha odontológica de admisión | pacientes |
| 6 | `odontogramas` | Odontograma vigente de cada paciente | pacientes (1 a 1) |
| 7 | `evoluciones` | Notas de cada visita | pacientes |
| 8 | `tratamientos` | Plan de tratamiento con costos | pacientes |
| 9 | `actividad` | Bitácora de auditoría | usuarios |
| 10 | `configuracion` | Datos editables de la clínica | — |
| 11 | `servicios` | **Nuevo.** Catálogo de servicios y aranceles | — (se usa al planificar tratamientos) |
| 12 | `pagos` | **Nuevo.** Pagos de pacientes y recibos | pacientes, tratamientos, usuarios |
| 13 | `medicamentos` | **Nuevo.** Vademécum para recetas | receta_items |
| 14 | `recetas` | **Nuevo.** Cabecera de cada receta | pacientes, usuarios (odontólogo) |
| 15 | `receta_items` | **Nuevo.** Medicamentos de cada receta | recetas, medicamentos |
| 16 | `proveedores` | **Nuevo.** Depósitos dentales y laboratorios | insumos, gastos |
| 17 | `insumos` | **Nuevo.** Materiales en inventario (stock, mínimo, vencimiento) | proveedores |
| 18 | `movimientos_inventario` | **Nuevo.** Kardex: entradas, salidas y ajustes | insumos, pacientes, usuarios |
| 19 | `gastos` | **Nuevo.** Egresos de la clínica | proveedores, usuarios |
| 20 | `consentimientos` | **Nuevo.** Consentimiento informado | pacientes, tratamientos |
| 21 | `notificaciones` | **Nuevo.** Avisos internos (campana) | usuarios |
| 22 | `dias_no_laborables` | **Nuevo.** Feriados y cierres (bloquean citas) | — |

## Despliegue en Render

El repositorio incluye `render.yaml`, que crea el servicio web y una base PostgreSQL gratuita y los conecta.

1. Entra a https://render.com e inicia sesión con tu cuenta de GitHub.
2. **New → Blueprint** y elige este repositorio. Render lee `render.yaml`.
3. Confirma con **Apply**. Render instala las dependencias, crea la base y arranca la app con Gunicorn.
4. Cuando termine, la URL pública aparece en el servicio `clinica-dental` (algo como `https://clinica-dental.onrender.com`).

Variables de entorno que usa la aplicación (Render las configura solas con el Blueprint):

| Variable | Uso |
|---|---|
| `DATABASE_URL` | Conexión a PostgreSQL. Si no existe, se usa SQLite local |
| `SECRET_KEY` | Clave para firmar las sesiones |
| `PYTHON_VERSION` | Versión de Python en Render (3.12) |

Notas del plan gratuito: el servicio se “duerme” tras 15 minutos sin visitas y tarda unos segundos en despertar;
la base PostgreSQL gratuita de Render vence a los 30 días (se puede crear otra y la app vuelve a cargar los datos de demostración).

## Funciones por rol

**Paciente** – se registra (si el doctor ya lo había registrado, el CI vincula su expediente),
solicita citas eligiendo horarios libres, cancela citas, ve su historial clínico (solo lectura e imprimible),
su odontograma, su plan de tratamiento y las indicaciones del doctor; edita sus datos de contacto.

**Doctor(a)** (único en el sistema) – panel del día, agenda semanal con colores por estado,
solicitudes por confirmar, directorio de pacientes, expediente con pestañas (resumen, historias,
odontograma, evoluciones, tratamientos, citas), **Historia Clínica Capítulo I** completa (secciones 1–10 + diagnóstico),
**Ficha de Admisión**, odontograma interactivo (5 superficies por pieza, dientes permanentes y temporales),
evoluciones por visita (marca la cita como atendida), planes de tratamiento con costos, impresión/PDF.

**Administrador** – panel con indicadores, gestión de usuarios (crear, editar, activar/desactivar,
contraseña temporal, eliminar sin perder el expediente), directorio de pacientes **sin datos clínicos**,
control de citas con filtros, reportes (por mes, área, estado, edad, ingresos) con exportación CSV,
bitácora de auditoría y configuración de la clínica.

## Versión 2
- **Bootstrap 5** (incluido localmente en `app/static/vendor`, funciona sin internet) + Bootstrap Icons y fuente del sistema (Segoe UI / Roboto).
- Diseño institucional: azul clínico (#1F4E79) y grises neutros, sin degradados ni ilustraciones.
- Estados de citas y tratamientos con etiquetas sobrias (Confirmada azul, En espera ámbar, Por confirmar naranja, Atendida verde, Cancelada gris).
- **Documentos formales** (`static/css/documento.css`): membrete institucional, N° y fecha, secciones numeradas,
  tablas con borde, firmas del paciente y del odontólogo, y pie de página con "Página X de Y" en el PDF.
- **Sitio público** (`/`) estilo clínica: barra de contacto, menú, servicios, cifras reales del sistema, cómo reservar, contacto y botón de WhatsApp.
  Teléfono, WhatsApp, dirección, horario y redes se editan en *Administrador → Configuración*.
- **Descargas en PDF** (historia clínica, ficha, historial completo, reporte) y **Excel (CSV)**.
- **Reporte por paciente**: citas, asistencia, tratamientos, costos, odontograma, evoluciones.
  El doctor lo tiene en *Reportes*; el administrador ve una versión sin datos clínicos; el paciente en *Mi reporte*.

## Mejoras añadidas a la propuesta
- Login único con pestañas por rol (y validación de que la cuenta corresponda al rol elegido).
- Privacidad: el administrador no ve historias clínicas; el paciente solo ve las suyas.
- Odontograma con caras anatómicas correctas según cuadrante (V, L/P, M, D, O) y estados de pieza (AU, EX, CO, TC, IM, PR, ER).
- La historia guarda una copia del odontograma de ese día; el odontograma "vigente" se actualiza.
- Control de choques de horario, límite de solicitudes pendientes, bitácora de todas las acciones.
- Vistas imprimibles con formato institucional, aviso al salir de un formulario sin guardar, diseño adaptable a celular.

## Versión 3 · Nuevas funciones
- **Caja y pagos** (admin y odontólogo): cobro con efectivo, QR, transferencia o tarjeta; recibo numerado imprimible/PDF;
  anulación con motivo; saldo por paciente y por tratamiento; lista de pacientes con saldo pendiente; exportación a Excel.
- **Gastos y balance** (admin): egresos por categoría y proveedor, gráfico de ingresos vs. gastos de 6 meses y resultado del periodo.
- **Servicios y aranceles**: lista de precios por área. Al añadir un tratamiento, el odontólogo elige el servicio y se completan área, sesiones y costo.
- **Inventario** con kardex: entradas (compras), salidas (uso en un paciente) y ajustes por conteo físico; alertas de stock bajo y de vencimiento.
- **Proveedores** (admin).
- **Recetas** (odontólogo): vademécum con dosis sugerida, receta con varios medicamentos, documento con membrete y PDF. El paciente las ve en *Mis recetas*.
- **Consentimiento informado**: plantillas (exodoncia, endodoncia, anestesia, cirugía periodontal, ortodoncia), datos del tutor para menores y control de firma.
- **Notificaciones** para todos los roles: nueva solicitud de cita, cita confirmada/cancelada, nueva receta, pago registrado, stock bajo, nuevo paciente en línea.
- **Días no laborables** (admin): feriados y vacaciones; ese día no se pueden agendar ni solicitar citas.
- **Paciente**: nuevas secciones *Mis pagos* (estado de cuenta y recibos) y *Mis recetas*.
- El expediente del paciente tiene nuevas pestañas: **Pagos**, **Recetas** y **Consentimientos**.
