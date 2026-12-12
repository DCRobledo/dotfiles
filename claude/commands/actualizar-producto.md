---
description: Actualiza la carpeta de producto (journey, feature, decisiones, métricas) tras un cambio
argument-hint: [nombre de la feature] [notas: decisiones, resultados, feedback]
---

Contexto adicional: $ARGUMENTS

Mantén al día la carpeta de producto indicada en `CLAUDE.local.md`. Si no hay ninguna, dímelo y para.

1. **Reúne lo que ha cambiado**: el diff y los commits de la rama actual (o del último merge si ya está en main), la conversación de esta sesión y las notas que te paso arriba.
2. **Propón los cambios**, archivo por archivo, sin escribir todavía:
   - `features/<nombre>.md`: estado, enlaces a rama/PR, criterios cumplidos, resultado si lo hay.
   - `user-journey.md`: si cambia algún paso, pantalla, fricción o métrica.
   - `decisiones.md`: una entrada por cada decisión relevante tomada (con alternativas y por qué).
   - `metricas.md`: eventos nuevos, valores nuevos con fecha, costes a vigilar.
   - `README.md`: solo si cambia la estructura.
3. **Reglas**:
   - No inventes datos ni resultados. Lo que no sepas, como pregunta abierta.
   - Mantén los enlaces entre archivos (feature ↔ journey ↔ decisión ↔ métrica).
   - Cambios mínimos: no reescribas secciones que no han cambiado.
   - Nada de secretos ni datos personales de usuarios.
4. **Espera mi OK** y entonces aplica los cambios. Termina con un resumen de 3 líneas de qué ha cambiado.
