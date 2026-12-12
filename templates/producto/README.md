# Carpeta de producto — [Nombre del producto / área]

> Second brain del producto. Claude Code lo lee antes de trabajar y lo actualiza después.
> **Vive fuera del repo de la empresa** (al menos hasta que el equipo decida adoptarla).

## Índice

| Archivo | Qué contiene | Cuándo se toca |
|---|---|---|
| [estrategia.md](estrategia.md) | Para quién es, qué problema resuelve, cómo se mide el éxito | Al empezar; se revisa cada trimestre |
| [user-journey.md](user-journey.md) | El recorrido del usuario de principio a fin. **La columna vertebral** | Cada vez que una feature cambia un paso |
| [metricas.md](metricas.md) | Métricas, dónde se miden y valores actuales | Al lanzar y al revisar resultados |
| [decisiones.md](decisiones.md) | Decision log: qué se decidió y por qué | Cada vez que se cierra una decisión importante |
| [features/](features/) | Un archivo por feature (spec + estado + resultado) | Durante todo el ciclo de la feature |
| [prototipos/](prototipos/) | Prototipos HTML desechables para validar ideas | Antes de construir |

## Flujo de trabajo

```
conversación → /prototipo → validar con el experto → /spec → construir (wt) → /merge-ready → /pr → lanzar → /actualizar-producto
```

1. **Hablar** con quien tiene el problema (domain expert, soporte, usuarios). Apuntar lo importante en la feature.
2. **`/prototipo <idea>`** → prototipo no funcional en `prototipos/`. Enseñarlo y ajustar.
3. **`/spec <idea>`** → spec corto en `features/<nombre>.md`, enlazado al paso del journey que cambia.
4. **Construir** en un worktree aislado (`wt feat/nombre`).
5. **`/merge-ready`** → verificación completa (tipos, tests, coste y rendimiento) antes de la PR.
6. **`/pr`** → descripción de la PR.
7. **Lanzar** con la checklist de `features/<nombre>.md`.
8. **`/actualizar-producto`** → journey, decisiones y métricas al día.

## Reglas para Claude
- Lee este README, `estrategia.md` y `user-journey.md` antes de proponer o construir algo de producto.
- Enlaza siempre los archivos entre sí (feature ↔ paso del journey ↔ decisión ↔ métrica).
- No inventes datos: si falta información, déjala como pregunta abierta.
- Nada de secretos ni datos personales de usuarios en esta carpeta.
