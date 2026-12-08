# Úkoly

- Nadpis záznamu je pouze ID (`## T-001`); název je v poli `Název`.
- Nové ID = nejvyšší existující ID + 1. ID nepřečíslovávej a nepoužívej znovu.
- Úkol, který závisí čistě na práci člověka, má na konci ID písmeno H (`T-xxxH`).
- Pořadí v souboru není závislost; závislosti jsou pouze v poli `Závislosti`.
- Implementační úkol má ve `Vazby` kritéria `AC-xxx.y`, která splní. Oprava chyby nebo refaktoring odkazuje na kritérium, které oprava splní, nebo nemá vazbu. Ostatní úkoly odkazují na `D-xxx`, nebo nemají vazbu.
- Stavy: `nezahajeno` → `dokonceno`, případně blokovaný nebo zrušený. Úkol ke změně chování vzniká až se schváleným návrhem.
- `dokonceno` vyžaduje vyplněné pole `Ověření` se skutečným výsledkem. Úkol, který měnil chování projektu, má upravené dotčené specy a jeho návrhy jsou přepsané na platný text.
- Nadřazený úkol (`Typ: funkce`) zastřešuje podúkoly, které mají pole `Rodič`. Je `dokonceno`, až když v dokumentaci projektu nezůstal žádný jeho návrh, jeho požadavky jsou ve stavu `platí` a rozhraní jsou zapsaná v architektuře systému (když existuje).
- Blokovaný úkol má důvod a podmínku odblokování; zrušený zachová důvod a jeho návrhy se smažou.
- Dokončené a zrušené úkoly zůstávají v tomto souboru.

## Vzor záznamu (není úkol, nevyčerpává ID)

```markdown
## T-001

- Název: Stručný lidský název.
- Cíl: Pozorovatelný výsledek.
- Rodič: T-xxx, nebo žádný.
- Vazby: AC-xxx.y, D-xxx, nebo žádné.
- Rozsah: Co se mění; co je výslovně mimo úkol.
- Závislosti: T-xxx, nebo žádné.
- Riziko: Hlavní relevantní riziko.
- Hotovo když: Kritéria z `Vazby` jsou ověřená; případné další podmínky.
- Ověření:
  - Plán: Jaké kontroly se provedou a jak.
  - Výsledek: (vyplnit po provedení) revize, příkaz/postup, výstup,
    prostředí, neprovedené kontroly, odchylky.
- Stav: nezahajeno
- Poznámky: (volitelné) důvod blokace/zrušení, odkaz na akceptaci.
```

## Vzor nadřazeného úkolu funkce

```markdown
## T-010

- Název: Stručný lidský název funkce.
- Typ: funkce
- Požadavky: FR-xxx, NFR-xxx.
- Rozhraní: Rozhraní v architektuře systému, která funkce mění, nebo žádná.
- Rizika: Každé relevantní riziko ze sekce `Rizika` v `CLAUDE.md` → AC-xxx.y,
  nebo „netýká se“ s důvodem.
- Stav: nezahajeno
- Poznámky: (volitelné)
```

## Záznamy
