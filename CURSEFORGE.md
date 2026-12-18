# Fiche CurseForge — InstanceMemo (v1.0.0)

Copiez-collez les informations ci-dessous lors de la création du projet sur CurseForge.

---

## Paramètres du projet CurseForge

- **Nom du projet** : `InstanceMemo`
- **Slug suggéré** : `instancememo`
- **Catégorie principale** : `Dungeons & Raids`
- **Catégories secondaires** : `Boss Encounters`, `Mythic+` (optionnel)
- **Licence** : `MIT License`
- **Logo / Icône CurseForge** : `assets/InstanceMemo-logo.png` *(générée dans le style `INV_Misc_Note_01` avec bordure métallique WoW)*
- **Versions de jeu supportées** :
  - `World of Warcraft Retail` — `12.1.7` (`Interface: 120107`)
  - `World of Warcraft Classic` / `WoW Forever` — `1.60.1` (`Interface: 16001`)
- **Archive prête à uploader** : `dist/InstanceMemo-v1.0.0.zip` *(générée par `.\package.ps1`)*

### Résumé court (Summary — 1 à 2 phrases)
- **EN** : `Lightweight tactical memo for WoW Retail (12.1.7) & Forever (1.60.1): auto-loads priority Kick/Stop/Steal/Purge spells across 227 dungeons and raids, with 5 live themes, 0% bg opacity, compact HUD, role filter, and TitanPanel support.`
- **FR** : `Pense-bête tactique léger pour WoW Retail (12.1.7) et WoW Forever (1.60.1) : charge automatiquement les sorts prioritaires (Kick, Stop, Vol, Purge) sur 227 donjons et raids, avec 5 thèmes en direct, transparence jusqu'à 0 %, mode compact, filtre de rôle et support TitanPanel.`

---

## Description complète à coller sur CurseForge (Markdown)

