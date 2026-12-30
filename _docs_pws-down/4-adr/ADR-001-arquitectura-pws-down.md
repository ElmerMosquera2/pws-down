---
tipo: adr
id: ADR-001
version: 1.0
descripcion: Arquitectura operativa global de pws-down para cumplir inmediatez y modularidad en PowerShell sobre Windows.
estado: propuesta
dominios:
  - dominio-inmediatez
  - dominio-modularidad
---

## Contexto

`pws-down` busca enriquecer el prompt de PowerShell en Windows con contexto útil (hora, duración de comandos, ruta, rama Git, batería y software instalado) manteniendo una respuesta imperceptible y una composición adaptable por el usuario.

Para sostener `VA-1` y los dos dominios del producto (`dominio-inmediatez` y `dominio-modularidad`) sin contradicciones entre partes, se establece una única decisión arquitectónica coherente que cubre todo el escenario operativo.

## Decisión

### 1. Plataforma y autonomía (Zero-Exe)
- El producto apunta a **Windows 10/11+ con PowerShell 7+** (`pwsh`) sin dependencias externas obligatorias.
- Ningún componente del paso crítico del prompt invoca ejecutables externos (`git.exe`, `python.exe`, etc.). Toda lectura usa APIs nativas de .NET, lectura directa de archivos (`.git/HEAD`), Registro de Windows o APIs nativas de energía del sistema.

### 2. Obtención y actualización de datos según su ritmo de cambio
En lugar de tratar todos los datos con un único mecanismo, cada pieza se clasifica según su naturaleza real:

- **Indicadores síncronos inmediatos (`desk/modules/sync/`):** Datos instantáneos que cambian en cada comando (`time`, `duration`, `path`). Se evalúan directamente en el plan del prompt.
- **Indicadores síncronos con caché temporal corta en RAM (`desk/modules/sync/`):** Datos que cambian durante la sesión pero conviene no recalcular en cada pulsación:
  - **Git (`git.ps1`):** Lee `.git/HEAD` y reutiliza la caché en memoria mientras no cambie el directorio actual ni la fecha de modificación del archivo `HEAD`.
  - **Batería (`battery.ps1`):** Sustituye la consulta lenta por CIM (`Win32_Battery`) por lectura nativa de estado de energía de Windows (`.NET PowerStatus` / `GetSystemPowerStatus`) con caché en memoria de ~5–10 segundos. Esto mantiene la batería actualizada durante toda la sesión, consolida equipos con múltiples baterías y oculta limpiamente el indicador en equipos sin batería, sin bloquear el prompt ni requerir temporizadores en segundo plano.
- **Indicadores snapshot (`desk/modules/snapshot/`):** Datos prácticamente estáticos durante la sesión o de consulta costosa (`software` y futuros módulos lentos). Se inicializan dinámicamente según `SnapshotLayout`, se actualizan fuera de la espera interactiva del usuario (arranque no bloqueante o bajo demanda con `pws -update`) y el prompt únicamente lee su último valor desde RAM.

### 3. Arranque, plan pre-compilado y ensamblado del prompt
- `desk/config/settings.json` actúa como **fuente de verdad en frío**: se lee una sola vez al arrancar (`desk/init.ps1`) y se mantiene en memoria (`$global:PwsConfig`).
- Al arrancar o al cambiar la composición, se compila una lista en memoria con los bloques ejecutables de las piezas activas (`$global:PwsExecutionPlan`).
- En cada prompt: se captura primero el resultado del comando anterior (`$?`), se ensambla la salida en un único `StringBuilder` (objetivo `< 0.5ms`) y se garantiza un **prompt de emergencia** si el entorno está desactivado, vacío o falla la carga inicial.

### 4. Separación entre dato y presentación
- Cada módulo reside en su propio archivo `.ps1`, expone `Get-Pws<Nombre>` y produce datos estructurados (`{ Value; Style }`, colección de segmentos con estilo para casos compuestos como usuario + ruta, o `$null` si no aplica), sin incrustar códigos ANSI propios.
- `desk/renderer.ps1` centraliza las paletas de temas pre-cargadas en memoria y aplica los estilos ANSI según el tema activo.

### 5. Control en vivo y persistencia consciente
- El comando `pws` (`-activate`, `-disable`, `-minimal`, `-full`, `-theme`, `-reload`, `-update`) opera exclusivamente sobre el estado en memoria y recompila el plan cuando cambia el layout.
- La escritura a `desk/config/settings.json` ocurre únicamente cuando el usuario ejecuta `pws -save`.

## Alternativas descartadas

- **Invocar herramientas CLI externas en el prompt (`git.exe`, `python.exe`):** Introduce decenas de milisegundos por comando en Windows y rompe `dominio-inmediatez`.
- **Mantener `Battery` en `snapshot/` con `Get-CimInstance` y añadir temporizadores en segundo plano:** Introduce complejidad de concurrencia, limpieza de hilos y desfase visual de un prompt para resolver un dato que Windows ya entrega en sub-milisegundos vía API nativa de energía.
- **Leer o escribir `settings.json` automáticamente en cada operación:** Añade I/O innecesario y sobrescribe la configuración base ante pruebas temporales de sesión.
- **Permitir secuencias ANSI directas dentro de los módulos:** Acopla la obtención de datos a colores fijos e impide que los temas gobiernen todo el prompt de forma uniforme.

## Consecuencias y alineación con el código actual en `desk/`

- **Positivas:** Toda la arquitectura queda gobernada por un solo modelo coherente, sin contradicciones entre rendimiento, frescura de datos y modularidad.
- **Ajustes pendientes en `desk/` para quedar 100% alineado con esta decisión:**
  1. Migrar `battery.ps1` a lectura nativa de energía con caché temporal corta en RAM para corregir su congelamiento en sesión (`REQ-006`, `REQ-008`).
  2. Corregir la condición de caché en `desk/modules/sync/git.ps1` (`REQ-006`).
  3. Hacer no bloqueante el arranque de snapshots e inicializar `$global:PwsSnapshot` dinámicamente desde `SnapshotLayout` (`REQ-002`, `REQ-007`).
  4. Eliminar los códigos ANSI directos en `desk/modules/sync/path.ps1` y pre-cargar las paletas de temas en `desk/renderer.ps1` (`REQ-004`).
