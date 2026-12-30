---
tipo: vision
id: VA-1
version: 0.1
descripcion: Entorno ligero y personalizable para enriquecer el prompt de la terminal con contexto util e instantaneo.
naturaleza: herramienta-de-terminal
estado: borrador
---

## Qué es

Quien trabaja a diario en la terminal necesita reconocer de un vistazo el contexto de su sesión —dónde se encuentra, el estado de su proyecto, el tiempo de ejecución o la condición del equipo— sin que esa información retrase ni interrumpa su ritmo de trabajo.

Muchas herramientas de personalización del prompt sacrifican la respuesta de la consola al depender de procesos externos lentos o acoplar en una sola pieza la obtención de datos con su presentación visual.

**pws-down** atiende esta necesidad ofreciendo un entorno modular para el prompt que muestra información contextual de forma imperceptible para el usuario. Permite elegir qué piezas mostrar, en qué orden y con qué apariencia, e incluso ajustar esa configuración durante la misma sesión sin reiniciar la terminal ni alterar el núcleo del producto.

## Qué no es

- No es una herramienta pesada que dependa de invocar programas externos para construir el prompt en cada interacción.
- No es un prompt rígido donde cambiar la apariencia obligue a modificar la lógica que obtiene los datos, o donde un fallo en un indicador inutilice la consola.
- No es un sustituto universal para cualquier consola o sistema operativo fuera del entorno para el que se diseña.
- No es un monitor de sistema en tiempo real que sacrifique la fluidez de la terminal para mostrar métricas costosas.

## Principios rectores

1. **Inmediatez ante todo**: La línea de comandos debe responder sin esperas perceptibles; la información acompaña al trabajo, nunca lo detiene.
2. **Independencia de piezas**: Cada indicador es una unidad aislada que puede existir, fallar o evolucionar sin afectar al resto del prompt.
3. **Separación entre dato y apariencia**: Obtener información y decidir cómo se presenta son responsabilidades distintas.
4. **Control en manos del usuario**: La composición y el estilo del prompt se gobiernan de forma declarativa y pueden adaptarse durante la sesión sin intervenir el núcleo.
5. **Continuidad garantizada**: Si algún componente falla o el entorno se desactiva, la terminal conserva siempre un prompt utilizable.
