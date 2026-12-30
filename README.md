# pws-down ⚡

**pws-down** es un framework de personalización para el prompt de PowerShell (`pwsh`) en Windows, diseñado bajo una filosofía estricta de **"Zero-Exe" (Cero Ejecutables)**, **Arquitectura Modular** y **latencia < 0.5ms**.

En lugar de invocar procesos externos lentos como `git.exe` o `python --version`, utiliza APIs nativas de .NET, lectura directa de archivos (`.git/HEAD`), consultas al Registro de Windows y un plan de ejecución pre-compilado en RAM.

## ✨ Características Principales

- **Ultra rápido (pre-compilado en RAM):** Compila los `scriptblock` de módulos síncronos en memoria y ensambla el prompt con `StringBuilder`.
- **Dos clases de módulos:** Módulos **síncronos** (`modules/sync/`) evaluados en cada prompt y módulos **snapshot** (`modules/snapshot/`) para información de baja mutabilidad.
- **Separación dato / presentación:** Cada módulo produce `{ Value; Style }` y `renderer.ps1` aplica los estilos ANSI según el tema activo.
- **Configurable al vuelo:** Cambia layout, tema o recarga módulos en vivo con `pws`; `config/settings.json` solo se escribe con `pws -save`.

## 🚀 Instalación

1. Copia o clona la carpeta `pws-down` en tu directorio de usuario (`$HOME`).
2. Abre tu perfil de PowerShell:
   ```powershell
   notepad $PROFILE
   ```
3. Añade la siguiente línea al final del archivo:
   ```powershell
   . $HOME\pws-down\desk\init.ps1
   ```
4. Reinicia tu terminal o abre una nueva pestaña.

## 🛠️ Uso y Comandos

El controlador integrado `pws` gestiona el estado en memoria durante la sesión:

- `pws -activate` : Enciende el motor de `pws-down` en RAM.
- `pws -disable`  : Apaga el motor y activa el prompt básico de emergencia.
- `pws -minimal`  : Cambia el layout a una versión reducida (`Path`, `Git`) y recompila al instante.
- `pws -full`     : Restaura el layout completo (`Time`, `Duration`, `Path`, `Git`).
- `pws -update`   : Actualiza los módulos `snapshot` (`Software`, `Battery`).
- `pws -theme <N>`: Cambia el tema de colores en vivo (ej. `pws -theme default`).
- `pws -reload`   : Recarga `renderer.ps1` y los módulos sin reiniciar la terminal.
- `pws -save`     : Persiste la configuración actual de memoria en `desk/config/settings.json`.

## 🧩 Estructura del Proyecto

El repositorio sigue el marco de gobernanza **DOMER Software v2.4.0**:

```text
pws-down/
├── _docs_pws-down/          # Gobernanza DOMER del producto
│   ├── 0-inbox/             # Entradas pendientes de revisión
│   ├── 1-vision/
│   │   ├── va.md            # Visión Activa (VA-1)
│   │   └── dominios/        # Límites de evolución del producto
│   ├── 2-framers/           # Exploración del flujo funcional
│   ├── 3-req/               # Unidades de valor
│   ├── 4-adr/               # Decisiones de arquitectura y sus razones
│   ├── 5-test/              # Verificaciones del producto
│   └── 6-ciclos/            # Planes, andamios y resultados
├── desk/                    # Trabajo en curso (árbol de ejecución activo)
│   ├── init.ps1             # Motor central: cargador, controlador y prompt
│   ├── renderer.ps1         # Motor visual: aplica temas y estilos ANSI
│   ├── config/
│   │   └── settings.json    # Fuente de verdad en frío (Layout, SnapshotLayout, Theme)
│   └── modules/
│       ├── sync/            # Módulos síncronos (time, duration, path, git)
│       └── snapshot/        # Módulos snapshot (battery, software)
├── build/                   # Productos formales
├── cronicas/                # Notas y experiencias sin procesar
├── README.md                # Presentación del proyecto
└── CHANGELOG.md             # Historial de cambios
```

## 📐 Gobernanza del Producto (DOMER)

Antes de proponer cambios de arquitectura o nuevos módulos, consulta la documentación viva en `_docs_pws-down/`:

- **Visión Activa:** [`_docs_pws-down/1-vision/va.md`](_docs_pws-down/1-vision/va.md)
- **Dominios:** [`inmediatez.md`](_docs_pws-down/1-vision/dominios/inmediatez.md) y [`modularidad.md`](_docs_pws-down/1-vision/dominios/modularidad.md)
- **Flujo operativo (Framers):** [`_docs_pws-down/2-framers/framer-0.md`](_docs_pws-down/2-framers/framer-0.md)
- **Decisión global (ADR):** [`_docs_pws-down/4-adr/ADR-001-arquitectura-pws-down.md`](_docs_pws-down/4-adr/ADR-001-arquitectura-pws-down.md)
- **Verificación base:** [`_docs_pws-down/5-test/verificacion-base.md`](_docs_pws-down/5-test/verificacion-base.md)

## ⚙️ Cómo Crear un Módulo

1. Crea un script en `desk/modules/sync/` (p. ej. `wifi.ps1`) o `desk/modules/snapshot/`.
2. Define la función `Get-Pws<Nombre>` retornando (en `sync`) o escribiendo en `$global:PwsSnapshot.<Nombre>` (en `snapshot`) un objeto `{ Value; Style }`:
   ```powershell
   function Get-PwsWifi {
       return [PSCustomObject]@{ Value = "📶 100%"; Style = "battery_full" }
   }
   ```
3. Añade `"Wifi"` a `"Layout"` (o `"SnapshotLayout"`) en `desk/config/settings.json`.
4. Ejecuta `pws -reload` para recargar y recompilar el plan en memoria.
