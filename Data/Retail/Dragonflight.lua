local _, IM = ...

-- Dragonflight — Dungeons (8; Ruby Life Pools 2521 lives in Midnight.lua)
IM:RegisterInstance({
    id = "retail_df_algethar_academy",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2526,
    instanceType = "party",
    order = 10,
    name = { frFR = "Académie d'Algeth'ar", enUS = "Algeth'ar Academy" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Trait mystique / Explosion de mana", enUS = "Mystic Blast / Mana Void" },
            caster = { frFR = "Sceptre animé / Érudit spectral", enUS = "Spectral Invoker / Corrupted Manafiend" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Trait mystique (Vexamus / Pont) inflige de lourds dégâts AoE — rotation de kicks stricte !",
                enUS = "Mystic Blast deals heavy party AoE — strict interrupt rotation on the bridge!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Éruption de spores / Germination", enUS = "Branch Out / Healing Touch" },
            caster = { frFR = "Ancien envahi / Vilenie fouettante", enUS = "Aggravated Skitterfly / Lasher" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Arbre Ancien : couper les soins/croissance des adds de l'arbre.",
                enUS = "Overgrown Ancient: interrupt lasher heals and Branch Out spawns.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Bourrasque / Coup de bec", enUS = "Gust / Astral Breath" },
            caster = { frFR = "Crawth / Aigles gardiens", enUS = "Crawth / Guardian Sentry" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler les oiseaux autour de l'arène de Crawth pour éviter les charges/repoussements.",
                enUS = "Stop eagle casts around Crawth's arena before playing the goals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_nokhud_offensive",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2516,
    instanceType = "party",
    order = 20,
    name = { frFR = "L'Offensive nokhud", enUS = "The Nokhud Offensive" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Mortel hurlement / Salve de traits mortels", enUS = "Deathly Shout / Mortifying Volley" },
            caster = { frFR = "Orateur funeste ukhel / Teera & Maruuk", enUS = "Ukhel Deathspeaker / Soulharvester" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Cimetière (3e boss) : couper absolument Mortel hurlement & Salves de traits mortels !",
                enUS = "Graveyard area: mandatory interrupts on Deathly Shout and Mortifying Volleys!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Éclair de tempête / Totem de foudre", enUS = "Tempest / Stormbolt" },
            caster = { frFR = "Mandetempête primaliste / Balakar", enUS = "Primalist Stormspeaker / Balakar Khan" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Balakar P2 intermission : couper les 4 Mande-tempête en priorité pendant les boucliers !",
                enUS = "Balakar intermission: interrupt Stormspeakers around the arena immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Cri de ralliement / Cri du clan", enUS = "Rally the Clan / Chant of the Dead" },
            caster = { frFR = "Chef de guerre nokhud / Mystique", enUS = "Nokhud Warspear / Batak" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Stun/repousser pour casser Cri de ralliement (donne du bouclier/dégâts au pack).",
                enUS = "Use stops on Rally the Clan before the pack gains shields/damage.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_azure_vault",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2515,
    instanceType = "party",
    order = 30,
    name = { frFR = "Le Caveau d'Azur", enUS = "The Azure Vault" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Fureur glaciale / Éclat arcanique", enUS = "Icy Bindings / Waking Bane" },
            caster = { frFR = "Tisseuse des arcanes / Flagelleur", enUS = "Arcane Elemental / Shrieking Whelp" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Liens glacials (root de groupe mortel) et Fléau d'éveil (sommeil 6 s) !",
                enUS = "Interrupt Icy Bindings (party root) and Waking Bane (6s sleep)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie sur Liens glacials ou Fléau d'éveil s'ils passent.",
                    enUS = "Healer: Magic dispel Icy Bindings or Waking Bane if missed.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Croissance illusoire / Tome invocateur", enUS = "Erratic Growth / Conjure Lasher" },
            caster = { frFR = "Tome arcanique / Lieur-de-runes", enUS = "Conjured Lasher / Tarasek" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les invocations de flagelleurs et stopper Croissance erratique.",
                enUS = "Interrupt Lasher summons and stop Erratic Growth casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_brackenhide_hollow",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2520,
    instanceType = "party",
    order = 40,
    name = { frFR = "Creux des Fougerobes", enUS = "Brackenhide Hollow" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Pourriture desséchante / Éclair putride", enUS = "Withering Contagion / Hideous Cackle" },
            caster = { frFR = "Sorce-putréfaction / Déchireuse de chair", enUS = "Rotbow Ranger / Bracken Warscourge" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rire hideux (fear de masse) & Contagion : kicks/stops absolus sur tous les gnolls !",
                enUS = "Hideous Cackle (AoE fear) & Withering casts — mandatory kicks/stops!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Toucher de putréfaction / Totem", enUS = "Decay Totem / Touch of Decay" },
            caster = { frFR = "Chaman fougerobe / Poigne-dents", enUS = "Brackenhide Shaper / Gutshot" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Détruire immédiatement les Totems de putréfaction et couper Toucher de putréfaction.",
                enUS = "Destroy Decay Totems instantly and interrupt Touch of Decay.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_halls_of_infusion",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2527,
    instanceType = "party",
    order = 50,
    name = { frFR = "Salles de l'Imprégnation", enUS = "Halls of Infusion" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Déluge d'eau / Déferlante aquatique", enUS = "Aqueous Barrier / Tidal Divergence" },
            caster = { frFR = "Naga imprégnée / Lieu-eau", enUS = "Infuser Sariya / Dazzling Dragonfly" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Barrière aqueuse (énorme bouclier + soin) et Divergence des marées !",
                enUS = "Mandatory interrupts on Aqueous Barrier (huge shield + heal) and Tidal Divergence!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Infusion de confinement / Flash aveuglant", enUS = "Containment Beam / Expulse" },
            caster = { frFR = "Gardien de Tyr / Garde-flammes", enUS = "Refti Defender / Containment Apparatus" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Éviter que les sphères explosent avec Expulser — stun/kick rapide.",
                enUS = "Interrupt Expulse on containment orbs to avoid party-wide knockback/burst.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_neltharus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2519,
    instanceType = "party",
    order = 60,
    name = { frFR = "Neltharus", enUS = "Neltharus" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Déferlante fondue / Trait de lave", enUS = "Molten Core / Lava Bolt" },
            caster = { frFR = "Forgeron djaradin / Lanceur qalashi", enUS = "Qalashi Lavamancer / Thaumaturge" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Noyau fondu (AoE Feu lourde) & Trait de lave : rotation de kicks stricte + utiliser les chaînes sur trash !",
                enUS = "Molten Core & Lava Bolt hit very hard — strict kick rotation + pull Burning Chains!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Armure d'obsidienne / Bouclier", enUS = "Binding Spear / Magma Shield" },
            caster = { frFR = "Forgemaster Gorek / Qalashi", enUS = "Qalashi Blacksmith / Bonechewer" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Casser les canalisations et stuns sur les traqueurs qalashi.",
                enUS = "Stop channels and keep kicks for Thaumaturges.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_uldaman_legacy",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2451,
    instanceType = "party",
    order = 70,
    name = { frFR = "Uldaman : l'héritage de Tyr", enUS = "Uldaman: Legacy of Tyr" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Malédiction d'argent / Chaîne de pierre", enUS = "Curse of Stone / Hail of Stone" },
            caster = { frFR = "Trogg / Érudit de pierre / Sentinel Talondras", enUS = "Stonevault Geomancer / Earthen Weaver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Malédiction de pierre pétrifie un allié (kick ou Malédiction). Grêle de pierres : stun !",
                enUS = "Curse of Stone petrifies an ally (kick or decurse). Hail of Stone: AoE stop!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Régénération / Sceau de protection", enUS = "Stone Shield / Ancient Mending" },
            caster = { frFR = "Garde d'ébène / Géomancien", enUS = "Earthen Custodian / Geomancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins et boucliers de pierre sur les packs nains.",
                enUS = "Interrupt heals and stone shields on earthen trash.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_dawn_of_infinite",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2579,
    instanceType = "party",
    order = 80,
    name = { frFR = "Aube de l'Infini", enUS = "Dawn of the Infinite" },
    subtitle = { frFR = "Dragonflight — Mégadonjon (2 ailes M+)", enUS = "Dragonflight — Mega-Dungeon (2 Wings)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Salve chronotemporelle / Chronobrise", enUS = "Chronoburst / Time-Lost Volley" },
            caster = { frFR = "Chronomancien infini / Chronikar", enUS = "Infinite Chronoweaver / Time-Lost Mage" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dégâts d'Arcane et DoT temporels très élevés (dissipation Magie importante).",
                enUS = "Heavy Arcane damage and temporal DoTs — strict kicks + Magic dispels.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Restauration temporelle / Bénédiction", enUS = "Temporal Restoration / Rewind" },
            caster = { frFR = "Tisse-temps infini / Deios", enUS = "Infinite Timeslicer / Chrono-Lord Deios" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Interrompre les soins temporels sur les packs et garder des stops pour les orbes de Deios.",
                enUS = "Kick temporal heals and stop portal spawns during Deios.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- Dragonflight — Raids (3)
IM:RegisterInstance({
    id = "retail_df_vault_of_incarnates",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2522,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Caveau des Incarnations", enUS = "Vault of the Incarnates" },
    subtitle = { frFR = "Dragonflight — Raid (S1)", enUS = "Dragonflight — Raid (S1)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Éruption primaliste / Orage (Raszageth)", enUS = "Tempest Adds / Primalist Mages (Dathea & Raszageth)" },
            caster = { frFR = "Infuseurs de Dathea / Cherche-tempête de Raszageth", enUS = "Volatile Infusers / Stormseekers" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dathea (plateforme) & Raszageth P2.5 : assigner des kicks dédiés sur les adds Infuseurs/Tempête !",
                enUS = "Dathea platforms & Raszageth P2.5: assign dedicated kicks on Infusers/Stormseekers!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Trait de glace / Éboulement", enUS = "Frostbolt / Earthen Shards (Kurog & Diurna)" },
            caster = { frFR = "Adds de Diurna / Kurog", enUS = "Broodkeeper Diurna Adds / Kurog" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Diurna : rotation de kicks/stuns stricte sur les mages Draconides près des œufs.",
                enUS = "Diurna: strict kick/stun rotation on Drakonid mages near eggs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_aberrus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2569,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Aberrus, le creuset de l'Ombre", enUS = "Aberrus, the Shadowed Crucible" },
    subtitle = { frFR = "Dragonflight — Raid (S2)", enUS = "Dragonflight — Raid (S2)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Bombardement de lave / Néant (Zskarn & Sarkareth)", enUS = "Lava Bolt / Void Blast (Neltharion & Sarkareth)" },
            caster = { frFR = "Adds d'Assaut / Écho de Sarkareth", enUS = "Assault of the Zaqali / Sarkareth Adds" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Assaut des Zaqali : kick les mystiques/flammemages. Sarkareth P2 : contrôler/kick les échos.",
                enUS = "Zaqali Assault: kick mystics/flamemages. Sarkareth P2/P3: CC & kick Void adds.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Corruption aberrante / Contrôle", enUS = "Temporal Shift / Add Stuns" },
            caster = { frFR = "Golems de Zskarn / Expériences", enUS = "Zskarn Golems / Forgotten Experiments" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Zskarn : tuer et ralentir/stopper les golems avant qu'ils activent les pièges.",
                enUS = "Zskarn: stun/slow golems before they activate Dragonfire traps.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_amirdrassil",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2549,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Amirdrassil, l'Espoir du Rêve", enUS = "Amirdrassil, the Dream's Hope" },
    subtitle = { frFR = "Dragonflight — Raid (S3)", enUS = "Dragonflight — Raid (S3)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Salve de feu / Pièges de racines (Tindral & Fyrakka)", enUS = "Flaming Seed / Root Adds (Tindral & Fyrakk)" },
            caster = { frFR = "Adds de Gnarlroot / Fyrakka P2", enUS = "Gnarlroot Tainted Adds / Fyrakk Burning Colossi" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Fyrakka P2 : contrôler/focus les adds avant qu'ils atteignent les Esprits Kaldorei !",
                enUS = "Fyrakk P2: stun/grip/slow Screaming Souls & adds before they reach Kaldorei Spirits!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : remonter les Esprits Kaldorei en priorité pendant la P2 de Fyrakka !",
                    enUS = "Healer: top off Kaldorei Spirits immediately during Fyrakk P2!",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Métamorphose de rêve / Contrôle", enUS = "Polymorph / Song of the Dragon" },
            caster = { frFR = "Conseil des rêves (Pip)", enUS = "Council of Dreams (Pip)" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Conseil des rêves : contrer les mécaniques de chaque membre (canard, ours, charge).",
                enUS = "Council of Dreams: clear Polymorph ducks using flowers/charge cleanly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
