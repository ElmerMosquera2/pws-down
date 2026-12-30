---
tipo: frames
id: framer-inicio
version: 0.1
descripcion: Flujo operativo de apertura de sesion, lectura inicial de configuracion y preparacion del entorno.
estado: exploracion
---

## Hito funcional

Describe qué ocurre una única vez cuando el usuario abre la terminal y se carga **pws-down**, preparando todo lo necesario antes del primer prompt.

```mermaid
flowchart TD
    A["Perfil de terminal invoca pws-down"] --> B{"Existe configuracion inicial?"}
    B -->|"No"| C["Avisar al usuario y dejar prompt operativo"]
    B -->|"Si"| D["Leer configuracion una sola vez y cargarla en memoria"]
    D --> E["Cargar renderizador visual y piezas disponibles"]
    E --> F["Preparar plan de piezas activas en memoria"]
    F --> G["Disparar carga inicial de datos lentos sin bloquear"]
    G --> H["Entorno listo para la sesion"]
```

### Comportamiento operativo frente a los dominios

- **Inmediatez (`dominio-inmediatez`):** La configuración y las piezas se preparan al iniciar para evitar trabajo repetido en cada comando. La carga inicial de datos costosos no debe frenar la aparición de la consola, y si falta la configuración la terminal sigue siendo utilizable.
- **Modularidad (`dominio-modularidad`):** El arranque descubre las piezas instaladas y activa únicamente las declaradas en la configuración, sin depender de una lista rígida en el núcleo.

## Árbol de decisiones y unidades de trabajo asociadas

- **ADR-001** — Arquitectura operativa global de pws-down
  - **REQ-001** — Leer la configuración inicial una sola vez al abrir la terminal y mantener el estado en memoria
  - **REQ-002** — Preparar el plan de piezas activas al arranque con degradación segura si falta la configuración

## REQ independientes

- Ninguno específico fuera de la decisión global.
