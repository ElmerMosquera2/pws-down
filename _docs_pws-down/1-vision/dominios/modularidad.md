---
tipo: dominio
id: dominio-modularidad
version: 0.1
descripcion: Preserva la independencia de cada indicador, la separacion entre dato y apariencia, y la personalizacion declarativa en vivo.
estado: delimitacion
---

## Reglas y restricciones

- **Piezas independientes**: Cada capacidad informativa debe existir como una unidad autónoma, reemplazable y aislada del núcleo y de las demás piezas.
- **Separación entre dato y presentación**: Una pieza que obtiene información no debe asumir ni fijar su apariencia final; la representación visual y los estilos se resuelven de forma independiente.
- **Composición declarativa**: Qué piezas aparecen y en qué orden se define mediante configuración, sin alterar el núcleo del producto.
- **Control en vivo y persistencia consciente**: El usuario debe poder activar, desactivar, reordenar, recargar o cambiar el estilo del prompt durante su sesión sin reiniciar la consola, y decidir explícitamente cuándo conservar esos cambios de forma permanente.
- **Extensibilidad sin intervenir el núcleo**: Incorporar una nueva pieza informativa no debe exigir modificar el motor central del prompt.

## Qué es

Este dominio protege la identidad adaptable de `VA-1`: `pws-down` no es un prompt cerrado, sino una composición flexible de piezas independientes gobernadas por el usuario. Permite evaluar si una propuesta mantiene el desacople entre el núcleo, los datos y su apariencia.

Es compatible con `dominio-inmediatez`, porque la separación clara entre piezas y presentación evita trabajo redundante y permite aislar el comportamiento de cada indicador.

## Qué no cubre

- La lista cerrada de indicadores incluidos por defecto, sus textos, iconos o paletas visuales.
- El formato técnico del archivo de configuración, el contrato interno de programación ni los comandos específicos de interfaz.
- Las estrategias de obtención de datos o actualización de cada indicador particular.
