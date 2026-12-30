---
tipo: dominio
id: dominio-inmediatez
version: 0.1
descripcion: Preserva la respuesta imperceptible del prompt, la autonomia frente a procesos externos y la continuidad operativa de la terminal.
estado: delimitacion
---

## Reglas y restricciones

- **Sin esperas en la interacción**: Mostrar el prompt tras cada comando no debe introducir demoras perceptibles ni bloquear la consola.
- **Autonomía frente a programas externos**: La construcción del prompt no puede depender de lanzar programas externos lentos en cada interacción.
- **Trabajo pesado fuera del paso crítico**: Cualquier obtención de datos costosa o poco cambiante debe resolverse fuera de la espera directa del usuario, entregando información ya disponible cuando se dibuja el prompt.
- **Preparación previa al uso**: La preparación de componentes y configuración debe ocurrir al iniciar o al solicitar un cambio, nunca repetirse innecesariamente en cada comando.
- **Continuidad ante fallos**: Ningún error en la obtención de un dato, en la configuración o al desactivar el entorno puede bloquear ni dejar inoperable la línea de comandos.

## Qué es

Este dominio protege la promesa central de `VA-1`: que el prompt enriquecido se sienta tan inmediato y confiable como una consola vacía. Permite distinguir qué diseños y decisiones preservan la fluidez real del usuario frente a aquellos que introducen fricción, dependencias lentas o fragilidad.

Es compatible con `dominio-modularidad`, ya que aislar las piezas permite tratar de forma distinta la información instantánea y la información costosa sin comprometer la respuesta del prompt.

## Qué no cubre

- Qué valores, umbrales de tiempo o intervalos de actualización se adoptan para medir o refrescar cada dato (elecciones abiertas a decisiones y requisitos).
- Qué mecanismos internos, cachés, técnicas de ejecución o interfaces del sistema operativo se utilizan para obtener la información.
- Qué indicadores concretos se muestran al usuario ni cómo se combinan visualmente.
