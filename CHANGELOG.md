# Changelog

## [1.0.0] - 2026-12-19

### Added
- **Full multi-client catalog (227 sheets, original expansions)**:
  - **WoW Retail (`12.1.7` / `120107`)**: **200 curated dungeons & raids** filed under their **original expansion** across all 12 expansions (*Midnight*, *The War Within*, *Dragonflight*, *Shadowlands*, *Battle for Azeroth*, *Legion*, *Warlords of Draenor*, *Mists of Pandaria*, *Cataclysm*, *Wrath of the Lich King*, *The Burning Crusade*, *Classic*).
  - **WoW Forever (`1.60.1` / `16001`)**: **26 curated sheets** covering 100% of Classic dungeons (19) and raids (7) with Classic-era spell IDs.
  - **Preview showcase sheet** always available outside instances for quick testing.
  - Audited and verified spell IDs across the catalog (including deep pass over all 16 *Midnight* instances, S2 rotation dungeons *Ruby Life Pools* / *Temple of Sethraliss* / *King's Rest*, and all 9 *Caverns of Time* instances).
- **4 Action Types (`KICK` / `STOP` / `STEAL` / `PURGE`)**: Dedicated badges, legend entries, tooltips, and TitanPanel colors for interrupts (`KICK`), CC stops (`STOP`), Mage Spellsteal (`STEAL` / `VOL`), and magic purges / Enrage soothes / dispels (`PURGE`).
- **5 Live Visual Themes & Extended Transparency (`UI\Theme.lua`, `UI\Options.lua`, `UI\MainFrame.lua`)**:
  - Instant theme switching (Options dropdown or `/im theme`): **Grimoire & Gold** (default, scroll medallion & ornate corners), **Midnight**, **Blizzard Codex**, **Forged Stone**, and **Minimal Slate**.
  - Background opacity sliders down to **`0%`–`100%`** (Full & Compact modes) and global window opacity **`10%`–`100%`**.
  - Native WoW role icons (`Tank`, `Heal`, `DPS`) and single-highlight `Auto (Role)` button.
- **Isolated Spell Tooltip (`Core\Compat.lua`)**: Dedicated `InstanceMemoSpellTooltip` frame with live refresh on `SPELL_DATA_LOAD_RESULT`, preventing conflicts with global `GameTooltip` hooks (e.g., CastMetrics Shift modifier).
- **Dynamic Encounter Journal Fallback (`Core\JournalFallback.lua`)**: On Retail, entering an uncatalogued future instance automatically extracts interruptible and deadly boss abilities from `C_EncounterJournal` (combat-lockdown & Secret-Value safe).
- **Searchable, Sorted & Grouped Instance Selector (`UI\Dropdown.lua`, `Core\Registry.lua`)**: Instant text search, `All | Dungeons | Raids` filter pills, 1-click 3-column expansion chip picker, **alphabetical dungeon sorting** (accent-insensitive), and **chronological patch order for raids**.
- **3 Display Modes & Pixel-Exact Resizing (`UI\MainFrame.lua`)**: Full mode, Ultra-Compact HUD mode (`C` or `/im compact`), and Collapsed title bar (`-`/`+`), `TOPLEFT`-pinned precise cursor-delta resizing, and lock toggle (`V`/`D`).
- **Native Blizzard Settings Panel (`UI\Options.lua`)**: Grouped sections (*Automation*, *Compact Mode*, *Window & Appearance*) with dependency-aware controls, theme selector, opacity sliders (`0%`–`100%` / `10%`–`100%`), UI scale (`70%–130%`), and tooltip toggle.
- **TitanPanel Integration (`UI\Broker.lua`)**: Optional zero-dependency `LibDataBroker-1.1` launcher in the *Information* category with live instance hover summary (top 8 priority spells, role, counts) and Left/Shift+Left/Right click shortcuts.
- **Bilingual (`enUS` & `frFR`) & Addon List Categorization**: Categorized under *Dungeons & Raids* / *Donjons et raids*, with full Midnight 12.x Secret-Value & `C_Spell` compliance.
- **Packaging & Release Kit**: Added `LICENSE` (MIT), `.pkgmeta`, `package.ps1`, `CURSEFORGE.md`, and VS Code packaging task.

### Credits
- Data & encounter guides sourced from **Wowhead** (Retail & Classic), **Icy Veins**, **Method.gg**, **Raider.IO**, **Keystone.guru**, **Wago.tools / Warcraft Wiki**, and Blizzard's `C_EncounterJournal` / `C_Spell` APIs.
- Developed with the assistance of **Antigravity** (Google DeepMind).
