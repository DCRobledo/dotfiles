---
description: Comprueba que la rama está lista para PR (calidad, coste, rendimiento, producto) sin hacer push
---

Revisa la rama actual contra la rama principal (merge-base) y dime si está lista para abrir la PR.

## 1. Verificación automática
Saca los comandos del repo (package.json, Makefile, CLAUDE.md del proyecto); no los inventes. Ejecuta en este orden y para en el primer fallo grave:
- Typecheck
- Lint
- Tests (los relevantes al cambio; todos si son rápidos)
- Build, si el repo lo tiene y es razonablemente rápido

Si algo falla, intenta arreglarlo solo si es claramente consecuencia de esta rama; si no, explícamelo.

## 2. Revisión del diff
Lee el diff completo y busca:
- **Restos**: `console.log`, `debugger`, código comentado, TODOs nuevos sin ticket, archivos que no deberían estar.
- **Secretos y datos personales**: tokens, claves, emails o datos de usuarios en código, tests, fixtures o logs.
- **Coste y rendimiento** (muy importante):
  - Queries sin `LIMIT`, sin paginación o sin filtro que puedan leer tablas enteras.
  - Queries o llamadas a APIs dentro de bucles (N+1).
  - Llamadas a modelos de IA o servicios de pago que se disparen por cada petición o por cada elemento de una lista, sin caché ni límite.
  - Índices que harían falta para los nuevos filtros u ordenaciones.
  - Trabajo pesado en el render o en cada request que podría hacerse una vez.
  - Pregúntate: **¿qué pasa con este código si el uso se multiplica por 10?**
- **Estados de UI**: vacío, cargando, error, permisos, móvil y accesibilidad básica.
- **Tests**: ¿la lógica nueva tiene test? ¿el bug arreglado tiene un test que antes fallaba?
- **Producto**: ¿hay evento de analytics para la métrica de la feature? ¿debería ir detrás de feature flag? (Si hay carpeta de producto, contrasta con `features/<nombre>.md`.)
- **Convenciones del repo**: naming, estructura, librerías.

## 3. Commits
Revisa el historial de la rama. Si hay commits `wip` o desordenados, **propón** cómo agruparlos con Conventional Commits, pero **no reescribas el historial sin mi OK**.

## 4. Informe
Termina con:
- **Veredicto**: ✅ Lista / ⚠️ Lista con avisos / ❌ No lista
- **Bloqueantes** (si los hay)
- **Avisos** ordenados por gravedad, con archivo y línea
- **Qué has ejecutado** y su resultado. Si algo no se pudo ejecutar, dilo.

**No hagas push ni crees la PR.** Para la descripción, usaré `/pr`.
