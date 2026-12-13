local _, IM = ...

-- Mists of Pandaria — Dungeons (9)
IM:RegisterInstance({
    id = "retail_mop_jade_serpent",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 960,
    instanceType = "party",
    order = 10,
    name = { frFR = "Temple du Serpent de jade", enUS = "Temple of the Jade Serpent" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Explosion hydrique / Courant purifiant", enUS = "Hydrolance / Tidal Burst" },
            caster = { frFR = "Sage des eaux corrompu / Mari", enUS = "Corrupt Living Water / Wise Mari" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Mari P1 : couper Hydrolance ! Cour : couper Vague déferlante & Cri de doute !",
                enUS = "Mari P1: kick Hydrolance! Courtyard: kick Tidal Burst and Defiling Mist!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait de doute / Souillure", enUS = "Haunting Scream / Dark Claw" },
            caster = { frFR = "Sha du doute / Shambling Infestation", enUS = "Sha of Doubt / Haunting Sha" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Sha des doutes : dissiper Toucher de néant (Magie) et tuer les copies d'ombres vite.",
                enUS = "Haunting Sha: stop Haunting Scream (AoE fear)! Sha of Doubt: Magic dispel Touch of Nothingness.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_stormstout_brewery",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 961,
    instanceType = "party",
    order = 20,
    name = { frFR = "Brasserie Brune d'Orage", enUS = "Stormstout Brewery" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Infusion fermentée / Eau gazeuse", enUS = "Brew Bolt / Fizzy Bubble" },
            caster = { frFR = "Alementaire / Hozen / Yan-Zhu", enUS = "Bubbling Alemental / Yan-Zhu the Uncasked" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Yan-Zhu : utiliser les bulles pétillantes / marteaux et couper ses traits mousseux.",
                enUS = "Yan-Zhu: kick Brew Bolt and dodge Wall of Suds cleanly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_shadopan_monastery",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 959,
    instanceType = "party",
    order = 30,
    name = { frFR = "Monastère des Pandashan", enUS = "Shado-Pan Monastery" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Boule d'éclair / Étreinte de haine", enUS = "Ball of Lightning / Rising Hate" },
            caster = { frFR = "Novice corrompu / Taran Zhu", enUS = "Corrupted Novice / Taran Zhu" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Taran Zhu : méditer dès que Haine atteint 80+ et couper Haine montante !",
                enUS = "Taran Zhu: interrupt Rising Hate and use Meditate when Hatred fills up!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_mogushan_palace",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 994,
    instanceType = "party",
    order = 40,
    name = { frFR = "Palais Mogu'shan", enUS = "Mogu'shan Palace" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Conflagration / Lien de pierre / Tourbillon", enUS = "Conflagrate / Ironhide / Whirlwind" },
            caster = { frFR = "Tisseur de fer / Épreuve du roi", enUS = "Harthak Flameweaver / Ming the Cunning" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Épreuve des Rois : interrompre les tisseurs de flammes et casser Bouclier de foudre.",
                enUS = "Trial of the King: interrupt Flameweaver casts and keep Quilen controlled.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_gate_of_setting_sun",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 962,
    instanceType = "party",
    order = 50,
    name = { frFR = "Porte du Soleil couchant", enUS = "Gate of the Setting Sun" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Éclair résineux / Nuage corrosif", enUS = "Resin Bolt / Swarming Bees" },
            caster = { frFR = "Tisse-résine krithik / Rimok", enUS = "Krik'thik Swarmer / Commander Ri'mok" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les tisseurs sur les remparts et bouger Rimok hors des flaques toxiques.",
                enUS = "Interrupt wall casters and move Ri'mok out of Viscous Fluid.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_niuzao_temple",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1011,
    instanceType = "party",
    order = 60,
    name = { frFR = "Siège du temple de Niuzao", enUS = "Siege of Niuzao Temple" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Résine caustique / Charge", enUS = "Quick-Dry Resin / Gusting Winds" },
            caster = { frFR = "Tisse-résine sik'thik / Commandant Vo'jak", enUS = "Sik'thik Guardian / Wing Leader Ner'onok" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Vo'jak : lancer les tonneaux de goudron ! Ner'onok : utiliser la résine pour traverser le pont.",
                enUS = "Vo'jak: throw Caustic Tar kegs! Ner'onok: kick Gusting Winds or stand in Dried Resin.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_scarlet_halls",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1001,
    instanceType = "party",
    order = 70,
    name = { frFR = "Salles Écarlates", enUS = "Scarlet Halls" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Tome de flammes / Dragon de feu", enUS = "Dragon's Breath / Jolt" },
            caster = { frFR = "Tisseur de flammes Koegler / Érudit écarlate", enUS = "Flameweaver Koegler / Scarlet Scholar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Koegler : interrompre Pyroblaste et éviter son souffle qui brûle les livres.",
                enUS = "Koegler: interrupt Pyroblast and dodge Greater Dragon's Breath.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_scarlet_monastery",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1004,
    instanceType = "party",
    order = 80,
    name = { frFR = "Monastère Écarlate (MoP)", enUS = "Scarlet Monastery (MoP)" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Résurrection de masse / Soins sacrés", enUS = "Mass Resurrection / Heal" },
            caster = { frFR = "Grande inquisitrice Blanchetête / Fanatique", enUS = "High Inquisitor Whitemane / Scarlet Fanatic" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Blanchetête : interrompre absolument Résurrection de masse (ou purge/kick ses Soins) !",
                enUS = "Whitemane: mandatory interrupt on Mass Resurrection and Heal casts!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_scholomance",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1007,
    instanceType = "party",
    order = 90,
    name = { frFR = "Scholomance (MoP)", enUS = "Scholomance (MoP)" },
    subtitle = { frFR = "Mists of Pandaria — Donjon", enUS = "Mists of Pandaria — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve d'ombre / Armure d'os / Peur", enUS = "Shadow Bolt / Bone Armor / Incinerate" },
            caster = { frFR = "Sorcier nécro / Jandice / Gandling", enUS = "Scholomance Neophyte / Lillian Voss / Gandling" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper les néophytes et gérer les squelettes osseux (Cliquettripes) via les tas d'armure.",
                enUS = "Interrupt Neophytes, stack Bone Armor vs Rattlegore, and dispel Gandling rooms.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- Mists of Pandaria — Raids (5)
IM:RegisterInstance({
    id = "retail_mop_mogushan_vaults",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1008,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Caveaux Mogu'shan", enUS = "Mogu'shan Vaults" },
    subtitle = { frFR = "Mists of Pandaria — Raid", enUS = "Mists of Pandaria — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait spirituel / Bouclier (Gara'jal & Rois)", enUS = "Shadow Bolt / Maddening Shout (Gara'jal & Spirit Kings)" },
            caster = { frFR = "Rois esprits / Gara'jal / Elegon", enUS = "Gara'jal Spirit Totem / Zian of the Endless Shadow" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rois esprits : NE PAS taper pendant Bouclier Impénétrable/Cinglant + stopper Cri rendant fou !",
                enUS = "Spirit Kings: kick Zian's Shadows and stop attacks during Maddening/Sleight Shields!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_heart_of_fear",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1009,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Cœur de la peur", enUS = "Heart of Fear" },
    subtitle = { frFR = "Mists of Pandaria — Raid", enUS = "Mists of Pandaria — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Guérison / Résine ambrée (Mel'jarak & Shek'zeer)", enUS = "Mending / Amber Prison (Mel'jarak & Shek'zeer)" },
            caster = { frFR = "Maître du vent Mel'jarak / Zar'thik Battle-Mender", enUS = "Zar'thik Battle-Mender / Grand Empress Shek'zeer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Mel'jarak : couper absolument Soin des Zar'thik et contrôler jusqu'à 4 adds !",
                enUS = "Mel'jarak: mandatory interrupt on Zar'thik Battle-Mender heals while CC'ing adds!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_terrace_of_endless_spring",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 996,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Terrasse Printanière", enUS = "Terrace of Endless Spring" },
    subtitle = { frFR = "Mists of Pandaria — Raid", enUS = "Mists of Pandaria — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Éclair de foudre / Corruption (Protecteurs)", enUS = "Lightning Bolt / Cleansing Waters (Protectors)" },
            caster = { frFR = "Protecteurs de l'Éternel / Tsulong / Sha de la peur", enUS = "Elder Asani / Elder Regail / Sha of Fear" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Protecteurs : dissiper/kicker Eaux purificatrices d'Asani ! Tsulong : soigner le boss de jour.",
                enUS = "Protectors: interrupt Elder Regail/Asani and purge Cleansing Waters off bosses!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_throne_of_thunder",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1098,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Trône du Tonnerre", enUS = "Throne of Thunder" },
    subtitle = { frFR = "Mists of Pandaria — Raid", enUS = "Mists of Pandaria — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Sable déferlant / Soins (Conseil & Horridon)", enUS = "Sand Bolt / Venomous Effusion (Horridon & Council)" },
            caster = { frFR = "Prêtre des sables / Sul le Rampeur / Dark Animus", enUS = "Farraki Sand Conjurer / Gurubashi Venom Priest / Council" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Horridon : couper les Prêtres de venin (Effusion) ! Conseil : couper le Prêtre de givre/sable.",
                enUS = "Horridon: kick Venom Priests (Poison Effusion)! Council: kick Frost King / Kazra'jin.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_mop_siege_of_orgrimmar",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MOP,
    instanceID = 1136,
    instanceType = "raid",
    order = 250,
    name = { frFR = "Siège d'Orgrimmar", enUS = "Siege of Orgrimmar" },
    subtitle = { frFR = "Mists of Pandaria — Raid", enUS = "Mists of Pandaria — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Chaîne de soins / Contrôle mental (Garrosh & Galakras)", enUS = "Chain Heal / Touch of Y'Shaarj (Galakras & Garrosh)" },
            caster = { frFR = "Chaman / Factionnaires / Garrosh Hurlenfer", enUS = "Dragonmaw Tidal Shaman / Garrosh Hellscream" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Galakras : couper absolument Chaîne de soins des chamans ! Garrosh : kick & focus les joueurs charmés !",
                enUS = "Galakras: mandatory kicks on Shaman Chain Heal! Garrosh: interrupt & burst MC'd allies!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
