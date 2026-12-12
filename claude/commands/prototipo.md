---
description: Crea un prototipo rápido y no funcional de una idea para validarla antes de construir
argument-hint: <idea o problema a resolver>
---

Idea: $ARGUMENTS

Objetivo: tener **en minutos** algo que pueda enseñar a un domain expert o a un usuario para que me diga "esto sí / esto no / reorganízalo así". No es código de producción.

1. **Contexto**: si `CLAUDE.local.md` indica una carpeta de producto, lee `estrategia.md` y `user-journey.md`. Mira por encima el repo actual para copiar el estilo visual (colores, tipografía, componentes) y el vocabulario del producto. **No modifiques el código del repo.**
2. **Antes de construir**, dime en ≤5 líneas: qué paso del journey toca, qué pantallas vas a enseñar y qué hipótesis queremos validar.
3. **Construye** un único archivo HTML autocontenido (HTML + CSS + JS en el mismo archivo, sin backend, datos de ejemplo realistas y sin datos reales de usuarios):
   - El flujo principal clicable, de 2 a 5 pantallas.
   - Estados importantes: vacío y error si aplican.
   - Una pequeña barra superior que diga "PROTOTIPO — no funcional".
4. **Guárdalo** en `prototipos/<nombre-en-kebab-case>.html` de la carpeta de producto (o en `/tmp` si no hay carpeta) y dime cómo abrirlo (`open <ruta>`).
5. **Termina** con 3–5 preguntas concretas para hacer a quien lo vaya a validar.

Si ya existe una feature en `features/` para esta idea, enlaza el prototipo en su sección "Validación" y ponla en estado 🎨 (enséñame el cambio antes).
