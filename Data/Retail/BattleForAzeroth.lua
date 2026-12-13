local _, IM = ...

-- Battle for Azeroth — Dungeons (9; Kings' Rest 1762 & Temple of Sethraliss 1877 live in Midnight.lua)
IM:RegisterInstance({
    id = "retail_bfa_ataldazar",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1763,
    instanceType = "party",
    order = 10,
    name = { frFR = "Atal'Dazar", enUS = "Atal'Dazar" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Transfusion / Sombre reconstitution", enUS = "Transfusion / Mending Word" },
            caster = { frFR = "Prêtresse Alun'za / Augure zanchuli", enUS = "Priestess Alun'za / Zanchuli Witch-Doctor" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Alun'za : marcher dans le Sang contaminé AVANT Transfusion ! Augures : kicker Frénésie / Maléfice.",
                enUS = "Alun'za: soak Tainted Blood before Transfusion! Witch-Doctors: kick Hex & Mending.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Rugissement terrifiant / Fureur sauvage", enUS = "Terrifying Visage / Fanatic's Rage" },
            caster = { frFR = "Rezan / Confesseur dazar'ai", enUS = "Dazar'ai Confessor / Shadowblade Stalker" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Stun/repousser Fanatisme et Soins sur les packs centraux avant Rezan et Vol'kaal.",
                enUS = "Stun Fanatic's Rage and kick Confessor heals on central trash packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_freehold",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1754,
    instanceType = "party",
    order = 20,
    name = { frFR = "Port-Liberté", enUS = "Freehold" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Baume apaisant / Tonique revigorant", enUS = "Healing Balm / Sea Spout" },
            caster = { frFR = "Chante-tempête / Écumeuse des mers", enUS = "Irontide Stormcaller / Oarsman" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Chants de guérison et Explosion de vagues sur les packs de pirates.",
                enUS = "Mandatory interrupts on Healing Balm and Sea Spout on pirate packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Barrage de douleur / Éventration", enUS = "Painful Motivation / Shattering Bellow" },
            caster = { frFR = "Enforceur des Lamineurs / Ravageur", enUS = "Irontide Ravager / Enforcer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Étourdir Motivation douloureuse (hâte massive aux alliés) et rugissements de zone.",
                enUS = "Stun Painful Motivation before mobs buff their pack.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_motherlode",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1594,
    instanceType = "party",
    order = 30,
    name = { frFR = "Le FILON !", enUS = "The MOTHERLODE!!" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Éruption d'azérite / Surcharge", enUS = "Iced Spritzer / Tectonic Barrier" },
            caster = { frFR = "Alchimiste / Cerveau de la KapitalRisk", enUS = "Venture Co. Alchemist / Mastermind" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Transmutation d'azérite, Barrière tectonique et Glace pétillante !",
                enUS = "Interrupt Transmute: Enemy to Goo, Tectonic Barrier, and Iced Spritzer!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Champ de répulsion / Foreuse", enUS = "Rock Lance / Final Blast" },
            caster = { frFR = "Terrassier / Rixxa Fluxfume", enUS = "Earthshaper / Azerokk" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler les élémentaires enragés d'Azerokk et stopper Foreuse en zone.",
                enUS = "CC/burn Raging Earthragers on Azerokk and kick Rock Lance.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_underrot",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1841,
    instanceType = "party",
    order = 40,
    name = { frFR = "Les Tréfonds Putrides", enUS = "The Underrot" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Reconstitution impie / Cri déchirant", enUS = "Dark Reconstitution / Wicked Frenzy" },
            caster = { frFR = "Matrone de sang / Prêtresse Zancha", enUS = "Chosen Blood Matron / Befouled Spirit" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dark Reconstitution soigne à 100 % — kick obligatoire ! Couper aussi Cri déchirant (stun).",
                enUS = "Dark Reconstitution full-heals mobs — mandatory kick! Also stop Wicked Frenzy.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Détresse fongique / Horreur sanglante", enUS = "Withering Curse / Sonic Screech" },
            caster = { frFR = "Faucheuse / Tique grotesque", enUS = "Grotesque Horror / Faceless Corruptor" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Stun Horreur avant les cri sonores et couper Malédiction de flétrissement.",
                enUS = "Stop Sonic Screech on Horrors and kick Withering Curse.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_waycrest_manor",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1862,
    instanceType = "party",
    order = 50,
    name = { frFR = "Manoir Malvoie", enUS = "Waycrest Manor" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve d'âme / Étincelle d'effroi", enUS = "Ruinous Volley / Soul Volley" },
            caster = { frFR = "Sorcier Malvoie / Triade Malecarde", enUS = "Heartsbane Soulcharmer / Heartsbane Runeweaver" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Runomancien & Marque de rune + Salve ruineuse (dégâts massifs de groupe) !",
                enUS = "Mandatory kicks on Ruinous Volley, Soul Volley, and Etch/Runic Mark!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Bénédiction infecte / Maléfice", enUS = "Infected Thorn / Infest" },
            caster = { frFR = "Mande-peste / Matriarche", enUS = "Blight Toad / Covenant Thornshaper" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Interrompre Épine infectée et purger les boucliers sur les sorcières.",
                enUS = "Kick Infected Thorn and purge witch buffs rapidly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_shrine_of_the_storm",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1864,
    instanceType = "party",
    order = 60,
    name = { frFR = "Sanctuaire des Tempêtes", enUS = "Shrine of the Storm" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Soins des eaux / Déferlante spirituelle", enUS = "Mending Rapids / Carving Flesh" },
            caster = { frFR = "Spiritualiste des marées / Seigneur Chantorage", enUS = "Tidesage Spiritualist / Lord Stormsong" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Donjon à 100 % de kicks : couper Soins des rapides, Trait mental et Entaille de chair !",
                enUS = "Interrupt-heavy dungeon: mandatory kicks on Mending Rapids and Mind Rend!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Explosion de vide / Toucher des mers", enUS = "Touch of the Drowned / Void Bolt" },
            caster = { frFR = "Tisseur abyssal / Vol'zith", enUS = "Deepsea Ritualist / Abyssal Cultist" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Vol'zith : rotation de kicks stricte en phase d'adds immergés (tank/soigneur séparés).",
                enUS = "Vol'zith: strict interrupt rotation on submerged Void adds.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_siege_of_boralus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1822,
    instanceType = "party",
    order = 70,
    name = { frFR = "Siège de Boralus", enUS = "Siege of Boralus" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Trait d'eau / Hurlement terrifiant", enUS = "Brackish Bolt / Stinky Vomit" },
            caster = { frFR = "Mage des marées corsaire / Ravaleur", enUS = "Bilge Rat Tempest / Kul Tiran Waveshaper" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Lance d'eau et Enlèvement (Choking Waters) sur les quais !",
                enUS = "Mandatory kicks on Choking Waters and Brackish Bolt on the docks!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Hurlement du fer / Bouclier", enUS = "Bolstering Shout / Terrifying Roar" },
            caster = { frFR = "Commandant korsaire / Capitaine", enUS = "Irontide Commander / Ashvane Spotter" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Stun/repousser Cri galvanisant avant que tout le pack prenne +dégâts.",
                enUS = "Use stops on Bolstering Shout before the pack gains stacks.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_tol_dagor",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1771,
    instanceType = "party",
    order = 80,
    name = { frFR = "Tol Dagor", enUS = "Tol Dagor" },
    subtitle = { frFR = "Battle for Azeroth — Donjon", enUS = "Battle for Azeroth — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Bouclier d'eau / Eau curative", enUS = "Inner Flames / Watery Dome" },
            caster = { frFR = "Médic / Prêtresse corsaire / Jess Howlis", enUS = "Ashvane Priest / Jes Howlis" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Jess Howlis : interrompre Cri motivant à 100 % ! Sur les packs : couper Flammes intérieures & Soins.",
                enUS = "Jes Howlis: interrupt Motivating Cry! Trash: kick Inner Flames and Watery Dome heals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Menottes / Prison de sable", enUS = "Handcuff / Lockdown" },
            caster = { frFR = "Garde corsaire / Surveillante", enUS = "Ashvane Warden / Knight-Captain Valyri" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Écarter les tonneaux avant les détonations sur Valyri et stopper Menottes.",
                enUS = "Move powder kegs out on Valyri and stop Warden casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_mechagon",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 2097,
    instanceType = "party",
    order = 90,
    name = { frFR = "Opération : Mécagone", enUS = "Operation: Mechagon" },
    subtitle = { frFR = "Battle for Azeroth — Mégadonjon (2 ailes)", enUS = "Battle for Azeroth — Mega-Dungeon (2 Wings)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Méga-décharge / Réparation de robot / Enragement", enUS = "Shrink / Overclock /Repair Protocol" },
            caster = { frFR = "Bricoleur de la casse / Méca-construct", enUS = "Scrapbone Grinder / Rocket Tonk / Machinist's Garden" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Atelier : couper Réparation et Surcadençage (hâte/dégâts) ! Casse : couper Rétrécissement.",
                enUS = "Workshop: interrupt Repair & Overclock! Junkyard: kick Shrink and Enrage!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Courant alternatif / Éclair méca", enUS = "Pulse Blast / Mega Taze" },
            caster = { frFR = "Tête-étincelle / Roi Mécagone", enUS = "K.U.-J.0. / King Mechagon" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "K.U.-J.0. : se cacher derrière les cubes ! Roi Mécagone : couper Mega Taze et gérer les orbes.",
                enUS = "K.U.-J.0.: LoS Venting Flames behind cubes! King Mechagon: kick Plasma/Giga-Zap!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- Battle for Azeroth — Raids (5)
IM:RegisterInstance({
    id = "retail_bfa_uldir",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1861,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Uldir", enUS = "Uldir" },
    subtitle = { frFR = "Battle for Azeroth — Raid", enUS = "Battle for Azeroth — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Sang impie / Trait du Vide (Zul & Mythrax)", enUS = "Void Volley / Mind Flay (Zul & Mythrax)" },
            caster = { frFR = "Mande-sang de Zul / Visions de Mythrax / G'huun", enUS = "Zul Bloodhexers / Visions of Madness / G'huun" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Zul : purger la Magie des Rampants et couper les Mande-sang ! Mythrax : kicks sur les Visions en orbite.",
                enUS = "Zul: purge Minions and kick Bloodhexers! Mythrax: assign kicks on Visions of Madness.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_dazaralor",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 2070,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Bataille de Dazar'alor", enUS = "Battle of Dazar'alor" },
    subtitle = { frFR = "Battle for Azeroth — Raid", enUS = "Battle for Azeroth — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Rayon de givre / Trait sacré (Conseil & Jaina)", enUS = "Cleansing Flame / Cry of the Fallen (Conclave & Jaina)" },
            caster = { frFR = "Champions de la Lumière / Jaina Portvaillant", enUS = "Frida Ironbellows / Conclave / Lady Jaina Proudmoore" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Champions : interrompre Pénitence / Vague de soins ! Jaina P3 : casser la prison de glace de Nathanos/Baine.",
                enUS = "Champions: kick Heal/Penance! Jaina P3: interrupt Elemental & break ice blocks.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_crucible_of_storms",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 2096,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Creuset des Tempêtes", enUS = "Crucible of Storms" },
    subtitle = { frFR = "Battle for Azeroth — Raid", enUS = "Battle for Azeroth — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Murmures de folie / Salve du Vide", enUS = "Maddening Whispers / Void Crash" },
            caster = { frFR = "Cabaliste insatiable / Uu'nat", enUS = "Ravenous Stalker / Uu'nat Adds" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Cabale : couper les incantations de bouclier/soins sous 25% avec la relique Océanique !",
                enUS = "Cabal: interrupt Mind Flays and CC adds cleanly while juggling Raid Relics.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_eternal_palace",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 2164,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Palais Éternel", enUS = "The Eternal Palace" },
    subtitle = { frFR = "Battle for Azeroth — Raid", enUS = "Battle for Azeroth — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Choc des abysses / Trait arcanique (Azshara)", enUS = "Arcane Jolt / Nether Portal (Za'qul & Azshara)" },
            caster = { frFR = "Brise-vagues naga / Invocateurs d'Azshara", enUS = "Radiant Biomass / Za'qul Adds / Queen Azshara" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Za'qul : kicker les invocateurs de crainte dans le Royaume du délire ! Azshara P2 : kick les sirènes.",
                enUS = "Za'qul: interrupt Delirium summoners! Azshara: kick Tidestriker & Siren casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_bfa_nyalotha",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 2217,
    instanceType = "raid",
    order = 250,
    name = { frFR = "Ny'alotha, la cité en éveil", enUS = "Ny'alotha, the Waking City" },
    subtitle = { frFR = "Battle for Azeroth — Raid", enUS = "Battle for Azeroth — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Regard du Vide / Écorchement mental (Vexiona & N'Zoth)", enUS = "Mind Flay / Dark Ritual (Xanesh & N'Zoth)" },
            caster = { frFR = "Psychus / Tentacules / N'Zoth", enUS = "Psychus / Spike Tentacles / N'Zoth Synapse" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "N'Zoth : cape légendaire obligatoire + kicker toutes les Tentacules à pointe dans la salle !",
                enUS = "N'Zoth: legendary cloak required; assign kicks on Spike Tentacles and Mindwraps!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
