## [1.0.0] - 2026-12-19

### Highlights
- **Initial CurseForge v1.0.0 Release** for **WoW Retail (12.1.7 Midnight)** and **WoW Forever (1.60.1)**.
- **227 Preloaded Dungeon & Raid Sheets (Original Expansions)**:
  - **200 Retail instances** filed under their original expansion across all 12 expansions (*Midnight* through *Classic*), with deep verification across *Midnight*, S2 rotation, and all 9 *Caverns of Time* instances.
  - **26 WoW Forever (Classic) instances**: 100% of dungeons (19) and raids (7) with Classic-era spell IDs.
  - **Dynamic Encounter Journal fallback** on Retail for future uncatalogued instances.
- **`KICK` / `STOP` / `STEAL` (Mage) / `PURGE` Badges**: Dedicated color-coded badges, legend, tooltips, and TitanPanel tags, plus isolated `InstanceMemoSpellTooltip` frame (zero conflict with CastMetrics / global `GameTooltip` hooks).
- **5 Live Visual Themes & `0%` Background Opacity**: Instant theme switcher (**Grimoire & Gold**, **Midnight**, **Blizzard Codex**, **Forged Stone**, **Minimal Slate**) via Options or `/im theme`, native WoW role icons, `0%`–`100%` background opacity, and `10%`–`100%` global opacity.
- **Smart Instance Picker & Sorting**: Instant search, `All | Dungeons | Raids` filters, 1-click 3-column expansion selector, **alphabetical dungeon sorting** (accent-insensitive), and **chronological patch order for raids**.
- **TitanPanel / `LibDataBroker-1.1` Support**: Hover summary of the active instance and quick-toggle clicks directly from your TitanPanel bar.
- **100% Retail 12.x & Forever 1.60.1 Compliant**: Zero combat log hooks, Secret-Value (`issecretvalue`) safe, and zero-taint UI.

### Sources & Credits
- Data & guides: **Wowhead** (Retail & Classic), **Icy Veins**, **Method.gg**, **Raider.IO**, **Keystone.guru**, **Wago.tools / Warcraft Wiki**, and Blizzard's `C_EncounterJournal` / `C_Spell` APIs.
- Developed with the assistance of **Antigravity** (Google DeepMind).
