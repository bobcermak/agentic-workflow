---
name: update-workflow
description: Převezme do aktuálního projektu novou verzi agentic workflow, i když jeho kopie workflow v projektu chybí, je stará nebo rozbitá. Spouští ho jen uživatel.
disable-model-invocation: true
---

Aktualizuješ workflow v aktuálním projektu verzí z pluginu.

1. Když projekt nemá `.claude/workflow/`, workflow v něm není nainstalované: doporuč `/install-workflow` a skonči.
2. Přečti `${CLAUDE_PLUGIN_ROOT}/.claude/skills/update-workflow/SKILL.md` a postupuj přesně podle něj, jako by ho uživatel spustil v projektu. Je to stejný postup jako `/update-workflow` v projektu, jen v nejnovější verzi z pluginu, takže funguje i tehdy, když je kopie v projektu stará. Soubory nové verze bere z GitHubu, takže plugin aktualizovat nemusíš. Na aktualizaci pluginu se neptej.