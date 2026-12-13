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
- **EN** : `Lightweight tactical memo for WoW Retail (12.1.7) & Forever (1.60.1): auto-loads priority Kick/Stop interrupts across 227 dungeons and raids with compact HUD, role filter, and TitanPanel support.`
- **FR** : `Pense-bête tactique léger pour WoW Retail (12.1.7) et WoW Forever (1.60.1) : charge automatiquement les sorts prioritaires à Kick/Stop sur 227 donjons et raids, avec mode compact, filtre de rôle et support TitanPanel.`

---

## Description complète à coller sur CurseForge (Markdown)

```markdown
# InstanceMemo

**InstanceMemo** is a lightweight, zero-taint tactical cheat-sheet addon for **World of Warcraft Retail (Midnight 12.1.7)** and **WoW Forever (1.60.1)**.  
It automatically loads a clean, scannable list of priority spells to **KICK** or **STOP** whenever you step into a dungeon or raid — and lets you browse all **227 instances** outside combat to prepare before a run.

*(Version française résumée plus bas ↓)*

---

## Key Features

- **Automatic Instance Detection**: Immediately loads the matching sheet upon entering any dungeon or raid (`GetInstanceInfo()`), with optional auto-open and auto-hide outside instances.
- **Massive 227-Instance Catalog**:
  - **200 WoW Retail sheets** covering all **12 expansions** from *Classic* to *Midnight* (including full Midnight S1/S2 Mythic+ & raids).
  - **26 WoW Forever (Classic) sheets**: 100% of dungeons (19) and raids (7).
  - **Dynamic Encounter Journal Fallback**: Entering a brand-new uncatalogued Retail instance automatically extracts interruptible and deadly boss abilities from `C_EncounterJournal`.
- **Smart Searchable Instance Picker**:
  - Instant search by localized name, English name, expansion, or instance ID.
  - `All | Dungeons | Raids` quick filters + **1-click 3-column expansion grid**.
- **Clear KICK vs STOP Tactical Breakdown**:
  - Caster name (`[BOSS]` tagged) and localized spell icon & name via `C_Spell`, with full native hover tooltips + tactical note.
  - Visual distinction between **`KICK`** (standard interrupt) and **`STOP`** (stun, knockback, disorient, fear, grip).
  - Color-coded priority bars: **Red** (*Critical / Wipe*), **Yellow** (*Heal / Dispel-worthy Buff*), **Orange** (*High Priority*).
- **Role-Aware Filtering (`Auto | All | Tank | Heal | DPS`)**: Automatically adapts to your assigned role in dungeons/raids (e.g., showing healer-specific dispel warnings) or lets you switch manually anytime.
- **3 Ergonomic Display Modes**:
  1. **Full Mode**: Searchable selector, role bar, legend, and full tactical notes.
  2. **Ultra-Compact HUD Mode (`C` or `/im compact`)**: Minimal footprint during runs — shows only the slim title bar, priority bar, icon, spell name, caster, and `[KICK]`/`[STOP]` badge, with automatic height fitting.
  3. **Collapsed Bar (`-`/`+`)**: Single slim header bar.
- **Independent Customizations**: Separate saved sizes for Full & Compact modes, pixel-accurate bottom-right resizing, position lock, independent background opacities, global transparency, and UI scale (`70%–130%`), all configurable in **Esc > Options > AddOns > InstanceMemo**.
- **Native TitanPanel Support (`LibDataBroker-1.1`)**: Optional zero-dependency button on your TitanPanel bar showing a hover summary of the active instance (top 8 priority spells, role, counts) and click shortcuts (`Left-click`: toggle window, `Shift + Left-click`: toggle compact mode, `Right-click`: options).

---

## 100% Retail 12.x Midnight & Forever Compliant

InstanceMemo is designed from the ground up as a **static tactical reference**:
- **No combat log reading**: No `COMBAT_LOG_EVENT_UNFILTERED`, no `UnitCastingInfo` / `UnitAura` combat hooks, and no removed legacy globals (`GetSpellInfo`).
- **Modern `C_Spell` & `Settings` APIs** with full **Secret Value (`issecretvalue`)** protection.
- **Bilingual UI & Data**: Built-in **English (`enUS`)** and **French (`frFR`)** support.

---

## Slash Commands (`/im` or `/instancememo`)

- `/im` or `/im toggle` — Show or hide window
- `/im compact` — Toggle ultra-compact dungeon HUD mode
- `/im collapse` — Collapse/expand header bar
- `/im lock` — Lock/unlock position and size
- `/im role [auto|all|tank|heal|dps]` — Set role filter
- `/im select <name or ID>` — Manually open any instance sheet
- `/im current` — Re-detect current instance and print its `instanceID`
- `/im preview` — Open the visual showcase sheet
- `/im options` — Open the Blizzard Options panel
- `/im reset` — Reset position and display settings

---

## En français (Résumé)

**InstanceMemo** est un pense-bête tactique léger pour **WoW Retail (12.1.7 Midnight)** et **WoW Forever (1.60.1)** :
- **227 fiches prêtes à l'emploi** (200 donjons & raids Retail sur les 12 extensions + 100 % des 26 donjons & raids de WoW Forever + fallback automatique sur le Codex des donjons).
- **Détection automatique** à l'entrée en donjon/raid et **sélecteur avec recherche + grille d'extensions en 1 clic** hors instance.
- **Distinction claire `KICK` / `STOP`**, priorité par couleur (Critique, Soin/Buff, Important), **filtre par rôle** (`Auto | Tous | Tank | Soins | DPS`), **mode compact mini-HUD**, panneau d'options complet et **bouton TitanPanel** natif.
```
