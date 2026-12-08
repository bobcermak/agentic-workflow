# <název>

<Jedna nebo dvě věty: co projekt dělá.>

## Spuštění

<Co je potřeba nainstalovat a jak projekt spustit.>

## Dokumentace

- `CLAUDE.md`: pravidla a příkazy pro práci v projektu.
- `docs/REQUIREMENTS.md`: co projekt musí umět.
- `docs/ARCHITECTURE.md`: přehled a seznam speců.
- `docs/specs/`: jak fungují části projektu, funkce a toky.
- `docs/DECISIONS.md`: důvody rozhodnutí.
- `docs/TASKS.md`: aktuální práce.

## Práce s Claude Code

Projekt používá plugin [agentic-workflow](https://github.com/bobcermak/agentic-workflow):

```
/plugin marketplace add bobcermak/agentic-workflow
/plugin install workflow@agentic-workflow
```

Skills projektu obnovíš příkazem `npx skills install`.
