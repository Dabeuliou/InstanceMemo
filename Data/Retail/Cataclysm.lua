local _, IM = ...

-- Cataclysm — Dungeons (12)
IM:RegisterInstance({
    id = "retail_cata_blackrock_caverns",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 645,
    instanceType = "party",
    order = 10,
    name = { frFR = "Cavernes de Rochenoire", enUS = "Blackrock Caverns" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Chaînes de malheur / Salve d'ombre", enUS = "Chains of Woe / Shadow Nova" },
            caster = { frFR = "Rom'ogg / Zélote du Crépuscule", enUS = "Rom'ogg Bonecrusher / Twilight Zealot" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rom'ogg : casser les Chaînes puis fuir Crâne briseur ! Trash : couper Soins sombres.",
                enUS = "Rom'ogg: burn Chains of Woe fast then run out of Skullcracker! Trash: kick Shadow Mend.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_throne_of_tides",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 643,
    instanceType = "party",
    order = 20,
    name = { frFR = "Trône des marées", enUS = "Throne of the Tides" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Vague de soins / Raz-de-marée / Aquatempête", enUS = "Healing Wave / Aquablast / Water Bolt" },
            caster = { frFR = "Prophétesse naz'jar / Dame Naz'jar", enUS = "Naz'jar Tempest Witch / Lady Naz'jar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Naz'jar P2 : rotation de kicks stricte sur les Sorcières des tempêtes et Soins !",
                enUS = "Naz'jar P2: strict kick rotation on Tempest Witches and Shock Blast!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_stonecore",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 725,
    instanceType = "party",
    order = 30,
    name = { frFR = "Le Cœur-de-pierre", enUS = "The Stonecore" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Force de gravité / Transformation sombre", enUS = "Force of Earth / Dark Transformation" },
            caster = { frFR = "Millhouse Tempête-de-Mana / Dévote", enUS = "Millhouse Manastorm / Stonecore Flayer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Avant Corborus : interrompre Force de gravité et Peur/Transformation sur les sectateurs.",
                enUS = "Kick Millhouse casts and interrupt Dark Transformation on Acolytes immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_vortex_pinnacle",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 657,
    instanceType = "party",
    order = 40,
    name = { frFR = "La Cime du Vortex", enUS = "The Vortex Pinnacle" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Vague de soins supérieure / Chaîne d'éclairs", enUS = "Greater Heal / Vaporform / Chilling Blast" },
            caster = { frFR = "Adepte du temple / Ministre de l'air", enUS = "Temple Adept / Minister of Air" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Adeptes du temple : interrompre Soins supérieurs ! Ministres : kicker Coup de foudre.",
                enUS = "Temple Adepts: kick Greater Heal! Ministers of Air: kick Lightning Lash.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_grim_batol",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 670,
    instanceType = "party",
    order = 50,
    name = { frFR = "Grim Batol", enUS = "Grim Batol" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Invocation sans-visage / Horreur", enUS = "Mass Tremor / Sear Mind" },
            caster = { frFR = "Corrupteur sans-visage / Enchanteur", enUS = "Twilight Beguiler / Faceless Corruptor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Échauder l'esprit (Sear Mind), Soins du Crépuscule et contrôler les adds sur Erudax !",
                enUS = "Interrupt Sear Mind & Twilight Mends; slow/stun Faceless Corruptors on Erudax!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_halls_of_origination",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 644,
    instanceType = "party",
    order = 60,
    name = { frFR = "Salles de l'Origine", enUS = "Halls of Origination" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Lumière sacrée / Hymne de révérence", enUS = "Reverberating Hymn / Flame Bolt" },
            caster = { frFR = "Gardien du temple / Anraphet", enUS = "Temple Guardian / Isiset" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gardien du temple : interrompre Hymne réverbérant ! Couper aussi les prêtres solaires.",
                enUS = "Temple Guardian: interrupt Reverberating Hymn and Sun Priest casts!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_lost_city_tolvir",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 755,
    instanceType = "party",
    order = 70,
    name = { frFR = "Cité perdue des Tol'vir", enUS = "Lost City of the Tol'vir" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Éclair d'ombre / Soins des âmes", enUS = "Shockwave / Dark Mending" },
            caster = { frFR = "Augure neferset / Haut-prophète Barim", enUS = "Neferset Darkcaster / High Prophet Barim" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les sorciers neferset et kiter le Phénix noir sur Barim.",
                enUS = "Interrupt Neferset Darkcasters and kite the Dark Phoenix on Barim.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_zulaman",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 568,
    instanceType = "party",
    order = 80,
    name = { frFR = "Zul'Aman", enUS = "Zul'Aman" },
    subtitle = { frFR = "Cataclysm — Donjon héroïque", enUS = "Cataclysm — Heroic Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Soins en chaîne / Éclair spirituel", enUS = "Chain Heal / Spirit Bolts" },
            caster = { frFR = "Mande-flammes amani / Seigneur maléfique Malacrass", enUS = "Amani'shi Medicine Man / Hex Lord Malacrass" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Médecins : kick absolu sur Chaîne de soins ! Malacrass : kicker ses sorts volés (Soins/Givre).",
                enUS = "Medicine Men: mandatory kick on Chain Heal! Malacrass: kick stolen heal/nuke casts!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_zulgurub",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 859,
    instanceType = "party",
    order = 90,
    name = { frFR = "Zul'Gurub (Cataclysm)", enUS = "Zul'Gurub (Cataclysm)" },
    subtitle = { frFR = "Cataclysm — Donjon héroïque", enUS = "Cataclysm — Heroic Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Venin murmurant / Chaînes d'ombre", enUS = "Whispers of Hethiss / Shadowflame" },
            caster = { frFR = "Venoxis / Jin'do le Briseur de dieux", enUS = "High Priest Venoxis / Gurubashi Shadow Hunter" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Venoxis : interrompre Murmures de Hethiss ! Jin'do P2 : utiliser Saut du berserker sur les chaînes !",
                enUS = "Venoxis: kick Whispers of Hethiss! Jin'do P2: aim Berserkers at Chain barriers!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_end_time",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 938,
    instanceType = "party",
    order = 100,
    name = { frFR = "La Fin des temps", enUS = "End Time" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Salve d'éclairs de givre / Trait de magma", enUS = "Frostbolt Volley / Flarecore" },
            caster = { frFR = "Écho de Jaina / Murozond", enUS = "Echo of Jaina / Time-Twisted Breaker" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Écho de Jaina : kicker Salve de givre et marcher sur les braises de Flamme-coeur avant détonation.",
                enUS = "Echo of Jaina: kick Frostbolt Volley and detonate Flarecore embers early!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_well_of_eternity",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 939,
    instanceType = "party",
    order = 110,
    name = { frFR = "Puits d'éternité", enUS = "Well of Eternity" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Servitude totale / Tempête d'arcane", enUS = "Total Obedience / Coldflame" },
            caster = { frFR = "Reine Azshara / Peroth'arn", enUS = "Queen Azshara / Highborne Handmaidens" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Azshara : INTERROMPRE Servitude totale dès qu'elle la lance (sinon contrôle mental du groupe) !",
                enUS = "Azshara: MUST interrupt Total Obedience immediately (group mind control)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_hour_of_twilight",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 940,
    instanceType = "party",
    order = 120,
    name = { frFR = "L'Heure du Crépuscule", enUS = "Hour of Twilight" },
    subtitle = { frFR = "Cataclysm — Donjon", enUS = "Cataclysm — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Vague purificatrice / Soins du Crépuscule", enUS = "Purifying Light / Twilight Frostbolt" },
            caster = { frFR = "Archevêque Benedictus / Asira", enUS = "Archbishop Benedictus / Twilight Shadow Walker" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Benedictus : dissiper les debuffs et rester derrière Thrall lors des Vagues du Crépuscule.",
                enUS = "Benedictus: kick Twilight casts and stand with Thrall during Wave of Twilight.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- Cataclysm — Raids (6)
IM:RegisterInstance({
    id = "retail_cata_baradin_hold",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 757,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Bastion de Baradin", enUS = "Baradin Hold" },
    subtitle = { frFR = "Cataclysm — Raid", enUS = "Cataclysm — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Explosion oculaire / Feu gangrené", enUS = "Eyes of Occu'thar / Meteor Slash" },
            caster = { frFR = "Argaloth / Occu'thar / Alizabal", enUS = "Argaloth / Occu'thar / Alizabal" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Occu'thar : AoE les Yeux rapidement avant détonation ; Argaloth/Alizabal : swap tanks et dissiper.",
                enUS = "Occu'thar: AoE Eyes rapidly before Gaze explosion; stack/split Meteor Slash.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_blackwing_descent",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 669,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Descente de l'Aile noire", enUS = "Blackwing Descent" },
    subtitle = { frFR = "Cataclysm — Raid", enUS = "Cataclysm — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Remède / Décharge d'arcane (Maloriak & Omnotron)", enUS = "Remedy / Arcane Annihilator (Maloriak & Omnotron)" },
            caster = { frFR = "Maloriak / Arcanotron", enUS = "Maloriak / Arcanotron" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Maloriak : interrompre Tempête des arcanes & Relâcher les aberrations ! Purger Remède ! Arcanotron : kick Annihilateur.",
                enUS = "Maloriak: kick Arcane Storm & Release Aberrations, purge Remedy! Arcanotron: kick Annihilator!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_bastion_of_twilight",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 671,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Le Bastion du Crépuscule", enUS = "The Bastion of Twilight" },
    subtitle = { frFR = "Cataclysm — Raid", enUS = "Cataclysm — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Nova d'ombre / Dépravation (Halfus & Cho'gall)", enUS = "Shadow Nova / Depravity (Halfus & Cho'gall)" },
            caster = { frFR = "Halfus / Conseil ascendant / Cho'gall", enUS = "Halfus Wyrmbreaker / Ignacious / Cho'gall Adherents" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Halfus : kick Nova d'ombre ! Conseil : kick Hydro-lance & Égide. Cho'gall : kick Dépravation & CC joueurs convertis.",
                enUS = "Halfus: kick Shadow Nova! Council: kick Hydro Lance! Cho'gall: kick Depravity & Worshipped allies!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_throne_four_winds",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 754,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Trône des quatre vents", enUS = "Throne of the Four Winds" },
    subtitle = { frFR = "Cataclysm — Raid", enUS = "Cataclysm — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Bouturage / Explosion éolienne (Conclave)", enUS = "Nurture / Wind Chill (Conclave of Wind)" },
            caster = { frFR = "Rohash / Anshal / Al'Akir", enUS = "Conclave of Wind / Al'Akir" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Conclave : tomber les 3 djinns simultanément et sortir les plantes des soins d'Anshal. Al'Akir : espacement et esquive des rafales.",
                enUS = "Conclave: kill all 3 bosses together and pull adds out of Anshal heals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_firelands",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 720,
    instanceType = "raid",
    order = 250,
    name = { frFR = "Terres de Feu", enUS = "Firelands" },
    subtitle = { frFR = "Cataclysm — Raid", enUS = "Cataclysm — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Trait ardent / Enfant des flammes (Alysrazor & Ragnaros)", enUS = "Fieroblast / Sons of Flame (Alysrazor & Ragnaros)" },
            caster = { frFR = "Initiés ardents / Fils des flammes", enUS = "Blazing Talon Initiates / Sons of Flame" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Alysrazor : kick absolu sur Trait ardent des Initiés ! Ragnaros transition : stun/slow tous les Fils des flammes !",
                enUS = "Alysrazor: mandatory kick on Fieroblast! Ragnaros intermission: stun/slow every Son of Flame!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_cata_dragon_soul",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.CATA,
    instanceID = 967,
    instanceType = "raid",
    order = 260,
    name = { frFR = "L'Âme des dragons", enUS = "Dragon Soul" },
    subtitle = { frFR = "Cataclysm — Raid", enUS = "Cataclysm — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve psychique / Fléau du Crépuscule (Hagara & Dos)", enUS = "Twilight Bolt / Corruptions (Hagara & Spine)" },
            caster = { frFR = "Aile-de-Mort / Hagara / Yor'sahj", enUS = "Hagara Crystal Conductors / Spine / Madness" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Échine d'Aile-de-mort : équilibrer gauche/droite pour éviter le roulis et brûler les Tendons !",
                enUS = "Spine: strafe left/right to stop Barrel Rolls and burn Burning Tendons cleanly!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
