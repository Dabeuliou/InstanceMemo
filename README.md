# InstanceMemo (v1.0.0)

**InstanceMemo** est un addon léger pour **World of Warcraft Retail (Midnight 12.1.7 — `Interface: 120107`)** et **WoW Forever (1.60.1 — `Interface: 16001`)** qui affiche une fiche synthétique des sorts prioritaires à interrompre ou contrôler dans chaque donjon et raid.

---

## Fonctionnalités v1.0.0

- **Détection automatique d'instance** : charge automatiquement la fiche correspondante dès l'entrée en donjon ou en raid (via l'`instanceID` de `GetInstanceInfo()`), avec **fallback dynamique sur le Codex des donjons (`C_EncounterJournal`)** pour les futures instances non encore répertoriées sur Retail.
- **Catalogue complet (227 fiches, extensions d'origine)** :
  - **200 fiches WoW Retail** classées dans leur **extension d'origine** sur les **12 extensions** (*Midnight*, *The War Within*, *Dragonflight*, *Shadowlands*, *Battle for Azeroth*, *Legion*, *Warlords of Draenor*, *Mists of Pandaria*, *Cataclysm*, *Wrath of the Lich King*, *The Burning Crusade*, *Classic*).
  - **26 fiches WoW Forever (1.60.1)** couvrant **100 % des donjons (19)** et **raids (7)** Classic (avec `spellID` Classic dédiés).
  - **1 fiche d'aperçu** consultable hors instance à tout moment.
- **Sélecteur d'instance intelligent** :
  - **Recherche instantanée** (nom FR/EN, ID ou extension).
  - Filtres **`Tous` | `Donjons` | `Raids`** et **grille de sélection d'extension en 1 clic** (3 colonnes).
  - **Tri alphabétique des donjons** (avec normalisation des accents FR) et **ordre chronologique des patchs pour les raids**, avec bouton contextuel **`Auto`** pour revenir en 1 clic sur l'instance active.
- **Liste des sorts prioritaires** :
  - Nom du lanceur de sort (mob ou `[BOSS]` avec contour doré sur l'icône).
  - Icône et nom localisé du sort récupérés dynamiquement via `C_Spell`, avec **infobulle dédiée isolée** (`InstanceMemoSpellTooltip`, sans conflit avec les hooks globaux de `GameTooltip` tels que CastMetrics) et rafraîchissement en direct pendant le chargement asynchrone.
  - Distinction **KICK** (interruption classique), **STOP** (contrôle : étourdissement, repoussement, désorientation…), **VOL** (Vol de sort Mage / purge magique) et **PURGE** (purge magique, apaisement d'Enrage, dissipation prioritaire).
  - Code couleur par priorité : **Rouge** (`Critique / Wipe`), **Jaune** (`Soin / Buff gênant`), **Orange** (`Important`).
  - Micro-notes tactiques adaptées automatiquement à votre fonction.
- **5 thèmes visuels en direct & 3 modes d'affichage** :
  - **5 thèmes sélectionnables instantanément** (sans `/reload`, via Options ou `/im theme`) : **Grimoire & Or** (par défaut, médaillon parchemin & coins dorés), **Midnight**, **Blizzard Codex**, **Pierre Forgée** et **Ardoise sobre (v1.0)**.
  - **Mode complet** : sélecteur d'instance, barre de rôle avec icônes natives (`Auto (DPS/Tank/Soins) | Tous | Tank | Soins | DPS`), légende `[Kick] [Stop] [Vol] [Purge]` et micro-notes.
  - **Mode compact (`C` ou `/im compact`)** : format mini-HUD pour donjon/raid avec uniquement l'en-tête allégé, la barre de priorité colorée, l'icône, le nom du sort, le lanceur et le badge d'action (hauteur ajustée automatiquement ; infobulle complète toujours disponible au survol).
  - **Barre repliée (`-` / `+`)** : barre de titre minimale.
  - Déplaçable, redimensionnable au pixel près (poignée en bas à droite, dimensions mémorisées séparément en mode complet et compact), verrouillable (`V` / `D`) et masquable (`x`).
- **Panneau d'options Blizzard natif** (`Échap > Options > AddOns > InstanceMemo`, bouton engrenage ou `/im options`) :
  - **Automatismes** : ouverture auto à l'entrée, masquage hors instance, fonction auto en instance, messages dans le chat.
  - **Mode compact** : passage auto en mode compact en instance (grise l'option manuelle), retour auto en mode complet dehors, hauteur auto en mode compact.
  - **Fenêtre & Apparence** : **thème visuel**, verrouillage, infobulles au survol, **opacité du fond (`0 %`–`100 %`, complet & compact)**, **opacité globale (`10 %`–`100 %`)** et échelle (`70 %`–`130 %`).
- **Intégration TitanPanel (`LibDataBroker-1.1`)** :
  - Bouton natif sur la barre TitanPanel (catégorie *Informations*) sans dépendance obligatoire.
  - Infobulle au survol résumant l'instance active, le rôle et jusqu'à **8 sorts prioritaires**.
  - **Clic gauche** : afficher/masquer la fenêtre · **Maj + Clic gauche** : basculer le mode compact · **Clic droit** : ouvrir les options.

---

## Installation

### Joueurs (CurseForge / archive `.zip`)
1. Téléchargez l'archive `InstanceMemo-v1.0.0.zip` (ou installez via CurseForge).
2. Extrayez le dossier `InstanceMemo` dans votre répertoire `AddOns` :
   - **WoW Retail (12.1.7 — `120107`)** : `World of Warcraft\_retail_\Interface\AddOns\InstanceMemo`
   - **WoW Forever (1.60.1 — `16001` / `camelot`)** : `World of Warcraft\_forever_\Interface\AddOns\InstanceMemo`
3. Tapez `/reload` ou lancez le jeu (`InstanceMemo` est classé dans la catégorie **Donjons et raids**).

### Développeurs (déploiement & packaging)
- **Déployer en local** : `Ctrl+Shift+B` dans VS Code / Antigravity ou :
  ```powershell
  .\deploy.ps1 -Target all
  ```
- **Générer le `.zip` de release** : tâche *Packager le .zip de partage* ou :
  ```powershell
  .\package.ps1
  ```
  Génère `dist\InstanceMemo-v<version>.zip` en excluant automatiquement les fichiers de dev (`assets`, `tests`, `.git`, `.vscode`).

---

## Conformité Retail 12.x & WoW Forever 1.60.1

InstanceMemo est conçu comme un **pense-bête tactique statique** 100 % compatible avec les restrictions actuelles (*Secret Values* et suppression des APIs combat héritées) :

- **Aucune lecture de combat en temps réel** : aucun abonnement à `COMBAT_LOG_EVENT_UNFILTERED`, aucun appel à `CombatLogGetCurrentEventInfo`, `UnitCastingInfo`, `UnitChannelInfo`, `UnitAura`, `UnitHealth` ou aux fonctions globales supprimées (`GetSpellInfo`, `GetSpellTexture`).
- **API moderne `C_Spell`** : résolution asynchrone propre via `C_Spell.GetSpellInfo`, `C_Spell.RequestLoadSpellData` et `SPELL_DATA_LOAD_RESULT`.
- **Protection *Secret Values*** : garde systématique via `issecretvalue()` sur les valeurs retournées par le client.
- **Zéro taint** : uniquement des cadres `Frame` / `Button` standards avec `BackdropTemplate` (aucun `SecureActionButtonTemplate`, aucun `UIDropDownMenu`, aucune entrée dans `UISpecialFrames`).

---

## Commandes slash (`/im` ou `/instancememo`)

| Commande | Action |
| :--- | :--- |
| `/im` ou `/im toggle` | Afficher ou masquer la fenêtre |
| `/im show` / `/im hide` | Afficher ou masquer explicitement |
| `/im lock` | Verrouiller ou déverrouiller le déplacement |
| `/im compact` (ou `mini`) | Basculer le mode compact donjon/raid |
| `/im collapse` (ou `min`) | Basculer en barre compacte |
| `/im preview` | Ouvrir la fiche d'aperçu |
| `/im list` | Lister les instances disponibles sur le client actif |
| `/im select <nom ou ID>` | Sélectionner une fiche manuellement |
| `/im current` (ou `auto`) | Re-détecter l'instance actuelle et afficher son `instanceID` |
| `/im role [auto\|all\|tank\|heal\|dps]` | Changer le filtre de fonction (`Auto`, `Tous`, `Tank`, `Soins`, `DPS`) |
| `/im autocompact` | Activer/désactiver le passage auto en mode compact à l'entrée en instance |
| `/im autoshow` | Activer/désactiver l'ouverture auto à l'entrée en instance connue |
| `/im autohide` | Activer/désactiver le masquage auto en quittant une instance |
| `/im options` (ou `opt`, `config`, `settings`) | Ouvrir le panneau des options Blizzard |
| `/im theme [grimoire\|midnight\|codex\|stone\|slate]` | Changer le thème visuel en direct |
| `/im reset` | Réinitialiser la position et l'état d'affichage |
| `/im help` | Afficher l'aide dans le chat |

---

## Architecture

- `InstanceMemo.toc` : manifeste multi-clients (`Interface: 120107, 16001`), catégorie *Donjons et raids*, `OptionalDeps: Titan, LibDataBroker-1.1`.
- `Core/` : `Constants.lua`, `Locales.lua` (`enUS` / `frFR`), `Compat.lua`, `Registry.lua`, `JournalFallback.lua`, `Core.lua`.
- `Data/` :
  - `Data\Preview.lua` (fiche d'aperçu)
  - `Data\Retail\<Extension>.lua` (12 fichiers couvrant de *Classic* à *Midnight*)
  - `Data\Forever\Dungeons.lua` & `Data\Forever\Raids.lua` (100 % du contenu Classic Forever)
- `UI/` : `Theme.lua`, `Dropdown.lua`, `Row.lua`, `MainFrame.lua`, `Options.lua`, `Broker.lua`.

---

## Feuille de route (post-v1.0.0)

- **Filtre de difficulté (Retail)** : `Auto | Toutes | Normal | Héroïque | Mythique` avec détection auto via `difficultyID`.
- **Éditeur de fiches personnalisées** : masquer/réafficher des sorts intégrés, ajouter/modifier des sorts perso (avec résolution par ID, bouton *Ma cible* et suggestions du Codex) et créer des fiches 100 % personnalisées.
- **Partage communautaire** : export/import par string compact `IM1:...` et envoi direct en jeu entre joueurs utilisant InstanceMemo.
- **Utilitaire de groupe & classe** : dissipations alliées, purges / apaisements (*Enrage*) et **buffs à voler par les Mages (*Vol de sort*)**, avec mise en avant selon la classe jouée.
- **Sections futures** : pièges de packs (frontals, tank busters), timings de Furie sanguinaire / Héroïsme.
- **Localisation étendue** : traduction de l'interface (`Core\Locales.lua`) vers d'autres langues (`deDE`, `esES`/`esMX`, `itIT`, `ptBR`, `ruRU`…), résolution automatique du nom des instances dans la langue du client via `GetRealZoneText(instanceID)`, et ouverture aux contributions communautaires pour les notes tactiques.

## Sources & Crédits

- **Données tactiques, `spellID` et guides d'instances** :
  - **Wowhead** (bases de données Retail et Classic)
  - **Icy Veins**, **Method.gg**, **Raider.IO** et **Keystone.guru**
  - **Wago.tools** et **Warcraft Wiki** (références d'icônes `fileDataID` et d'instances)
  - **Blizzard Entertainment** (API natives `C_EncounterJournal` et `C_Spell`)
- Développé avec l'assistance d'**Antigravity** (Google DeepMind).

## Licence

MIT — © 2026 Dabeuliou
