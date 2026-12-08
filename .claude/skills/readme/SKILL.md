---
name: readme
description: Vytvoří nebo přepíše profesionální, vizuálně působivé README projektu: hero banner, badge, screenshoty v mockupech zařízení, diagram architektury, funkce, rychlý start a struktura. Použij sám, když uživatel chce README ("udělej README", "hezké README", "README pro GitHub"), a nabídni ho na konci setupu nebo před zveřejněním projektu.
argument-hint: [co zdůraznit]
---

Tvoříš README projektu. Zdůraznit: $ARGUMENTS

Nic nepřepisuj bez schválení. Piš v jazyce dokumentace projektu (sekce `Jazyk` v `CLAUDE.md`, jinak se zeptej). Fakta ber z kódu a `docs/`, nic si nevymýšlej: funkce, příkazy a stack musí odpovídat skutečnosti.

## 1. Průzkum
- Přečti `CLAUDE.md`, stávající `README.md`, `docs/ARCHITECTURE.md`, `docs/REQUIREMENTS.md`, manifesty (`package.json`, `pyproject.toml`…), licenci a skripty pro spuštění.
- Zjisti typ projektu: web nebo aplikace s UI, mobilní aplikace, API, knihovna, CLI. Podle toho zvol vizuály (krok 3).
- Najdi existující logo, ikonu, barvy značky (Tailwind config, CSS proměnné, `theme`) a screenshoty.
- Zjisti, kde je repo na GitHubu (`git remote -v`), kvůli odkazům a badge.

## 2. Návrh
Ukaž uživateli osnovu a vizuály, které vytvoříš, a počkej na schválení. Výchozí osnova (vynech, co se projektu netýká):
1. **Hlavička** uprostřed: logo nebo hero banner, název, jedna věta, co projekt dělá a pro koho, řádek badge (licence, verze, CI, hlavní technologie přes `https://img.shields.io`), odkazy (demo, dokumentace).
2. **Hero vizuál**: mockup s aplikací (krok 3), u API nebo knihovny ukázka použití v bloku kódu, u CLI ukázka výstupu terminálu.
3. **Funkce**: tabulka nebo mřížka 4 až 8 hlavních funkcí s krátkým popisem, bez vaty.
4. **Rychlý start**: požadavky, instalace, spuštění. Příkazy ověř, že existují.
5. **Jak to funguje**: diagram v Mermaidu z `docs/ARCHITECTURE.md` a odkazy na specy.
6. **Screenshoty**: galerie dalších obrazovek v tabulce 2 sloupce, u mobilu telefony vedle sebe.
7. **Stack**: technologie s badge nebo ikonami.
8. **Struktura projektu**: zkrácený strom složek s popisem.
9. **Konfigurace**: proměnné prostředí v tabulce (bez hodnot tajných klíčů).
10. **Dokumentace a přispívání**: odkazy na `docs/`, `CLAUDE.md`, licenci.

Pravidla vzhledu: GitHub Flavored Markdown, admonitions (`> [!TIP]`), střídmé emoji jen v nadpisech, žádné dlouhé pomlčky, krátké odstavce, obrázky s `alt` textem a pevnou šířkou (`<img width="...">`), světlý i tmavý motiv (`<picture>` s `prefers-color-scheme`, když vyrábíš banner).

## 3. Vizuály
Všechny soubory ukládej do `.github/readme/` a odkazuj relativně.

**Hero banner** (vždy, když projekt nemá vlastní): SVG 1280×320 s názvem, jednou větou a jemným pozadím v barvách značky (gradient, mřížka nebo tvary). Text jako `<text>` se systémovým písmem, bez externích fontů a obrázků. Vytvoř `banner-light.svg` a `banner-dark.svg`. Když je k dispozici skill `frontend-design`, řiď se jím pro typografii a barvy.

**Screenshoty** (projekt s UI):
1. Spusť aplikaci podle `README` nebo `package.json` (dev server na pozadí). Když spuštění potřebuje tajné klíče nebo databázi, zeptej se, jestli použít demo data, nebo screenshoty dodá uživatel.
2. Vyfoť hlavní obrazovky přes Playwright: desktop 1280×800 a mobil 390×844 (`npx playwright screenshot --viewport-size=1280,800 <url> desktop.png`). Když je k dispozici skill `webapp-testing`, použij ho na proklikání a naplnění daty. Uživateli předem řekni, že se stáhne Playwright a prohlížeč, a počkej na souhlas.
3. Vyber nejhezčí stav obrazovek: naplněná data, žádné chyby ani prázdné seznamy.

**Mockupy**: šablona `${CLAUDE_SKILL_DIR}/mockup.html` vloží screenshot do rámu zařízení. Zkopíruj ji vedle screenshotů a vyfoť:
```
npx playwright screenshot --viewport-size=1600,1000 "file:///<cesta>/mockup.html?layout=duo&desktop=desktop.png&mobile=mobile.png&url=<doména>&bg1=<hex>&bg2=<hex>&accent=<hex>" hero.png
```
Parametry: `layout` (`browser`, `phone`, `duo`), `desktop`, `mobile`, `url` (text v adresním řádku), `caption`, barvy `bg1`, `bg2`, `accent` bez `#`, `transparent=1` pro průhledné pozadí. Pro `phone` použij viewport 600×1000. Pomocný `mockup.html` po vyfocení smaž.

**Animace** (volitelně, jen na žádost): krátké GIF demo hlavního toku.

Hotové obrázky ukaž uživateli (přečti je) a uprav, co se mu nelíbí.

## 4. Zápis
Po schválení zapiš `README.md` a soubory v `.github/readme/`. Ověř, že všechny relativní odkazy a obrázky existují a že příkazy v rychlém startu odpovídají skriptům projektu.

## 5. Závěr
Uveď vytvořené soubory a co by README ještě vylepšilo (demo, logo, GIF). Připomeň commit.