```markdown
# InstanceMemo

**InstanceMemo** is a lightweight, zero-taint tactical cheat-sheet addon for **World of Warcraft Retail (Midnight 12.1.7)** and **WoW Forever (1.60.1)**.  
It automatically loads a clean, scannable list of priority spells to **KICK**, **STOP**, **STEAL** (Mage Spellsteal), or **PURGE** (Purge / Enrage Soothe / Dispel) whenever you step into a dungeon or raid — and lets you browse all **227 instances** outside combat to prepare before a run.

*(Version française résumée plus bas ↓)*

---

## Key Features

- **Automatic Instance Detection**: Immediately loads the matching sheet upon entering any dungeon or raid (`GetInstanceInfo()`), with optional auto-open and auto-hide outside instances.
- **Massive 227-Instance Catalog (Original Expansions)**:
  - **200 WoW Retail sheets** grouped under their **original expansion** across all **12 expansions** from *Classic* to *Midnight* (no seasonal misfiling).
  - **26 WoW Forever (Classic) sheets**: 100% of dungeons (19) and raids (7) using Classic-era spell IDs.
  - **Dynamic Encounter Journal Fallback**: Entering a brand-new uncatalogued Retail instance automatically extracts interruptible and deadly boss abilities from `C_EncounterJournal`.
- **Smart Searchable Instance Picker**:
  - Instant search by localized name, English name, expansion, or instance ID.
  - `All | Dungeons | Raids` quick filters + **1-click 3-column expansion grid**.
  - **Alphabetical dungeon sorting** (accent-insensitive) within each expansion, while **raids follow chronological patch order**.
- **Clear KICK / STOP / STEAL / PURGE Breakdown**:
  - Caster name (`[BOSS]` tagged with gold icon frame) and localized spell icon & name via `C_Spell`, with verified Wowhead spell IDs and live-refreshing isolated hover tooltips (`InstanceMemoSpellTooltip` — never conflicts with global `GameTooltip` hooks such as CastMetrics).
  - Visual distinction between **`KICK`** (interrupt), **`STOP`** (stun/knockback/CC), **`STEAL`** (Mage Spellsteal / high-value Magic steal), and **`PURGE`** (Magic purge, Enrage Soothe, priority dispel).
  - Color-coded priority bars: **Red** (*Critical / Wipe*), **Yellow** (*Heal / Buff*), **Orange** (*High Priority*).
- **Role-Aware Filtering (`Auto | All | Tank | Heal | DPS`)**: Automatically adapts to your assigned role in dungeons/raids (`Auto (DPS)` / `Auto (Tank)` / `Auto (Heal)` single-highlight button) with native WoW role icons and role-specific notes.
- **5 Live Visual Themes & Extended Transparency**:
  - Switch instantly (no `/reload`) in Options or via `/im theme` between **Grimoire & Gold** (default), **Midnight**, **Blizzard Codex**, **Forged Stone**, and **Minimal Slate**.
  - Full-mode and compact-mode background opacity sliders down to **`0%`–`100%`** (pure text & icons overlay) and global window opacity **`10%`–`100%`**.
- **3 Ergonomic Display Modes**:
  1. **Full Mode**: Scroll medallion, searchable selector, role bar, legend, and full tactical notes.
  2. **Ultra-Compact HUD Mode (`C` or `/im compact`)**: Minimal footprint during runs — shows only the slim title bar, priority bar, icon, spell name, caster, and action badge, with automatic height fitting.
  3. **Collapsed Bar (`-`/`+`)**: Single slim header bar.
- **Independent Customizations**: Separate saved sizes for Full & Compact modes, pixel-accurate bottom-right resizing, position lock, and UI scale (`70%–130%`), all configurable in **Esc > Options > AddOns > InstanceMemo**.
- **Native TitanPanel Support (`LibDataBroker-1.1`)**: Optional zero-dependency button on your TitanPanel bar showing a hover summary of the active instance (top 8 priority spells, role, counts) and click shortcuts (`Left-click`: toggle window, `Shift + Left-click`: toggle compact mode, `Right-click`: options).

---

## 100% Retail 12.x Midnight & Forever Compliant

InstanceMemo is designed from the ground up as a **static tactical reference**:
- **No combat log reading**: No `COMBAT_LOG_EVENT_UNFILTERED`, no `UnitCastingInfo` / `UnitAura` combat hooks, and no removed legacy globals (`GetSpellInfo`).
- **Modern `C_Spell` & `Settings` APIs** with full **Secret Value (`issecretvalue`)** protection and an **isolated tooltip frame** (`InstanceMemoSpellTooltip`).
- **Bilingual UI & Data**: Built-in **English (`enUS`)** and **French (`frFR`)** support.

---

## Slash Commands (`/im` or `/instancememo`)

- `/im` or `/im toggle` — Show or hide window
- `/im compact` — Toggle ultra-compact dungeon HUD mode
- `/im collapse` — Collapse/expand header bar
- `/im lock` — Lock/unlock position and size
- `/im role [auto|all|tank|heal|dps]` — Set role filter
- `/im theme [grimoire|midnight|codex|stone|slate]` — Change visual theme live
- `/im select <name or ID>` — Manually open any instance sheet
- `/im current` — Re-detect current instance and print its `instanceID`
- `/im preview` — Open the visual showcase sheet
- `/im options` — Open the Blizzard Options panel
- `/im reset` — Reset position and display settings

---

## Sources & Credits

- **Tactical data, spell IDs & encounter guides**:
  - **Wowhead** (Retail & Classic databases)
  - **Icy Veins**, **Method.gg**, **Raider.IO**, and **Keystone.guru**
  - **Wago.tools** & **Warcraft Wiki** (icon fileDataIDs and spell/instance references)
  - **Blizzard Entertainment** (`C_EncounterJournal` & `C_Spell` in-game APIs)
- **Development**: Developed with the assistance of **Antigravity** (Google DeepMind).

---

## En français (Résumé)

**InstanceMemo** est un pense-bête tactique léger pour **WoW Retail (12.1.7 Midnight)** et **WoW Forever (1.60.1)** :
- **227 fiches prêtes à l'emploi** classées dans leur **extension d'origine** (200 donjons & raids Retail sur les 12 extensions + 100 % des 26 donjons & raids de WoW Forever + fallback automatique sur le Codex des donjons).
- **Détection automatique**, recherche instantanée + **grille d'extensions en 1 clic**, **tri alphabétique des donjons** et **ordre chronologique des patchs pour les raids**.
- **Distinction claire `KICK` / `STOP` / `VOL` (Mage) / `PURGE` (Apaisement / Dissipation)**, priorité par couleur, **filtre par rôle** (`Auto | Tous | Tank | Soins | DPS`) avec icônes natives, **infobulle isolée** (compatible CastMetrics), **5 thèmes visuels en direct** (*Grimoire & Or* par défaut), **transparence du fond jusqu'à `0 %`**, **mode compact mini-HUD** et **bouton TitanPanel** natif.
- **Sources & Crédits** : données et `spellID` vérifiés via **Wowhead** (Retail & Classic), **Icy Veins**, **Method.gg**, **Raider.IO**, **Keystone.guru**, **Wago.tools / Warcraft Wiki** et les API natives **Blizzard** (`C_EncounterJournal`, `C_Spell`). Développé avec l'assistance d'**Antigravity** (Google DeepMind).
```
