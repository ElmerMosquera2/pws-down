---
tipo: frames
id: framer-control
version: 0.1
descripcion: Flujo operativo de control en vivo durante la sesion, persistencia consciente y extension con nuevas piezas.
estado: exploracion
---

## Hito funcional

Describe cómo el usuario gobierna el comportamiento y la apariencia de **pws-down** durante la sesión activa, decide cuándo guardar sus preferencias y agrega nuevos indicadores.

```mermaid
flowchart TD
    A["Usuario invoca control de pws-down"] --> B{"Operacion solicitada"}
    B -->|"Activar o desactivar"| C["Alternar entre motor activo y prompt de emergencia"]
    B -->|"Cambiar modo o tema"| D["Actualizar estado en memoria y recompilar plan si cambia la composicion"]
    B -->|"Recargar piezas"| E["Releer piezas y renderizador sin reiniciar la terminal"]
    B -->|"Actualizar datos"| F["Refrescar indicadores bajo demanda"]
    B -->|"Guardar configuracion"| G["Escribir estado actual en el archivo de configuracion"]

    X["Usuario crea nueva pieza y la declara en configuracion"] --> E
```

### Comportamiento operativo frente a los dominios

- **Modularidad (`dominio-modularidad`):** Toda adaptación de sesión ocurre en memoria y tiene efecto inmediato; los cambios solo se vuelven permanentes cuando el usuario decide guardarlos. Añadir una pieza nueva no obliga a modificar el núcleo.
- **Inmediatez (`dominio-inmediatez`):** Los ajustes en vivo evitan lecturas y escrituras innecesarias en disco durante el uso habitual y solo recompilan el plan cuando cambia la composición.

## Árbol de decisiones y unidades de trabajo asociadas

- **ADR-001** — Arquitectura operativa global de pws-down
  - **REQ-009** — Permitir activar, desactivar, cambiar composición, cambiar tema, recargar piezas y refrescar datos en vivo sin reiniciar la terminal
  - **REQ-010** — Mantener los cambios en memoria durante la sesión y persistirlos en disco solo mediante orden explícita
  - **REQ-011** — Permitir incorporar nuevas piezas mediante archivo independiente y configuración declarativa sin editar el núcleo

## REQ independientes

- Ninguno específico fuera de la decisión global.
