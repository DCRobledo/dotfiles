---
description: Redacta la descripción de la PR a partir del diff de la rama actual
---

Revisa el diff de la rama actual contra la rama principal (`git diff` y `git log` desde el merge-base) y redacta la descripción de la PR en el idioma que use el repo (inglés por defecto):

- **Why**: problema de usuario o de negocio que resuelve (enlaza el ticket si aparece en commits o rama).
- **What**: cambios principales, en viñetas.
- **How it was tested**: comandos ejecutados y pruebas manuales. Si no se ha probado algo, dilo.
- **Screenshots**: deja un hueco si hay cambios de UI.
- **Impact**: métricas, eventos de analytics o feature flags afectados; riesgos y plan de rollback si aplica.

Si el repo tiene plantilla de PR (`.github/pull_request_template.md`), úsala en su lugar.

**No crees la PR ni hagas push**: solo devuélveme el texto.
