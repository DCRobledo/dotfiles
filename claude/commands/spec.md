---
description: Convierte una idea validada en un spec de producto breve, sin escribir código
argument-hint: <idea, nombre de la feature o enlace al ticket>
---

Idea: $ARGUMENTS

Actúa como Product Engineer. Lee el código relevante si hace falta para entender el contexto, pero **no escribas ni modifiques código**.

## Contexto de producto
Si `CLAUDE.local.md` indica una **carpeta de producto**, antes de nada lee su `README.md`, `estrategia.md` y `user-journey.md`, y comprueba si ya existe una feature o un prototipo relacionado en `features/` o `prototipos/`. Si no hay carpeta de producto, sigue igualmente y devuelve el spec en el chat.

## Qué devolver
Un spec breve en español con las secciones de `features/_plantilla.md` de la carpeta de producto. Si no existe, usa estas:

1. **Problema**: qué le duele al usuario y cómo lo sabemos.
2. **Usuario y paso del journey**: a quién afecta y en qué momento del flujo.
3. **Validación**: prototipo y feedback recibido. Si no se ha validado con nadie, dilo y propón hacer `/prototipo` primero.
4. **Métrica de éxito**: cómo sabremos que funciona (y qué evento o dato la mide).
5. **Alcance mínimo**: la versión más pequeña que se pueda entregar y aporte valor.
6. **Fuera de alcance**: lo que dejamos conscientemente para después.
7. **Criterios de aceptación**: lista comprobable.
8. **Enfoque técnico**: 3–5 líneas, módulos implicados, feature flag si aplica y **riesgos de coste o rendimiento** (queries pesadas, llamadas a IA, volumen de datos).
9. **Riesgos y preguntas abiertas**.

Si te falta información para alguna sección, márcala como pregunta abierta en vez de inventarla.

## Guardar
Si hay carpeta de producto, propón guardar el spec en `features/<nombre-en-kebab-case>.md` con estado 💡 o ✅ y enlazarlo desde el paso correspondiente de `user-journey.md`. **Enséñame el texto y espera mi OK antes de escribir.**
