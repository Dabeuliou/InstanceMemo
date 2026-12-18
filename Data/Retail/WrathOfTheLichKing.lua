local _, IM = ...

-- Wrath of the Lich King — Dungeons (16)
IM:RegisterInstance({
    id = "retail_wotlk_utgarde_keep",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 574,
    instanceType = "party",
    order = 10,
    name = { frFR = "Donjon d'Utgarde", enUS = "Utgarde Keep" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 48400,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Tombeau de givre", enUS = "Frost Tomb" },
            caster = { frFR = "Keleseth / Runecaster écorche-dragon", enUS = "Prince Keleseth / Dragonflayer Runecaster" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Keleseth : détruire vite les Tombeaux de givre sur les alliés ! Trash : couper les Runecasters.",
                enUS = "Keleseth: break Frost Tombs immediately! Trash: interrupt Runecaster spells.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_utgarde_pinnacle",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 575,
    instanceType = "party",
    order = 20,
    name = { frFR = "Cime d'Utgarde", enUS = "Utgarde Pinnacle" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 48276,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Rituel de l'épée", enUS = "Ritual of the Sword" },
            caster = { frFR = "Svala Tristetombe / Skadi", enUS = "Svala Sorrowgrave / Ymirjar Necromancer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Svala : tuer les Canaliseurs du rituel pendant l'immobilité ! Trash : couper Soins & Éclair.",
                enUS = "Svala: kill Ritual Channelers fast during sacrifice! Trash: kick Ymirjar heals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_nexus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 576,
    instanceType = "party",
    order = 30,
    name = { frFR = "Le Nexus", enUS = "The Nexus" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 47736,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Arrêt du temps", enUS = "Time Stop" },
            caster = { frFR = "Magus Telestra / Enchanteur azur", enUS = "Grand Magus Telestra / Azure Warder" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Telestra : en phase de 3 clones, couper Feu/Givre et dissiper Bombe vivante !",
                enUS = "Telestra: kick clone Fire/Frost casts and Magic dispel Bombs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_oculus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 578,
    instanceType = "party",
    order = 40,
    name = { frFR = "L'Oculus", enUS = "The Oculus" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 51110,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Explosion des arcanes renforcée", enUS = "Empowered Arcane Explosion" },
            caster = { frFR = "Varos / Gardien des arcanes / Eregos", enUS = "Mage-Lord Urom / Ley-Guardian Eregos" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Urom : LoS Bombe temporelle & Explosion des arcanes derrière les piliers ! Eregos : utiliser le Stop temps du drake.",
                enUS = "Urom: LoS Empowered Arcane Explosion behind pillars! Eregos: use drake Stop Time.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_azjol_nerub",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 601,
    instanceType = "party",
    order = 50,
    name = { frFR = "Azjol-Nerub", enUS = "Azjol-Nerub" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 52086,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Enveloppe de toile", enUS = "Web Wrap" },
            caster = { frFR = "Hadronox / Anub'arak / Guetteur", enUS = "Krik'thir / Anub'arak / Anub'ar Webspinner" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Casser immédiatement les Enveloppes de toile sur les alliés et sortir du cône de Martèlement d'Anub'arak.",
                enUS = "Break Web Wraps on party members immediately and sidestep Anub'arak's Pound.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_ahnkahet",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 619,
    instanceType = "party",
    order = 60,
    name = { frFR = "Ahn'kahet : l'Ancien royaume", enUS = "Ahn'kahet: The Old Kingdom" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 56698,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait de l'ombre", enUS = "Shadow Blast" },
            caster = { frFR = "Tisseur de sort ahn'kahar / Volazj", enUS = "Ahn'kahar Spell Flinger / Herald Volazj" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Tisseurs ahn'kahar : leur Trait de l'ombre enlève ~75% PV — kick ou LoS obligatoire ! Volazj : tuer vos illusions.",
                enUS = "Spell Flingers: Shadow Blast chunks 75%+ HP — mandatory interrupt!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_draktharon_keep",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 600,
    instanceType = "party",
    order = 70,
    name = { frFR = "Donjon de Drak'Tharon", enUS = "Drak'Tharon Keep" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 49037,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Éclair de givre", enUS = "Frostbolt" },
            caster = { frFR = "Tharon'ja / Novos l'Invocateur", enUS = "Novos the Summoner / Drakkari Shaman" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Novos : couper Salve de givre/ombre pendant qu'on tue les manieurs de cristal.",
                enUS = "Novos: kick Frostbolt/Arcane casts while burning Crystal Handlers.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_gundrak",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 604,
    instanceType = "party",
    order = 80,
    name = { frFR = "Gundrak", enUS = "Gundrak" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 55098,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Transformation", enUS = "Transformation" },
            caster = { frFR = "Slad'ran / Gal'darah / Féticheur drakkari", enUS = "Slad'ran / Moorabi / Drakkari Medicine Man" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Moorabi : interrompre Transformation en mammouth à chaque cast ! Trash : kick les soins.",
                enUS = "Moorabi: interrupt Transformation at all costs! Trash: kick Medicine Man heals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_violet_hold",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 608,
    instanceType = "party",
    order = 90,
    name = { frFR = "Le Fort Pourpre", enUS = "The Violet Hold" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 58694,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Vide arcanique", enUS = "Arcane Vacuum" },
            caster = { frFR = "Gardien de portail / Cyanigosa", enUS = "Portal Keeper / Cyanigosa" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Tuer et interrompre les Gardiens de portail et dissiper Silence de Cyanigosa.",
                enUS = "Burn/kick Portal Keepers rapidly and Magic dispel Cyanigosa's Arcane Vacuum.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_halls_of_stone",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 599,
    instanceType = "party",
    order = 100,
    name = { frFR = "Les Salles de Pierre", enUS = "Halls of Stone" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 50761,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Pilier de malheur", enUS = "Pillar of Woe" },
            caster = { frFR = "Sjonnir / Krystallus / Tribunal", enUS = "Maiden of Grief / Tribunal of Ages / Sjonnir" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Sjonnir : focus/contrôler les Limons avant fusion. Demoiselle de peine : entrer dans l'AoE pour casser le stun.",
                enUS = "Maiden of Grief: step in Pillar of Woe to break Grief stun. Sjonnir: burn Oozes fast.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_halls_of_lightning",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 602,
    instanceType = "party",
    order = 110,
    name = { frFR = "Les Salles de Foudre", enUS = "Halls of Lightning" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 52960,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Nova de foudre", enUS = "Lightning Nova" },
            caster = { frFR = "Loken / Volkhan / Ionar", enUS = "Loken / Ionar / Stormforged Mender" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Loken : fuir Nova de foudre (ou rester groupé selon l'équipement) ! Trash : couper Soigneur forge-orage.",
                enUS = "Loken: run out of Lightning Nova! Trash: kick Stormforged Mender heals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_culling_of_stratholme",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 595,
    instanceType = "party",
    order = 120,
    name = { frFR = "L'Épuration de Stratholme", enUS = "The Culling of Stratholme" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 52723,
            fallbackIcon = 136232,
            fallbackName = { frFR = "Toucher vampirique", enUS = "Vampiric Touch" },
            caster = { frFR = "Mal'Ganis", enUS = "Mal'Ganis" },
            isBoss = true,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Buff magique : soigne Mal'Ganis pour 50 % des dégâts en mêlée. À voler (Mage) ou purger immédiatement !",
                enUS = "Magic buff: heals Mal'Ganis for 50% of melee damage dealt. Spellsteal or Purge immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 52721,
            fallbackIcon = 136091,
            fallbackName = { frFR = "Sommeil", enUS = "Sleep" },
            caster = { frFR = "Mal'Ganis", enUS = "Mal'Ganis" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Incantation de 1 s : endort un allié pendant 10 s. Interrompre en priorité ou dissiper la magie.",
                enUS = "1s cast: puts a party member to sleep for up to 10s. Priority interrupt or Magic dispel.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 52722,
            fallbackIcon = 136225,
            fallbackName = { frFR = "Attaque mentale", enUS = "Mind Blast" },
            caster = { frFR = "Mal'Ganis", enUS = "Mal'Ganis" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Incantation d'Ombre de 1,5 s. Tourner aussi Mal'Ganis dos au groupe pour Essaim charognard.",
                enUS = "1.5s Shadow cast. Also face Mal'Ganis away from the party for Carrion Swarm.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 52708,
            fallbackIcon = 136170,
            fallbackName = { frFR = "Voler la chair", enUS = "Steal Flesh" },
            caster = { frFR = "Salramm le Façonneur de chair", enUS = "Salramm the Fleshcrafter" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Canalisation de 2 s : -75 % dégâts infligés sur la cible et +75 % sur Salramm. Couper vite ! Attention aussi à Trait de l'ombre et Malédiction de chair distordue.",
                enUS = "2s channel: -75% damage dealt on the target and +75% on Salramm. Interrupt fast! Also watch Shadow Bolt and Curse of Twisted Flesh.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 52772,
            fallbackIcon = 136139,
            fallbackName = { frFR = "Malédiction d'effort", enUS = "Curse of Exertion" },
            caster = { frFR = "Chronoseigneur Époque", enUS = "Chrono-Lord Epoch" },
            isBoss = true,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Malédiction : double le coût des sorts et techniques pendant 10 s. À dissiper vite (Mage/Druide). Attention à Arrêt du temps en Héroïque.",
                enUS = "Curse: doubles spell and ability resource costs for 10s. Decurse promptly! Watch for Time Stop on Heroic.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 58770,
            fallbackIcon = 136209,
            fallbackName = { frFR = "Drain de mana", enUS = "Drain Mana" },
            caster = { frFR = "Nécromancien sombre", enUS = "Dark Necromancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Canalisation d'Ombre : draine jusqu'à 5 000 pts de mana en 5 s. Interrompre pour protéger le soigneur ; couper aussi Trait de l'ombre.",
                enUS = "Shadow channel: drains up to 5,000 mana over 5s. Interrupt to protect the healer; also kick Shadow Bolt.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 52635,
            fallbackIcon = 136227,
            fallbackName = { frFR = "Accélérer", enUS = "Accelerate" },
            caster = { frFR = "Chasseur infini", enUS = "Infinite Hunter" },
            isBoss = false,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Buff magique cumulable (20 charges) : +10 % vitesse d'attaque et d'incantation par charge. Voler (Mage) ou purger !",
                enUS = "Stackable Magic buff (up to 20 stacks): +10% attack and casting speed per stack. Spellsteal or Purge!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_trial_of_champion",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 650,
    instanceType = "party",
    order = 130,
    name = { frFR = "L'Épreuve du champion", enUS = "Trial of the Champion" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 66537,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Rénovation", enUS = "Renew" },
            caster = { frFR = "Confesseur d'argent Paletress / Eadric / Chevalier noir", enUS = "Confessor Paletress / Black Knight" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Paletress : couper ses Soins et tuer vite son Souvenir ! Eadric : se retourner pour Radiance !",
                enUS = "Paletress: kick Renew/Holy Fire & burn Memory! Eadric: turn away from Radiance!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_forge_of_souls",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 632,
    instanceType = "party",
    order = 140,
    name = { frFR = "La Forge des Âmes", enUS = "The Forge of Souls" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 70322,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait fantôme", enUS = "Phantom Blast" },
            caster = { frFR = "Bronjahm / Dévoreur d'âmes / Adepte", enUS = "Bronjahm / Devourer of Souls / Soulguard Adept" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Bronjahm : interrompre Trait fantôme ! Dévoreur d'âmes : STOPPER LE DPS sur Âme miroir !",
                enUS = "Bronjahm: kick Phantom Blast! Devourer: STOP DPS during Mirrored Soul!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_pit_of_saron",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 658,
    instanceType = "party",
    order = 150,
    name = { frFR = "Fosse de Saron", enUS = "Pit of Saron" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 69172,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Marque du suzerain", enUS = "Overlord's Brand" },
            caster = { frFR = "Maître-forge Garfrost / Krick & Ick / Tyrannus", enUS = "Scourgelord Tyrannus / Ymirjar Deathbringer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Garfrost : se cacher derrière les rochers Saronite ! Krick : couper Salve de poison/ombre. Tyrannus : kiter pendant Marque !",
                enUS = "Garfrost: LoS behind Saronite boulders! Krick: kick bolts! Tyrannus: stop DPS on Brand!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_halls_of_reflection",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 668,
    instanceType = "party",
    order = 160,
    name = { frFR = "Salles des Reflets", enUS = "Halls of Reflection" },
    subtitle = { frFR = "WotLK — Donjon", enUS = "WotLK — Dungeon" },
    interrupts = {
        {
            spellID = 72169,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Choc de flammes", enUS = "Flamestrike" },
            caster = { frFR = "Falric / Marwyn / Prêtre fantomatique", enUS = "Ghostly Priest / Tortured Rifleman / Phantom Mage" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Vagues : focus et couper immédiatement Prêtre fantomatique & Mage (Métamorphose/Choc de flammes) !",
                enUS = "Waves: focus/interrupt Ghostly Priests (Shadow Word/Heal) and Phantom Mages first!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- Wrath of the Lich King — Raids (9)
IM:RegisterInstance({
    id = "retail_wotlk_naxxramas",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 533,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Naxxramas", enUS = "Naxxramas" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 28478,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Trait de givre (Kel'Thuzad)", enUS = "Frostbolt (Kel'Thuzad)" },
            caster = { frFR = "Kel'Thuzad / Razuvious / Gothik", enUS = "Kel'Thuzad / Instructor Razuvious" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kel'Thuzad : rotation de kicks stricte sur Trait de givre mono-cible !",
                enUS = "Kel'Thuzad: strict kick rotation on single-target Frostbolt!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_obsidian_sanctum",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 615,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Le Sanctum obsidien", enUS = "The Obsidian Sanctum" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 57491,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Tsunami de flammes", enUS = "Flame Tsunami" },
            caster = { frFR = "Sartharion / Drakes du Crépuscule", enUS = "Sartharion / Twilight Drakes" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Esquiver les vagues de lave (trous sur les côtés) et entrer/sortir des portails si 3 drakes.",
                enUS = "Dodge Lava Waves via gaps and clear Twilight portals if leaving drakes up.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_eye_of_eternity",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 616,
    instanceType = "raid",
    order = 230,
    name = { frFR = "L'Œil de l'éternité", enUS = "The Eye of Eternity" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 57407,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Surcharge de puissance", enUS = "Surge of Power" },
            caster = { frFR = "Malygos", enUS = "Malygos" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "P1 : empiler les Étincelles. P3 (drakes) : maintenir 1-1-2-3 + bouclier si Surge of Power !",
                enUS = "P1: stack Power Sparks. P3 (drakes): rotate Flame Shield on Surge of Power!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_vault_of_archavon",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 624,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Caveau d'Archavon", enUS = "Vault of Archavon" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 72092,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Orbe gelé", enUS = "Frozen Orb" },
            caster = { frFR = "Koralon / Toravon / Emalon", enUS = "Emalon / Koralon / Toravon" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Emalon : focus le séide surchargé avant son explosion ! Toravon : tuer les Orbes gelés.",
                enUS = "Emalon: burn Overcharged Tempest Minion! Toravon: kill Frozen Orbs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_ulduar",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 603,
    instanceType = "raid",
    order = 250,
    name = { frFR = "Ulduar", enUS = "Ulduar" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 62661,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Flammes incendiaires", enUS = "Searing Flames" },
            caster = { frFR = "Général Vezax / Freya / Yogg-Saron / Tranchécaille", enUS = "General Vezax / Dark Rune Sentinels / Yogg-Saron" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Vezax : rotation de kicks à 100 % sur Flammes incendiaires (sinon wipe instant) ! Mimiron : kick Bombs/Trash.",
                enUS = "Vezax: 100% interrupt rotation on Searing Flames! Freya: stun/root Detonating Lashers!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_trial_of_crusader",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 649,
    instanceType = "raid",
    order = 260,
    name = { frFR = "L'Épreuve du croisé", enUS = "Trial of the Crusader" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 65875,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Pacte des jumelles", enUS = "Twin's Pact" },
            caster = { frFR = "Champions de faction / Jumelles val'kyrs / Anub'arak", enUS = "Faction Champions / Twin Val'kyr / Jaraxxus" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Champions : CC & focus les soigneurs ! Jumelles : casser le bouclier et kicker Pacte des jumelles !",
                enUS = "Champions: CC & kick enemy healers! Twins: break shield then kick Twin's Pact!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_onyxia",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 249,
    instanceType = "raid",
    order = 270,
    name = { frFR = "Repaire d'Onyxia", enUS = "Onyxia's Lair" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 18431,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Rugissement terrifiant", enUS = "Bellowing Roar" },
            caster = { frFR = "Onyxia", enUS = "Onyxia" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "P2 : contrôler les dragonnets et esquiver Souffle profond. P3 : antifear pour Rugissement !",
                enUS = "P2: AoE Whelps and dodge Deep Breath. P3: anti-fear for Bellowing Roar!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_icecrown_citadel",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 631,
    instanceType = "raid",
    order = 280,
    name = { frFR = "Citadelle de la Couronne de glace", enUS = "Icecrown Citadel" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 70903,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Martyre sombre", enUS = "Dark Martyrdom" },
            caster = { frFR = "Dame Murmemort / Valithria / Roi-liche", enUS = "Lady Deathwhisper / Blood Prince Council / Lich King" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Murmemort : CC les joueurs charmés & kick Martyre sombre ! Valithria : kick les Suppresseurs & Archimages.",
                enUS = "Deathwhisper: CC charmed allies & kick Dark Martyrdom! Valithria: kick Archmages.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wotlk_ruby_sanctum",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOTLK,
    instanceID = 724,
    instanceType = "raid",
    order = 290,
    name = { frFR = "Le Sanctum rubis", enUS = "The Ruby Sanctum" },
    subtitle = { frFR = "WotLK — Raid", enUS = "WotLK — Raid" },
    interrupts = {
        {
            spellID = 74562,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Combustion ardente", enUS = "Fiery Combustion" },
            caster = { frFR = "Halion", enUS = "Halion" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Courir aux bords de la salle avant de se faire dissiper Combustion/Consommation ! P3 : équilibrer les 2 plans.",
                enUS = "Run to room edges BEFORE Magic/Curse dispels! P3: balance Physical/Twilight DPS.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
