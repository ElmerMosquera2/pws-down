---
tipo: frames
id: framer-actualizacion-datos
version: 0.1
descripcion: Flujo operativo de obtencion y refresco de indicadores segun su ritmo de cambio, incluyendo el diagnostico de bateria.
estado: exploracion
---

## Hito funcional

Describe cómo se obtienen y mantienen al día los distintos indicadores durante una sesión prolongada, diferenciando su ritmo natural de cambio para que el usuario vea información vigente sin perder fluidez.

```mermaid
flowchart TD
    A["Solicitud de datos para el prompt"] --> B{"Naturaleza del indicador"}
    B -->|"Inmediato (hora, duracion, ruta)"| C["Lectura directa en cada prompt"]
    B -->|"Dinamico con cache (repositorio, bateria)"| D{"Cache vigente en memoria?"}
    D -->|"Si"| E["Reutilizar valor guardado en memoria"]
    D -->|"No"| F["Refrescar lectura ligera y actualizar cache"]
    B -->|"Poco cambiante (software instalado)"| G["Leer ultimo valor preparado fuera del prompt"]
    G --> H["Se refresca al inicio o cuando el usuario lo solicita"]
```

### Diagnóstico operativo del problema actual en batería

Hoy el indicador de **batería** está tratado como un dato poco cambiante: solo se consulta al abrir la terminal y permanece congelado durante toda la sesión a menos que el usuario pida una actualización manual. Sin embargo, el nivel de carga y el estado de conexión cambian de forma continua durante el uso real.

Al contrastarlo con los dominios:
- **Inmediatez (`dominio-inmediatez`):** No puede consultarse mediante un mecanismo lento en cada comando, pero tampoco debe bloquear el arranque ni la consola para refrescarse.
- **Modularidad (`dominio-modularidad`):** Su comportamiento de refresco debe vivir encapsulado dentro de la propia pieza de batería, devolviendo un dato limpio (o nada en equipos sin batería) sin alterar el núcleo del prompt.

## Árbol de decisiones y unidades de trabajo asociadas

- **ADR-001** — Arquitectura operativa global de pws-down
  - **REQ-006** — Mantener vigentes en sesión los indicadores inmediatos y los dinámicos con caché temporal (rama de repositorio y batería) sin frenar el prompt
  - **REQ-007** — Obtener indicadores poco cambiantes (software instalado) fuera de la espera del usuario y refrescarlos bajo demanda
  - **REQ-008** — Mostrar fielmente el estado de batería (cargando, completo, descargando, bajo) y omitirlo limpiamente cuando no existe batería o hay múltiples baterías

## REQ independientes

- Ninguno específico fuera de la decisión global.
