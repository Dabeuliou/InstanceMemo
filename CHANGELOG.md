# Changelog

## [1.0.0] - 2026-12-13

### Added
- **Full multi-client catalog (227 sheets)**:
  - **WoW Retail (`12.1.7` / `120107`)**: **200 curated dungeons & raids** split cleanly across all 12 expansions (*Midnight*, *The War Within*, *Dragonflight*, *Shadowlands*, *Battle for Azeroth*, *Legion*, *Warlords of Draenor*, *Mists of Pandaria*, *Cataclysm*, *Wrath of the Lich King*, *The Burning Crusade*, *Classic*).
  - **WoW Forever (`1.60.1` / `16001`)**: **26 curated sheets** covering 100% of Classic dungeons (19) and raids (7).
  - **Preview showcase sheet** always available outside instances for quick testing.
- **Dynamic Encounter Journal Fallback (`Core\JournalFallback.lua`)**: On Retail, entering an uncatalogued future instance automatically extracts interruptible and deadly boss abilities from `C_EncounterJournal` (combat-lockdown & Secret-Value safe).
- **Searchable, Filterable & Grouped Instance Selector (`UI\Dropdown.lua`)**: Instant text search, `All | Dungeons | Raids` filter pills, 1-click 3-column expansion chip picker, and expansion-grouped scrollable list.
- **3 Display Modes & Pixel-Exact Resizing (`UI\MainFrame.lua`)**:
  - **Full mode** with dropdown, role bar (`Auto | All | Tank | Heal | DPS`), legend, and role-tailored tactical notes.
  - **Compact HUD mode** (`C` or `/im compact`) showing only the slim header, priority color bar, spell icon, spell name, caster, and `[KICK]`/`[STOP]` badge with optional auto-fit height.
  - **Collapsed title bar** (`-`/`+`), `TOPLEFT`-pinned precise cursor-delta resizing (separate Full & Compact sizes saved), and lock toggle (`V`/`D`).
- **Native Blizzard Settings Panel (`UI\Options.lua`)**: Grouped sections (*Automation*, *Compact Mode*, *Window & Appearance*) with dependency-aware controls (manual compact toggle automatically disabled when auto-compact in instances is enabled), background opacity sliders for Full/Compact modes, global opacity, UI scale (`70%–130%`), and tooltip toggle.
- **TitanPanel Integration (`UI\Broker.lua`)**: Optional zero-dependency `LibDataBroker-1.1` launcher in the *Information* category with live instance hover summary (top 8 priority spells, role, counts) and Left/Shift+Left/Right click shortcuts.
- **Bilingual (`enUS` & `frFR`) & Addon List Categorization**: Categorized under *Dungeons & Raids* / *Donjons et raids*, with full Midnight 12.x Secret-Value & `C_Spell` compliance.
- **Packaging & Release Kit**: Added `LICENSE` (MIT), `.pkgmeta`, `package.ps1`, `CURSEFORGE.md`, and VS Code packaging task.
