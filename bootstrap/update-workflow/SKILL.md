---
name: update-workflow
description: Převezme do aktuálního projektu novou verzi agentic workflow, i když jeho kopie workflow v projektu chybí, je stará nebo rozbitá. Spouští ho jen uživatel.
disable-model-invocation: true
---

Aktualizuješ workflow v aktuálním projektu verzí z pluginu.

1. Když projekt nemá `.claude/workflow/`, workflow v něm není nainstalované: doporuč `/install-workflow` a skonči.
2. Zeptej se, jestli nejdřív aktualizovat plugin. Po souhlasu spusť `claude plugin marketplace update agentic-workflow` a `claude plugin update workflow@agentic-workflow` a řekni, ať uživatel spustí `/reload-plugins` nebo začne nové sezení a skill spustí znovu.
3. Přečti `${CLAUDE_PLUGIN_ROOT}/.claude/skills/update-workflow/SKILL.md` a postupuj přesně podle něj, jako by ho uživatel spustil v projektu. Je to stejný postup jako `/update-workflow` v projektu, jen v nejnovější verzi z pluginu, takže funguje i tehdy, když je kopie v projektu stará.