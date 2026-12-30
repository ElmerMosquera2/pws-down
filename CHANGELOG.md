# Changelog

Todos los cambios relevantes de **pws-down** se registran en este archivo.

El formato sigue la convención de [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/).

## [Unreleased]

### Added
- Adopción del marco de gobernanza **DOMER Software v2.4.0**:
  - Estructura `_docs_pws-down/` (`0-inbox`, `1-vision`, `2-framers`, `3-req`, `4-adr`, `5-test`, `6-ciclos`) junto con `desk/`, `build/`, `cronicas/`, `README.md` y `CHANGELOG.md`.
  - Proyección del producto: Visión Activa (`VA-1`), dos dominios de identidad (`dominio-inmediatez`, `dominio-modularidad`), Framer global (`framer-0`) y Framers operativos por separado (`framer-inicio`, `framer-prompt`, `framer-actualizacion-datos`, `framer-control`).
  - Decisión arquitectónica global (`ADR-001`) y criterios base de verificación (`TEST-BASE-1`).

### Changed
- Traslado del árbol de ejecución en curso (`init.ps1`, `renderer.ps1`, `config/`, `modules/`) al directorio `desk/` según la estructura DOMER v2.4.0.
- Consolidación de `.github/README.md` en el `README.md` de la raíz del repositorio y retiro de la carpeta legada `docs/`.

## [2.0.0] - 2026-04-11

### Added
- Renderizador central `renderer.ps1` (`Invoke-PwsRenderer`) para desacoplar datos (`{ Value; Style }`) de secuencias ANSI y temas.
- Separación de módulos en `modules/sync/` (`time`, `duration`, `path`, `git`) y `modules/snapshot/` (`battery`, `software`).
- Uso de `StringBuilder` y `List[scriptblock]` para el bucle del prompt y plan de ejecución pre-compilado.
- Nuevos comandos en `pws`: `-theme <nombre>` y persistencia explícita `-save`.
- Sección `SnapshotLayout` y `Theme` en `config/settings.json`.

### Changed
- `config/settings.json` pasó a operar como fuente de verdad en frío leída únicamente en el arranque (`init.ps1`).
- Actualización de `docs/architecture.md`, `docs/CONTRIBUTING.md` y documentación general a la arquitectura 2.0.

## [1.0.0] - 2026-03-28

### Added
- Arquitectura modular v1 con motor central `init.ps1`, configuración declarativa `config/settings.json` y módulos independientes (`time`, `duration`, `path`, `git`, `bateria`, `software`).
- Documentación de arquitectura (`docs/architecture.md`), guía de contribución (`docs/CONTRIBUTING.md`) y licencia MIT (`docs/LICENSE`).

### Removed
- Script monolítico inicial `script/configuration.ps1`.

## [0.1.0] - 2026-03-26

### Added
- Versión inicial del repositorio con prototipo en `script/configuration.pws.txt`, interfaz de comandos `pws`, auto-actualización y documentación base.
