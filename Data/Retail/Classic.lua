local _, IM = ...

-- Classic on Retail — Dungeons (17; Scarlet Monastery 1004/1001 & Scholomance 1007 live in MistsOfPandaria.lua)
IM:RegisterInstance({
    id = "retail_classic_ragefire_chasm",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 389,
    instanceType = "party",
    order = 10,
    name = { frFR = "Gouffre de Ragefeu", enUS = "Ragefire Chasm" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins / Nova de flammes", enUS = "Heal / Flame Nova" },
            caster = { frFR = "Chaman / Cultiste gorge-de-feu", enUS = "Dark Shaman Koranthal / Searing Blade" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins et incantations Feu des cultistes dans la caverne.",
                enUS = "Interrupt heals and Fire casts on Searing Blade and Dark Shaman packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_wailing_caverns",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 43,
    instanceType = "party",
    order = 20,
    name = { frFR = "Cavernes des Lamentations", enUS = "Wailing Caverns" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 8040,
            fallbackName = { frFR = "Sommeil du druide", enUS = "Druid's Slumber" },
            caster = { frFR = "Druide du Croc / Seigneurs", enUS = "Druid of the Fang / Fanglords" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Endort la cible jusqu'à 15 s (souvent le soigneur) — interruption prioritaire.",
                enUS = "Puts target to sleep for up to 15s (often the healer) — top kick priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 3672,
            fallbackName = { frFR = "Toucher guérisseur", enUS = "Healing Touch" },
            caster = { frFR = "Seigneur Cobrahn / Druides du Croc", enUS = "Lord Cobrahn / Druids of the Fang" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin puissant sur les boss et élites — couper dès le début du cast.",
                enUS = "Strong heal on bosses and elites — interrupt immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_deadmines",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 36,
    instanceType = "party",
    order = 30,
    name = { frFR = "Les Mortemines", enUS = "The Deadmines" },
    subtitle = { frFR = "Classique / Cataclysm — Donjon", enUS = "Classic / Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins / Éclair de rage / Bombe", enUS = "Heal / Ragezone / Bomb" },
            caster = { frFR = "Glubtok / Hélix / Vanessa VanCleef", enUS = "Glubtok / Defias Enforcer / Vanessa VanCleef" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper les mages défias sur le bateau et les flammes/soins avant Vanessa.",
                enUS = "Interrupt Defias casters on the ship and heal casts across the dock.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_shadowfang_keep",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 33,
    instanceType = "party",
    order = 40,
    name = { frFR = "Donjon d'Ombrecroc", enUS = "Shadowfang Keep" },
    subtitle = { frFR = "Classique / Cataclysm — Donjon", enUS = "Classic / Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Asphyxie / Malice sombre / Soins", enUS = "Asphyxiate / Stay of Execution / Pain" },
            caster = { frFR = "Baron Ashbury / Lord Walden / Godfrey", enUS = "Baron Ashbury / Dark Creeper / Lord Godfrey" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Ashbury : KICKER absolument Sursis d'exécution après Asphyxie (soigne tout le boss) !",
                enUS = "Ashbury: MUST interrupt Stay of Execution immediately after Asphyxiate!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_blackfathom_deeps",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 48,
    instanceType = "party",
    order = 50,
    name = { frFR = "Profondeurs de Brassenoire", enUS = "Blackfathom Deeps" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Vague de soins / Sommeil / Trait du Vide", enUS = "Healing Wave / Sleep / Void Bolt" },
            caster = { frFR = "Prêtresse / Gardien des profondeurs", enUS = "Blackfathom Priestess / Guardian of the Deep" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Vague de soins et Sommeil sur les prêtresses et boss du Crépuscule.",
                enUS = "Kick Healing Wave and Sleep on Naga Priestesses and Twilight bosses.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_stockade",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 34,
    instanceType = "party",
    order = 60,
    name = { frFR = "La Prison", enUS = "The Stockade" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136183,
            fallbackName = { frFR = "Cri psychique / Peur / Surcharge", enUS = "Fear / Overheat / Shockwave" },
            caster = { frFR = "Randolph Moloch / Seigneur Overheat", enUS = "Hogger / Lord Overheat / Defias Prisoner" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Combattre dans les cellules et stopper les fuyards avant d'aggro les salles voisines.",
                enUS = "Fight inside cells and stop runners from pulling neighboring cells.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_gnomeregan",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 90,
    instanceType = "party",
    order = 70,
    name = { frFR = "Gnomeregan", enUS = "Gnomeregan" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135824,
            fallbackName = { frFR = "Robot d'alerte / Chaîne d'éclairs / Bombes", enUS = "Alarm-o-Bot / Chain Lightning / Bombs" },
            caster = { frFR = "Mekgénieur Thermojoncteur / Électrocuteur", enUS = "Mekgineer Thermaplugg / Dark Iron Agent" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Détruire/étourdir les Robots d'alerte et cliquer les boutons des piliers sur Thermojoncteur.",
                enUS = "Destroy Alarm-o-Bots fast and click pillar buttons on Thermaplugg.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_razorfen_kraul",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 47,
    instanceType = "party",
    order = 80,
    name = { frFR = "Kraal de Tranchebauge", enUS = "Razorfen Kraul" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 3672,
            fallbackName = { frFR = "Toucher guérisseur / Sarments", enUS = "Healing Touch / Entangling Roots" },
            caster = { frFR = "Charlga Trancheflanc / Chaman tête-de-mort", enUS = "Charlga Razorflank / Death's Head Warder" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins des chamans hurans et dissiper les Sarments sur Charlga.",
                enUS = "Interrupt Quilboar heals and Magic dispel Roots on Charlga.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_razorfen_downs",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 129,
    instanceType = "party",
    order = 90,
    name = { frFR = "Souilles de Tranchebauge", enUS = "Razorfen Downs" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 15245,
            fallbackName = { frFR = "Salve de givre / Trait de l'ombre", enUS = "Frostbolt Volley / Shadow Bolt" },
            caster = { frFR = "Amnennar le Porte-froid / Nécromancien", enUS = "Amnennar the Coldbringer / Necromancer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper les incantations d'Amnennar et les invocations de squelettes.",
                enUS = "Interrupt Amnennar frost/shadow casts and skeleton summons.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_uldaman",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 70,
    instanceType = "party",
    order = 100,
    name = { frFR = "Uldaman", enUS = "Uldaman" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Choc de flammes / Soins / Gardiens", enUS = "Flamestrike / Heal / Awaken Guardians" },
            caster = { frFR = "Archaedas / Invocateur ombrelame", enUS = "Archaedas / Shadowforge Conjurer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les soins et chocs de flammes ombrelame et contrôler les statues d'Archaedas.",
                enUS = "Interrupt Shadowforge heals/Flamestrikes and AoE/CC Archaedas statues.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_zul_farrak",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 209,
    instanceType = "party",
    order = 110,
    name = { frFR = "Zul'Farrak", enUS = "Zul'Farrak" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Maléfice / Vague de soins / Totem", enUS = "Hex / Healing Wave / Healing Ward" },
            caster = { frFR = "Zum'rah / Féticheur furie-des-sables", enUS = "Witch Doctor Zum'rah / Sandfury Priest" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Détruire les totems de soins, kicker Maléfice et contrôler les zombies sur Zum'rah.",
                enUS = "Destroy Healing Wards, kick Hex, and manage waves on the pyramid stairs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_maraudon",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 349,
    instanceType = "party",
    order = 120,
    name = { frFR = "Maraudon", enUS = "Maraudon" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136102,
            fallbackName = { frFR = "Regard répulsif / Soins dryades", enUS = "Repulsive Gaze / Healing Touch" },
            caster = { frFR = "Princesse Theradras / Dryade", enUS = "Princess Theradras / Sister of Celebras" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Theradras : s'éloigner pendant Champ de poussière et surveiller les resets d'aggro.",
                enUS = "Theradras: run out of Dust Field and watch threat drops after Repulsive Gaze.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_sunken_temple",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 109,
    instanceType = "party",
    order = 130,
    name = { frFR = "Le temple d'Atal'Hakkar", enUS = "The Temple of Atal'Hakkar" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 605,
            fallbackName = { frFR = "Maléfice / Vague de soins / Sommeil", enUS = "Hex of Jammal'an / Healing Wave / Sleep" },
            caster = { frFR = "Jammal'an / Ogom / Ombre d'Eranikus", enUS = "Jammal'an the Prophet / Shade of Eranikus" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Tuer Ogom en premier, CC le joueur charmé par Jammal'an et détruire les totems de soins.",
                enUS = "Burn Ogom first, CC allies hexed by Jammal'an, and destroy Healing Wards.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_blackrock_depths",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 230,
    instanceType = "party",
    order = 140,
    name = { frFR = "Profondeurs de Rochenoire", enUS = "Blackrock Depths" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Soins (Moira) / Salve d'ombre", enUS = "Heal (Moira) / Shadow Bolt Volley" },
            caster = { frFR = "Princesse Moira / Médecin du Crépuscule", enUS = "Princess Moira Bronzebeard / Anvilrage Medic" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dans la salle du trône, assigner un kick sur Moira pour l'empêcher de soigner l'Empereur !",
                enUS = "In the Imperial Seat, keep an interrupter on Moira so she never heals Thaurissan!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_lbrs",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 229,
    instanceType = "party",
    order = 150,
    name = { frFR = "Bas du pic Rochenoire", enUS = "Lower Blackrock Spire" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose / Vague de soins", enUS = "Polymorph / Healing Wave" },
            caster = { frFR = "Mystique pierre-du-pic / Invocateur", enUS = "Spirestone Mystic / Bloodaxe Evoker" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Métamorphose & Soins des ogres et contrôler les fuyards sur les ponts.",
                enUS = "Kick Polymorph and Healing Wave, and stop low-HP runners on bridges.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_dire_maul",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 429,
    instanceType = "party",
    order = 160,
    name = { frFR = "Hache-Tripes", enUS = "Dire Maul" },
    subtitle = { frFR = "Classique — Donjon (3 ailes)", enUS = "Classic — Dungeon (3 Wings)" },
    interrupts = {
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins / Métamorphose / Sacrifice", enUS = "Heal / Polymorph / Wild Regeneration" },
            caster = { frFR = "Alzzin / Cho'Rush / Bien-né", enUS = "Alzzin / Cho'Rush the Observer / Shen'dralar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Nord : kicker Cho'Rush s'il soigne Gordok ! Est : couper les régénérations d'Alzzin !",
                enUS = "North: kick Cho'Rush heals! East: kick Alzzin's regeneration and satyr casts!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_stratholme",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 329,
    instanceType = "party",
    order = 170,
    name = { frFR = "Stratholme", enUS = "Stratholme" },
    subtitle = { frFR = "Classique — Donjon", enUS = "Classic — Dungeon" },
    interrupts = {
        {
            spellID = 605,
            fallbackName = { frFR = "Domination mentale / Plaindre de banshee", enUS = "Dominate Mind / Banshee Wail" },
            caster = { frFR = "Baronne Anastari / Banshee hurlante", enUS = "Baroness Anastari / Shrieking Banshee" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Domination mentale (charme d'un joueur) et Silence de zone sur les banshees.",
                enUS = "Interrupt Dominate Mind and AoE silence casts on Banshees.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- Classic on Retail — Raids (4; Onyxia 249 & Naxx 533 live in WrathOfTheLichKing.lua)
IM:RegisterInstance({
    id = "retail_classic_molten_core",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 409,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Cœur du Magma", enUS = "Molten Core" },
    subtitle = { frFR = "Classique — Raid 40 joueurs", enUS = "Classic — 40-Player Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Soins des Tisseurs-de-flamme (Sulfuron)", enUS = "Dark Mending (Sulfuron Harbinger)" },
            caster = { frFR = "Prêtres de Sulfuron / Lucifron", enUS = "Flamewaker Priest / Lucifron" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Sulfuron : interrompre les 4 Prêtres ! Lucifron : dissiper les malédictions/magie et CC les joueurs charmés.",
                enUS = "Sulfuron: interrupt the 4 Priests! Lucifron: dispel curses/magic & CC charmed players.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_blackwing_lair",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 469,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Repaire de l'Aile noire", enUS = "Blackwing Lair" },
    subtitle = { frFR = "Classique — Raid 40 joueurs", enUS = "Classic — 40-Player Raid" },
    interrupts = {
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose / Conflagration / Appels de classe", enUS = "Polymorph / Class Call (Nefarian)" },
            caster = { frFR = "Nefarian / Tranchetripe / Techniciens", enUS = "Nefarian / Razorgore / Blackwing Spellbinder" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Razorgore : couper les Mages & dormir les draconides ! Nefarian : attention à l'appel de Prêtre (no heals) !",
                enUS = "Razorgore: kick Mages & sleep adds! Nefarian: watch Priest Call (stop direct heals)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_aq20",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 509,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Ruines d'Ahn'Qiraj (AQ20)", enUS = "Ruins of Ahn'Qiraj (AQ20)" },
    subtitle = { frFR = "Classique — Raid", enUS = "Classic — Raid" },
    interrupts = {
        {
            spellID = 118,
            fallbackName = { frFR = "Explosion arcanique / Cristaux d'Ossirian", enUS = "Arcane Explosion / Ossirian Crystals" },
            caster = { frFR = "Moam / Ossirian l'Intouché", enUS = "Moam / Ossirian the Unscarred" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Moam : bannir/tuer les Démons de mana. Ossirian : cliquer les cristaux pour retirer sa protection !",
                enUS = "Moam: banish/burn Mana Fiends. Ossirian: click crystals to strip Strength of Ossirian!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_classic_aq40",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 531,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Temple d'Ahn'Qiraj (AQ40)", enUS = "Temple of Ahn'Qiraj (AQ40)" },
    subtitle = { frFR = "Classique — Raid 40 joueurs", enUS = "Classic — 40-Player Raid" },
    interrupts = {
        {
            spellID = 605,
            fallbackName = { frFR = "Contrôle mental / Soins de Yauj / Tentacules", enUS = "Mind Control / Great Heal (Yauj) / Eye Beam" },
            caster = { frFR = "Skeram / Princesse Yauj / C'Thun", enUS = "Prophet Skeram / Princess Yauj / C'Thun" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Skeram : CC les joueurs charmés & kick Explosion ! Trio : kick Soins de Yauj ! C'Thun P2 : kick les Tentacules !",
                enUS = "Skeram: CC MC'd allies! Bug Trio: kick Yauj's Great Heal! C'Thun P2: kick Eye Tentacles!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
