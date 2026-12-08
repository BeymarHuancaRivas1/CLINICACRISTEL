

## Cómo ejecutarlo

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate     ·  Linux/Mac: source .venv/bin/activate
pip install -r requirements.txt
python run.py
```
Abre http://127.0.0.1:5000 → verás el **sitio público** de la clínica; desde ahí se entra a *Iniciar sesión* o *Reservar cita*. En local se usa la base SQLite incluida en `database/clinica.db` (si no existe, se crea sola con datos de demostración ficticios).

