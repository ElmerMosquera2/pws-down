---
tipo: frames
id: framer-prompt
version: 0.1
descripcion: Flujo operativo de construccion y presentacion visual del prompt tras cada comando del usuario.
estado: exploracion
---

## Hito funcional

Describe el recorrido que ocurre cada vez que el usuario termina un comando o presiona `Enter`, transformando los datos disponibles en la línea visible de la terminal.

```mermaid
flowchart TD
    A["Finaliza un comando del usuario"] --> B["Registrar si el comando anterior tuvo exito o error"]
    B --> C{"El entorno esta activo y tiene piezas listas?"}
    C -->|"No"| D["Mostrar prompt de emergencia legible"]
    C -->|"Si"| E["Recolectar datos de piezas activas en el orden configurado"]
    E --> F["Aplicar estilo y tema desde el renderizador central"]
    F --> G["Agregar indicador de estado (exito o error)"]
    G --> H["Entregar prompt terminado a la consola"]
```

### Comportamiento operativo frente a los dominios

- **Inmediatez (`dominio-inmediatez`):** El armado del prompt debe ser directo y sin esperas. Si el entorno está apagado o una pieza no devuelve dato, se omite limpiamente o se muestra el prompt de respaldo.
- **Modularidad (`dominio-modularidad`):** El prompt sigue el orden definido por la configuración y delega toda apariencia visual al renderizador central; ningún indicador debe imponer colores fijos ignorando el tema elegido por el usuario.

## Árbol de decisiones y unidades de trabajo asociadas

- **ADR-001** — Arquitectura operativa global de pws-down
  - **REQ-003** — Capturar el resultado del comando anterior y ensamblar el prompt con las piezas activas sin esperas perceptibles
  - **REQ-004** — Aplicar estilos y temas exclusivamente desde el renderizador central, incluidos indicadores compuestos como usuario y ruta
  - **REQ-005** — Mostrar un prompt de respaldo operativo cuando el entorno está desactivado o el plan queda vacío

## REQ independientes

- **REQ-012** — Disponer de una verificación repetible de respuesta y fluidez del prompt
