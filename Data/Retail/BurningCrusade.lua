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
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Soins des ténèbres / Trait d'ombre", enUS = "Heal / Shadow Bolt" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve d'ombre / Domination / Bombe", enUS = "Shadow Bolt / Mind Control / Dynamite" },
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
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Pluie de feu / Trait de l'ombre / Peur", enUS = "Rain of Fire / Fear / Dark Mending" },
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
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Vague de soins / Trait d'eau / Foudre", enUS = "Healing Wave / Frostbolt / Psychic Horror" },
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
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Régénération sauvage / Nuage de spores", enUS = "Wild Growth / Heal / Spore Cloud" },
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
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Réparation de machine / Contrôle mental", enUS = "Repair / Hydromancy / Domination" },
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
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Trait arcanique / Siphon / Détonation", enUS = "Arcane Bolt / Shadow Word: Pain / Mind Flay" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Guérison sombre / Cri de l'âme / Possession", enUS = "Heal / Possession / Soul Scream" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Explosion arcanique / Soins / Maléfice", enUS = "Arcane Explosion / Summon / Polymorph" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Contrôle mental / Peur de masse (Inciter)", enUS = "Incite Chaos / Fear / Shadow Volley" },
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
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Lumière sacrée / Contrôle temporel", enUS = "Holy Light / Mortal Strike" },
            caster = { frFR = "Prêtre écarlate / Chasseur d'époque", enUS = "Durnholde Sentry / Epoch Hunter" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Escorte de Thrall : couper les prêtres/mages de Durnholde et nettoyer vite les patrouilles.",
                enUS = "Thrall escort: interrupt Durnholde Priests/Mages and Epoch Hunter casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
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
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Décharge temporelle / Déflagration d'ombre", enUS = "Time Lapse / Time Stop" },
            caster = { frFR = "Seigneur des failles / Aeonus", enUS = "Rift Keeper / Aeonus" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Tuer rapidement les Gardiens de faille et interrompre leurs sorts pour protéger le bouclier de Medivh.",
                enUS = "Burn and interrupt Rift Keepers quickly so Medivh's shield holds.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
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
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Pluie de feu / Charge arcanique", enUS = "Solar Charge / Dragon's Breath / Heal" },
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
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Soins solaires / Éclair du Néant", enUS = "Hellfire / Drain Life / Mend" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Domination / Météore / Déflagration", enUS = "Domination / Mind Rend / Meteor" },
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
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Pyroblaste / Trait d'ombre / Soins", enUS = "Pyroblast / Polymorph / Heal" },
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
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Couronne de flammes / Métamorphose / Garrot", enUS = "Flame Wreath / Dragon's Breath / Arcane Missiles" },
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
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Prière de soins / Fracasser (Maulgar & Gruul)", enUS = "Prayer of Healing / Greater Heal (Maulgar)" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Guérison sombre / Nova explosive (Cubes)", enUS = "Dark Mending / Blast Nova" },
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
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Vague de soins / Éclair / Enchevêtrement (Vashj)", enUS = "Healing Wave / Entangle (Karathress & Vashj)" },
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
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Pyroblaste / Contrôle mental (Kael'thas)", enUS = "Pyroblast / Mind Control (Kael'thas)" },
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Poigne de la Légion / Peur / Silence", enUS = "Grip of the Legion / Fear / Doomfire (Archimonde)" },
            caster = { frFR = "Archimonde / Azgalor / Nécromanciens", enUS = "Archimonde / Kaz'rogal / Necromancers" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Archimonde : Gardien de peur / Totem séisme + dissiper Poigne (Malédiction) et utiliser Larmes d'Élune si envol !",
                enUS = "Archimonde: Tremor/Fear Ward for Fear, Curse dispel Grip, and click Tears of the Goddess if knocked up!",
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
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Cercle de soins / Éclair spirituel (Reliquaire & Conseil)", enUS = "Circle of Healing / Spirit Shock (Reliquary & Council)" },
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
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Obscurité / Métamorphose / Reflets (Kil'jaeden)", enUS = "Darkness / Mind Flay / Shield Orb (M'uru & KJ)" },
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
