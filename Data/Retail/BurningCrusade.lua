local _, IM = ...

-- The Burning Crusade — Dungeons (16)
IM:RegisterInstance({
    id = "retail_tbc_hellfire_ramparts",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 543,
    instanceType = "party",
    order = 10,
    name = { frFR = "Remparts des Flammes infernales", enUS = "Hellfire Ramparts" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 30643,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Soins", enUS = "Heal" },
            caster = { frFR = "Orateur infernal / Nazan & Vazruden", enUS = "Bleeding Hollow Darkcaster / Omor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins et malédictions des lanceurs sur les remparts.",
                enUS = "Interrupt heals and Shadow casts on rampart packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_blood_furnace",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 542,
    instanceType = "party",
    order = 20,
    name = { frFR = "La Fournaise du sang", enUS = "The Blood Furnace" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 30851,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Invoquer un traqueur corrompu", enUS = "Summon Felhound Manastalker" },
            caster = { frFR = "Invocateur main-ombre / Technicien", enUS = "Shadowmoon Summoner / Laughing Skull Rogue" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper les Invocateurs d'Ombrelune (invoquent des diablotins/chiens) et tuer les mines sur les packs.",
                enUS = "Interrupt Shadowmoon Summoners and clear Proximity Mines quickly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_shattered_halls",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 540,
    instanceType = "party",
    order = 30,
    name = { frFR = "Les Salles Brisées", enUS = "The Shattered Halls" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 15585,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Prière de soins", enUS = "Prayer of Healing" },
            caster = { frFR = "Acolyte main-brise / Porung", enUS = "Shattered Hand Acolyte / Heathen" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Donjon à gros packs : couper Acolytes (Soins) & Mages avant l'arène du Bourreau.",
                enUS = "Heavy pack pulls: interrupt Acolyte heals and Fear casts immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_slave_pens",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 547,
    instanceType = "party",
    order = 40,
    name = { frFR = "Les Enclos aux esclaves", enUS = "The Slave Pens" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 30923,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Domination", enUS = "Domination" },
            caster = { frFR = "Soigneur glissecaille / Rokmar / Bourbe-fange", enUS = "Coilfang Soothsayer / Mennu" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Mennu : détruire les Totems guérisseurs ! Soothsayers : kick Soins et Contrôle mental !",
                enUS = "Mennu: kill Healing Wards immediately! Trash: kick Soothsayer Mind Control & Heals!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_underbog",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 546,
    instanceType = "party",
    order = 50,
    name = { frFR = "La Basse-tourbière", enUS = "The Underbog" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 37979,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Lumière sacrée", enUS = "Holy Light" },
            caster = { frFR = "Sorcier glissecaille / Seigneurs des marais", enUS = "Underbat / Coilfang Shrine-Watcher" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins des géants fongiques / nagas et apaiser la frénésie de Muselek/Ours.",
                enUS = "Interrupt Underbog Shaman heals and stun frenzying beasts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_steamvault",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 545,
    instanceType = "party",
    order = 60,
    name = { frFR = "Le Caveau de la vapeur", enUS = "The Steamvault" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 31532,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Réparation", enUS = "Repair" },
            caster = { frFR = "Hydromancienne Thespia / Kalithresh / Ingénieur", enUS = "Hydromancer Thespia / Mekgineer Steamrigger" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Steamrigger : couper/tuer les Mécaniciens qui réparent le boss ! Kalithresh : casser les cuves d'eau !",
                enUS = "Steamrigger: kill/CC Repair Mechanics! Kalithresh: destroy Naga Distillers fast!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_mana_tombs",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 557,
    instanceType = "party",
    order = 70,
    name = { frFR = "Tombes-mana", enUS = "Mana-Tombs" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 34945,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Soin", enUS = "Heal" },
            caster = { frFR = "Prêtre éthérien / Prince-nexus Shaffar", enUS = "Ethereal Priest / Nexus-Prince Shaffar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Prêtres éthériens : kick Heal ! Shaffar : tuer rapidement ses Balises éthérées avant qu'elles s'accumulent.",
                enUS = "Ethereal Priests: kick Heals! Shaffar: kill Ethereal Beacons immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_auchenai_crypts",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 558,
    instanceType = "party",
    order = 80,
    name = { frFR = "Cryptes Auchenaï", enUS = "Auchenai Crypts" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 32421,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Cri de l'âme", enUS = "Soul Scream" },
            caster = { frFR = "Moine auchenaï / Shirrak / Maladaar", enUS = "Auchenai Monk / Exarch Maladaar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les soins des prêtres draeneï ; sur Maladaar, tuer rapidement l'Avatar du Martyr.",
                enUS = "Kick Auchenai Priest heals and burn Maladaar's Avatar of the Martyred.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_sethekk_halls",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 556,
    instanceType = "party",
    order = 90,
    name = { frFR = "Les salles des Sethekk", enUS = "Sethekk Halls" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 38197,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Explosion des arcanes", enUS = "Arcane Explosion" },
            caster = { frFR = "Roi-serre Ikiss / Prophète sethekk", enUS = "Talon King Ikiss / Sethekk Prophet" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Ikiss : se cacher derrière un pilier pendant Explosion des arcanes ! Trash : contrôler les Totems de contrôle mental.",
                enUS = "Ikiss: LoS Arcane Explosion behind pillars! Trash: break/kill Time-Lost Mind Control Totems!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_shadow_labyrinth",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 555,
    instanceType = "party",
    order = 100,
    name = { frFR = "Labyrinthe des ombres", enUS = "Shadow Labyrinth" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 33676,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Incitation au chaos", enUS = "Incite Chaos" },
            caster = { frFR = "Coeur-noir l'Inciteur / Cabaliste", enUS = "Blackheart the Inciter / Cabal Spellbinder" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Coeur-noir : Incitation au chaos retourne tout le groupe — claquer CD défensifs avant ! Trash : kick Cabalistes !",
                enUS = "Blackheart: pop defensives before Incite Chaos! Trash: kick Cabal Spellbinders!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_old_hillsbrad",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 560,
    instanceType = "party",
    order = 110,
    name = { frFR = "Contreforts de Hautebrande d'antan", enUS = "Old Hillsbrad Foothills" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 29427,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Lumière sacrée", enUS = "Holy Light" },
            caster = { frFR = "Capitaine Skarloc", enUS = "Captain Skarloc" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Soin de 2,5 s (non sensible au silence : kick ou stun). Attention à Épuration (29380) qui retire les CC sur ses adds, et Bouclier sacré (31904).",
                enUS = "2.5s heal (immune to silence — kick or stun it). Watch Cleanse (29380) clearing CC on his adds, and Holy Shield (31904).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 15586,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Soins", enUS = "Heal" },
            caster = { frFR = "Gardien de Fort-de-Durn", enUS = "Durnholde Warden" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins des Gardiens sur les packs d'escorte de Thrall (appliquent aussi Mot de l'ombre : Douleur, 34941).",
                enUS = "Interrupt Warden heals during Thrall escort packs (they also cast Shadow Word: Pain, 34941).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 13323,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Métamorphose", enUS = "Polymorph" },
            caster = { frFR = "Mage de Fort-de-Durn", enUS = "Durnholde Mage" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Contrôle dur sur un membre du groupe : interrompre absolument ou dissiper la magie aussitôt.",
                enUS = "Hard CC on a party member: interrupt immediately or Magic dispel right away.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 22884,
            fallbackIcon = 136184,
            fallbackName = { frFR = "Cri psychique", enUS = "Psychic Scream" },
            caster = { frFR = "Gardien de Fort-de-Durn", enUS = "Durnholde Warden" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Peur de zone : contrôler/stun les Gardiens en priorité pour éviter les pulls accidentels dans le donjon.",
                enUS = "AoE fear: stun or stop Wardens to prevent feared players from pulling extra packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 12544,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Armure de givre", enUS = "Frost Armor" },
            caster = { frFR = "Mage de Fort-de-Durn", enUS = "Durnholde Mage" },
            isBoss = false,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Amélioration magique des Mages de Fort-de-Durn : Vol de sort (Mage) ou Purge pour retirer l'armure et le ralentissement en mêlée.",
                enUS = "Magic self-buff on Durnholde Mages: Spellsteal or Purge to remove armor and melee slow.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31914,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Souffle de sable", enUS = "Sand Breath" },
            caster = { frFR = "Chasseur d'époque", enUS = "Epoch Hunter" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Cône frontal d'Arcanes (ralentit vitesse d'attaque/déplacement) : dos au groupe ! Son Aura de perturbation magique (33834) dissipe 1 buff toutes les 3 s ; dos au mur pour Repoussement des ailes (31475).",
                enUS = "Frontal Arcane cone (slows attack/move speed): face boss away! Magic Disruption Aura (33834) dispels 1 buff every 3s; back to a wall for Wing Buffet (31475).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_black_morass",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 269,
    instanceType = "party",
    order = 120,
    name = { frFR = "Le Noir Marécage", enUS = "The Black Morass" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 31458,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Hâte", enUS = "Hasten" },
            caster = { frFR = "Temporus", enUS = "Temporus" },
            isBoss = true,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Buff magique emblématique : +200 % vitesse d'attaque et de déplacement ! Vol de sort (Mage) ou Purge immédiatement sinon le tank fond.",
                enUS = "Iconic Mage Spellsteal buff: +200% attack and movement speed! Spellsteal or Purge immediately or the tank melts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 37605,
            fallbackIcon = 132152,
            fallbackName = { frFR = "Frénésie", enUS = "Frenzy" },
            caster = { frFR = "Aeonus", enUS = "Aeonus" },
            isBoss = true,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Enragement (+50 % vitesse d'attaque pendant 8 s) : Apaiser (Druide/Évocateur) ou Tir tranquillisant (Chasseur) immédiatement.",
                enUS = "Enrage (+50% attack speed for 8s): Soothe or Tranquilizing Shot immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31422,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Arrêt du temps", enUS = "Time Stop" },
            caster = { frFR = "Aeonus", enUS = "Aeonus" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Étourdissement instantané de tout le groupe (50 m) pendant qu'Aeonus continue de frapper : pré-claquez CD défensifs, immunités ou bijou PvP.",
                enUS = "Instant 50-yd party stun while Aeonus keeps attacking: pre-pop defensives, immunities, or PvP trinket.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31473,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Souffle de sable", enUS = "Sand Breath" },
            caster = { frFR = "Aeonus", enUS = "Aeonus" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Cône frontal d'Arcanes (-100 % hâte mêlée, -50 % vitesse pendant 10 s) : le tank garde Aeonus dos au groupe.",
                enUS = "Frontal Arcane cone (-100% melee haste, -50% move speed for 10s): tank Aeonus facing away from the group.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 38533,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadow Bolt Volley" },
            caster = { frFR = "Gardien des failles", enUS = "Rift Keeper" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gros dégâts d'Ombre en zone sur le groupe : couper et tuer vite les Gardiens (autres variantes : Explosion pyrotechnique 20228, Peur 38660) pour protéger Medivh.",
                enUS = "Heavy AoE Shadow volley on the party: kick and burn Rift Keepers fast (other variants cast Pyroblast 20228 / Fear 38660) to protect Medivh.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31472,
            fallbackIcon = 135735,
            fallbackName = { frFR = "Décharge arcanique", enUS = "Arcane Discharge" },
            caster = { frFR = "Chronoseigneur Deja", enUS = "Chrono Lord Deja" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "AoE d'Arcanes de 2 s autour de Deja : interrompre ou s'écarter (attention aussi au debuff magique Laps de temps, 31467 : -60 % hâte/vitesse).",
                enUS = "2s AoE Arcane blast around Deja: interrupt or move out (also watch Time Lapse 31467: -60% attack/move speed).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 38592,
            fallbackIcon = 132361,
            fallbackName = { frFR = "Renvoi de sort", enUS = "Spell Reflection" },
            caster = { frFR = "Temporus", enUS = "Temporus" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Bouclier renvoyant 100 % des sorts : arrêter de caster jusqu'à la fin de l'effet (attaques physiques uniquement).",
                enUS = "100% spell reflection shield: stop casting offensive spells until it fades (physical/melee damage only).",
            },
            roles = { IM.ROLE.DAMAGER, IM.ROLE.HEALER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_mechanar",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 554,
    instanceType = "party",
    order = 130,
    name = { frFR = "Le Méchanar", enUS = "The Mechanar" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 35280,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Domination", enUS = "Domination" },
            caster = { frFR = "Pathaleon le Calculateur / Brisepierre", enUS = "Pathaleon the Calculator / Bloodwarder" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Pathaleon : contrôler les joueurs sous Domination ! Trash : couper Soins & Éclair arcanique.",
                enUS = "Pathaleon: CC Dominated allies! Trash: kick Bloodwarder heals & Netherbinders.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_botanica",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 553,
    instanceType = "party",
    order = 140,
    name = { frFR = "La Botanica", enUS = "The Botanica" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 39132,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Flammes infernales", enUS = "Hellfire" },
            caster = { frFR = "Laj / Brise-télé / Soigneur solarien", enUS = "Sunseeker Botanist / Warp Splinter" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Brise-télé : tuer/contrôler les Jeunes pousses AVANT qu'elles ne le soignent !",
                enUS = "Warp Splinter: kill/CC Saplings BEFORE they reach and heal the boss!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_arcatraz",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 552,
    instanceType = "party",
    order = 150,
    name = { frFR = "L'Arcatraz", enUS = "The Arcatraz" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 37162,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Domination", enUS = "Domination" },
            caster = { frFR = "Messager Cieuriss / Millhouse", enUS = "Harbinger Skyriss / Eredar Soul-Eater" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Cieuriss : couper Domination (contrôle mental) & Trait mental ! Couper aussi Soul-Eaters sur le pont.",
                enUS = "Skyriss: kick Domination (MC) & Mind Rend! Also kick Soul-Eater casts in hallways.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_magisters_terrace",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 585,
    instanceType = "party",
    order = 160,
    name = { frFR = "Terrasse des Magistères (TBC)", enUS = "Magisters' Terrace (TBC)" },
    subtitle = { frFR = "Burning Crusade — Donjon", enUS = "Burning Crusade — Dungeon" },
    interrupts = {
        {
            spellID = 36819,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Explosion pyrotechnique", enUS = "Pyroblast" },
            caster = { frFR = "Kael'thas Haut-Soleil / Prêtresse Delrissa", enUS = "Kael'thas Sunstrider / Priestess Delrissa" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Delrissa : focus & kicker Delrissa (Soins) ! Kael'thas : casser son bouclier puis KICKER Pyroblaste !",
                enUS = "Delrissa: focus/kick heals! Kael'thas: break Shock Barrier then KICK Pyroblast!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- The Burning Crusade — Raids (8)
IM:RegisterInstance({
    id = "retail_tbc_karazhan",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 532,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Karazhan (TBC)", enUS = "Karazhan (TBC)" },
    subtitle = { frFR = "Burning Crusade — Raid 10 joueurs", enUS = "Burning Crusade — 10-Player Raid" },
    interrupts = {
        {
            spellID = 29946,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Couronne de flammes", enUS = "Flame Wreath" },
            caster = { frFR = "Ombre d'Aran / Prince Malchezaar / Netherspite", enUS = "Shade of Aran / Moroes / Prince Malchezaar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Aran : NE PAS BOUGER pendant Couronne de flammes ! Kicker Boule de feu & Trait de givre en continu !",
                enUS = "Shade of Aran: DO NOT MOVE during Flame Wreath! Always kick Fireball/Frostbolt!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_gruuls_lair",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 565,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Repaire de Gruul", enUS = "Gruul's Lair" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 33152,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Prière de soins", enUS = "Prayer of Healing" },
            caster = { frFR = "Œil-aveugle le Voyant / Haut roi Maulgar", enUS = "Blindeye the Seer / High King Maulgar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Maulgar : focus & kicker Œil-aveugle (Prière de soins) en premier ! Gruul : s'espacer pour Fracasser.",
                enUS = "Maulgar: focus and kick Blindeye's Prayer of Healing first! Gruul: spread for Shatter.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_magtheridons_lair",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 544,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Le repaire de Magtheridon", enUS = "Magtheridon's Lair" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 30528,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Guérison sombre", enUS = "Dark Mending" },
            caster = { frFR = "Canaliste flamme-infernale / Magtheridon", enUS = "Hellfire Channeler / Magtheridon" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "P1 : couper Guérison sombre des Canalistes ! P2 : cliquer les 5 Cubes ensemble pour interrompre Nova explosive !",
                enUS = "P1: interrupt Channelers' Dark Mending! P2: click all 5 Cubes together to stop Blast Nova!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_serpentshrine",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 548,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Caverne du sanctuaire du Serpent", enUS = "Serpentshrine Cavern" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 38330,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Vague de soins", enUS = "Healing Wave" },
            caster = { frFR = "Seigneur des fonds Karathress / Dame Vashj", enUS = "Fathom-Lord Karathress / Lady Vashj" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Karathress : kick Vague de soins du Garde-marées ! Vashj P2 : root/stun les Striders & lancer les Noyaux !",
                enUS = "Karathress: kick Tidalvess Healing Wave! Vashj P2: kite/stun Striders & throw Tainted Cores!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_tempest_keep",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 550,
    instanceType = "raid",
    order = 250,
    name = { frFR = "L'Œil (Donjon de la Tempête)", enUS = "Tempest Keep (The Eye)" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 36819,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Explosion pyrotechnique", enUS = "Pyroblast" },
            caster = { frFR = "Kael'thas Haut-Soleil / Capernian", enUS = "Kael'thas Sunstrider / Grand Astromancer Capernian" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kael'thas P4 : équiper les armes légendaires + casser Barrière de choc puis KICKER Pyroblaste !",
                enUS = "Kael'thas P4: equip looted Legendaries, break Shock Barrier then KICK Pyroblast!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_hyjal_summit",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 534,
    instanceType = "raid",
    order = 260,
    name = { frFR = "Sommet d'Hyjal", enUS = "Hyjal Summit" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 31626,
            fallbackIcon = 136187,
            fallbackName = { frFR = "Frénésie impie", enUS = "Unholy Frenzy" },
            caster = { frFR = "Nécromancien sombre", enUS = "Shadowy Necromancer" },
            isBoss = false,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Buff magique (+100 % vitesse d'attaque, draine des PV) posé sur les morts-vivants : Purger / Dissiper aussitôt (surtout sur les Abominations) !",
                enUS = "Magic buff (+100% attack speed, drains HP) cast on undead adds: Purge / Dispel immediately (especially off Abominations)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31662,
            fallbackIcon = 136120,
            fallbackName = { frFR = "Carapace anti-magie", enUS = "Anti-Magic Shell" },
            caster = { frFR = "Banshee", enUS = "Banshee" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Cast de 1,5 s posant un bouclier absorbant 200 000 dégâts magiques pendant 30 s — NON purgeable une fois actif ! Kicker l'incantation ou finir aux dégâts physiques.",
                enUS = "1.5s cast creating a 200,000 magic-absorb shield for 30s — NOT purgeable or spellstealable once active! Kick the cast or swap to physical DPS.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 38183,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Gémissement de banshee", enUS = "Banshee Wail" },
            caster = { frFR = "Banshee", enUS = "Banshee" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Salve d'Ombre (1,5 s) à interrompre en rotation ; dissiper aussi Malédiction de la banshee (31651) qui réduit fortement les chances de toucher.",
                enUS = "1.5s Shadow nuke to rotate kicks on; also decurse Banshee Curse (31651) which heavily reduces hit chance.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31298,
            fallbackIcon = 136090,
            fallbackName = { frFR = "Sommeil", enUS = "Sleep" },
            caster = { frFR = "Anetheron", enUS = "Anetheron" },
            isBoss = true,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Effet magique endormant des joueurs aléatoires : dissiper la magie rapidement (priorité tanks/soigneurs).",
                enUS = "Magic Sleep on random raiders: dispel Magic promptly (prioritize tanks/healers).",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31344,
            fallbackIcon = 136149,
            fallbackName = { frFR = "Hurlement d'Azgalor", enUS = "Howl of Azgalor" },
            caster = { frFR = "Azgalor", enUS = "Azgalor" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Silence de raid : pré-lancer les soins/CD défensifs avant le cri ; attention à Malédiction funeste (31347) et Marque de Kaz'rogal (31447).",
                enUS = "Raid-wide silence: pre-roll HoTs/defensives before the howl; also track Doom (31347) and Mark of Kaz'rogal (31447).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31970,
            fallbackIcon = 136183,
            fallbackName = { frFR = "Peur", enUS = "Fear" },
            caster = { frFR = "Archimonde", enUS = "Archimonde" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Peur de zone (cast 1,5 s, 8 s) : Totem de séisme et Gardien de peur obligatoires pour éviter de courir dans le Feu funeste.",
                enUS = "1.5s cast AoE fear (8s): Tremor Totem and Fear Ward are essential so raiders don't run into Doomfire.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 31972,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Poigne de la Légion", enUS = "Grip of the Legion" },
            caster = { frFR = "Archimonde", enUS = "Archimonde" },
            isBoss = true,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Malédiction infligeant des dégâts d'Ombre continus (5 min) : dissiper immédiatement (Mage/Druide). Utiliser Larmes de la déesse pendant Éclatement d'air (32014) !",
                enUS = "High-damage 5-min Curse: decurse immediately (Mage/Druid). Click Tears of the Goddess during Air Burst (32014)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_black_temple",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 564,
    instanceType = "raid",
    order = 270,
    name = { frFR = "Temple noir", enUS = "Black Temple" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 41455,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Cercle de soins", enUS = "Circle of Healing" },
            caster = { frFR = "Reliquaire des âmes / Conseil illidari / Illidan", enUS = "Reliquary of Souls / Illidari Council / Illidan" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Reliquaire P2 : rotation de kicks stricte sur Choc spirituel ! Conseil : kick Cercle de soins de Dame Malande !",
                enUS = "Reliquary P2: strict kick rotation on Spirit Shock! Council: kick Lady Malande's Circle of Healing!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tbc_sunwell_plateau",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.TBC,
    instanceID = 580,
    instanceType = "raid",
    order = 280,
    name = { frFR = "Plateau du Puits de soleil", enUS = "Sunwell Plateau" },
    subtitle = { frFR = "Burning Crusade — Raid 25 joueurs", enUS = "Burning Crusade — 25-Player Raid" },
    interrupts = {
        {
            spellID = 46605,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Ténèbres de mille âmes", enUS = "Darkness of a Thousand Souls" },
            caster = { frFR = "M'uru / Jumeaux érédars / Kil'jaeden", enUS = "Eredar Twins / M'uru / Kil'jaeden" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kil'jaeden : tuer vite les Orbes boucliers et entrer dans le Dôme du dragon bleu pour Ténèbres des mille âmes !",
                enUS = "Kil'jaeden: burn Shield Orbs and stack in Blue Dragonflight Shield during Darkness of a Thousand Souls!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
