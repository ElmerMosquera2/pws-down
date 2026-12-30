---
tipo: frames
id: framer-0
version: 0.1
descripcion: Panorama operativo global de pws-down y descomposicion de sus partes funcionales.
estado: exploracion
---

## Hito funcional

Recorrido operativo completo de **pws-down**, desde que el usuario abre la terminal hasta que trabaja con el prompt, recibe información actualizada en sesión, ajusta su configuración al vuelo o añade nuevas piezas.

```mermaid
flowchart TD
    A["Usuario abre la terminal"] --> B["1. Inicio y preparacion del entorno"]
    B --> C["2. Construccion y presentacion del prompt"]
    C --> D["3. Obtencion y actualizacion de indicadores"]
    D --> C
    C --> E{"Accion del usuario"}
    E -->|"Ejecuta comando normal"| C
    E -->|"Ajusta o extiende pws-down"| F["4. Control en vivo, personalizacion y extension"]
    F --> C
```

### Partes operativas del proyecto

Cada parte operativa se explora por separado en su propio Framer derivado:

1. **Inicio y preparación del entorno** → [framer-inicio.md](framer-inicio.md)
2. **Construcción y presentación del prompt** → [framer-prompt.md](framer-prompt.md)
3. **Obtención y actualización de indicadores en sesión** → [framer-actualizacion-datos.md](framer-actualizacion-datos.md)
4. **Control en vivo, personalización y extensión** → [framer-control.md](framer-control.md)

## Árbol de decisiones y unidades de trabajo asociadas

- **ADR-001** — Arquitectura operativa global de pws-down
  - **REQ-001** — Carga única de configuración al inicio y mantenimiento del estado en memoria
  - **REQ-002** — Preparación previa de piezas activas con arranque seguro ante ausencia de configuración
  - **REQ-003** — Captura del resultado del comando anterior y ensamblado inmediato del prompt
  - **REQ-004** — Separación completa entre datos de cada indicador y presentación visual por temas
  - **REQ-005** — Prompt de respaldo operativo cuando el entorno se desactiva o ocurre un fallo
  - **REQ-006** — Actualización continua en sesión de indicadores inmediatos y dinámicos con caché temporal (repositorio y batería)
  - **REQ-007** — Obtención fuera de la espera del usuario para indicadores poco cambiantes y refresco bajo demanda
  - **REQ-008** — Representación fiel de estados de batería y ocultamiento limpio cuando no aplica
  - **REQ-009** — Comandos en vivo para activar, desactivar, cambiar composición, tema, recargar piezas y refrescar datos
  - **REQ-010** — Persistencia de configuración únicamente cuando el usuario la solicita
  - **REQ-011** — Incorporación de nuevos indicadores sin modificar el núcleo del producto

## REQ independientes

- **REQ-012** — Verificación repetible de fluidez y respuesta del prompt ante cambios futuros
