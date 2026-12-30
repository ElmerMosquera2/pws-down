---
tipo: test
id: TEST-BASE-1
version: 0.1
descripcion: Criterios base de verificacion alineados con dominio-inmediatez, dominio-modularidad y ADR-001.
estado: activo
---

# Verificación base de pws-down

Criterios para comprobar que los cambios en `desk/` respetan la Visión Activa (`VA-1`), los dos dominios y `ADR-001`.

## 1. Inmediatez (`dominio-inmediatez`)

- **Fluidez interactiva ("Prueba de Fuego"):** Mantener presionada la tecla `Enter` en PowerShell 7+ sin parpadeos ni bloqueos perceptibles.
- **Latencia del bucle del prompt:** Medir el tiempo medio de ejecución de `prompt` (objetivo `< 0.5ms` en prompts sucesivos dentro del mismo directorio):
  ```powershell
  . .\desk\init.ps1
  $samples = 1..50 | ForEach-Object { (Measure-Command { prompt | Out-Null }).TotalMilliseconds }
  $samples | Measure-Object -Average -Maximum
  ```
- **Autonomía (Zero-Exe):** Verificar que ninguna pieza en `desk/modules/sync/` ni `prompt` invoque ejecutables externos.
- **Continuidad ante fallos:**
  - `pws -disable` muestra el prompt de emergencia y `pws -activate` restaura el entorno.
  - Un comando fallido muestra el indicador de error y un comando exitoso restaura el indicador normal.
  - Si falta `desk/config/settings.json`, `desk/init.ps1` avisa y retorna sin inutilizar la terminal.

## 2. Modularidad y frescura de datos (`dominio-modularidad` y `ADR-001`)

- **Actualización en sesión de batería:** Conectar o desconectar el cargador (o esperar el vencimiento de la caché temporal) y confirmar que el indicador refleja el cambio en el prompt sin ejecutar `pws -update` ni reiniciar PowerShell. En equipos sin batería, el indicador se omite limpiamente.
- **Separación dato / presentación:** Al cambiar de tema con `pws -theme <nombre>`, los indicadores reflejan la nueva paleta sin editar ningún módulo.
- **Control en vivo y persistencia consciente:**
  - `pws -minimal`, `pws -full` y `pws -theme` aplican de inmediato en memoria sin modificar `desk/config/settings.json`.
  - `pws -save` escribe el estado vigente en `desk/config/settings.json` como JSON válido.
  - `pws -reload` recarga `desk/renderer.ps1` y los módulos sin reiniciar la terminal.
