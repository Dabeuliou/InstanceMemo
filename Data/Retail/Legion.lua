local _, IM = ...

-- Legion — Dungeons (13)
IM:RegisterInstance({
    id = "retail_legion_black_rook_hold",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1501,
    instanceType = "party",
    order = 10,
    name = { frFR = "Bastion du Freux", enUS = "Black Rook Hold" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait spirituel / Épouvante", enUS = "Spirit Blast / Arcanist Volley" },
            caster = { frFR = "Arcaniste ressuscité / Conseiller spectral", enUS = "Risen Arcanist / Ghostly Councilor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Arcanistes ressuscités (escaliers) : Trait arcanique augmente les dégâts subis à chaque cast — kick strict !",
                enUS = "Risen Arcanists stack Arcane Blitz rapidly — strict interrupt rotation on stairs!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Coup de couteau / Danse des lames", enUS = "Knife Dance / Dark Obliteration" },
            caster = { frFR = "Scout ressuscité / Illysanna", enUS = "Risen Scout / Soul-Torn Vanguard" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Danse des lames des scouts : étourdir/repousser immédiatement pour éviter le wipe au CàC.",
                enUS = "Knife Dance shreds the party — stun/knock Risen Scouts immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_court_of_stars",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1571,
    instanceType = "party",
    order = 20,
    name = { frFR = "Cour des Étoiles", enUS = "Court of Stars" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Chargement / Explosion des arcanes", enUS = "Charging Station / Quelling Strike" },
            caster = { frFR = "Assemblage gardien / Saccageuse arcanique", enUS = "Guardian Construct / Duskwatch Arcanist" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Station de charge (soigne le golem !) et Désamorcer la balise de renforts.",
                enUS = "Interrupt Charging Station (heals construct!) and Seal Magic.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Cri d'alarme / Détonation", enUS = "Eye Storm / Bewitch" },
            caster = { frFR = "Oeil vigilant / Inquisitrice", enUS = "Watchful Inquisitor / Felbound Enforcer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Stun Tempête oculaire / Ensorcellement et prévoir des dissipations Magie.",
                enUS = "Stop Eye Storm / Bewitch and watch Magic dispels.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_darkheart_thicket",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1466,
    instanceType = "party",
    order = 30,
    name = { frFR = "Fourré Sombrecœur", enUS = "Darkheart Thicket" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Éclair de cauchemar / Hurlement", enUS = "Star Shower / Maddening Roar" },
            caster = { frFR = "Invocateur de cauchemar / Garde-rêve", enUS = "Dreadsoul Ruiner / Rotheart Keeper" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Pluie d'étoiles et Trait de peur des Gardes-cauchemar avant le Pont de Dresaron.",
                enUS = "Interrupt Star Shower and Tormenting Eye before Dresaron.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Vile croissance / Soins putrides", enUS = "Vile Mushroom / Unnerving Screech" },
            caster = { frFR = "Cœur-putride / Champignon", enUS = "Festerhide Grizzly / Bloodtainted Fury" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Hurlement énervant de l'ours : interrompre au stun/bump (fear tout le groupe) !",
                enUS = "Maddening Roar (Grizzly): stun immediately or whole party gets feared!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_eye_of_azshara",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1456,
    instanceType = "party",
    order = 40,
    name = { frFR = "Œil d'Azshara", enUS = "Eye of Azshara" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Soins des eaux / Polymorphe poisson", enUS = "Restoration / Polymorph: Fish" },
            caster = { frFR = "Oracle glissecaille / Dame Glissecaille", enUS = "Hatecoil Oracle / Lady Hatecoil" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Oracles : couper Restauration & Métamorphose ! Dame Glissecaille : monter sur les dunes pour Nova.",
                enUS = "Oracles: kick Restoration & Fish Polymorph! Hatecoil: climb sand dunes for Static Nova.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_halls_of_valor",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1477,
    instanceType = "party",
    order = 50,
    name = { frFR = "Salles des Valeureux", enUS = "Halls of Valor" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Lumière purificatrice / Soins / Gravure", enUS = "Cleansing Flames / Etch" },
            caster = { frFR = "Mystique valarjar / Hyrja", enUS = "Valarjar Mystic / Valarjar Runecarver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Mystiques valarjar : couper Lumière sacrée (soin massif) et Gravure runique (dégâts énormes) !",
                enUS = "Valarjar Mystics: mandatory kicks on Holy Radiance heals and Etch!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Surcharge de tempête / Rugissement", enUS = "Unruly Yell / Stormcaller" },
            caster = { frFR = "Porte-tempête / Heimdall", enUS = "Valarjar Thundercaller / Skovald" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Stun Cri indiscipliné des Champions et esquiver Éclair de tonnerre.",
                enUS = "Stun Unruly Yell and interrupt Thundercaller casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_maw_of_souls",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1492,
    instanceType = "party",
    order = 60,
    name = { frFR = "Gueule des âmes", enUS = "Maw of Souls" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Déflagration maudite / Torrent", enUS = "Defiant Strike / Brackwater Barrage" },
            caster = { frFR = "Marinarque / Lieur de brume", enUS = "Seacursed Mistcaller / Waterlogged Soul Guard" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Lieur de brume sur le pont du Naglfar : couper Déferlante d'eau saumâtre (AoE groupe) !",
                enUS = "Naglfar deck: kick Brackwater Barrage & Healing mists immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_neltharions_lair",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1458,
    instanceType = "party",
    order = 70,
    name = { frFR = "Repaire de Neltharion", enUS = "Neltharion's Lair" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Bouclier pierre / Frénésie des peltes", enUS = "Frenzy / Stone Shatter" },
            caster = { frFR = "Bâtisseur / Briseur de roche", enUS = "Rockback Gnasher / Vileshard Hulk" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Peltes/Peleurs : interrompre leur bond/enragement avec un stun/repoussement avant qu'ils sautent au loin !",
                enUS = "Pelters/Gnashers: stun/bump to stop kiting jumps and Stone Shatter!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_arcway",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1516,
    instanceType = "party",
    order = 80,
    name = { frFR = "L'Arcavia", enUS = "The Arcway" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Reconstitution / Explosion du Néant", enUS = "Arcane Reconstitution / Prophecies" },
            caster = { frFR = "Érudite flétrie / Conseiller Vandros", enUS = "Withered Manawraith / Advisor Vandros" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Vandros : rotation de kicks stricte sur Chrono-shard & Reconstitution pendant toute la P1/P3 !",
                enUS = "Vandros: strict interrupt rotation on Accelerating Blast & Forgotten/Chrono adds!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_vault_of_wardens",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1493,
    instanceType = "party",
    order = 90,
    name = { frFR = "Caveau des Gardiennes", enUS = "Vault of the Wardens" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve gangrenée / Horreur du soir", enUS = "Nightmares / Torment" },
            caster = { frFR = "Inquisiteur / Gardien Tirathon", enUS = "Felsworn Infester / Glazer / Cordana" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Cauchemars (peur de groupe) sur les corrupteurs et utiliser l'Elune Light sur Cordana.",
                enUS = "Interrupt Nightmares (party fear) on trash and carry Elune's Light on Cordana.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_karazhan",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1651,
    instanceType = "party",
    order = 100,
    name = { frFR = "Retour à Karazhan", enUS = "Return to Karazhan" },
    subtitle = { frFR = "Legion — Mégadonjon (Haut & Bas)", enUS = "Legion — Mega-Dungeon (Upper & Lower)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Coup de froid / Trait d'ombre / Volonté", enUS = "Frostbite / Terrifying Wail / Energy" },
            caster = { frFR = "Ombre de Medivh / Damoiselle / Moroes", enUS = "Shade of Medivh / Ghostly Philanthropist" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Ombre de Medivh : kicker Gel (Frostbite) & Inferno ! Karazhan Bas : kick Soins des invités.",
                enUS = "Shade of Medivh: strict kicks on Frostbite & Piercing Missiles! Lower: kick Pennies/Wail!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_cathedral",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1677,
    instanceType = "party",
    order = 110,
    name = { frFR = "Cathédrale de la Nuit éternelle", enUS = "Cathedral of Eternal Night" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Blasphème démoniaque / Salve gangrenée", enUS = "Tome of Everlasting / Felblaze" },
            caster = { frFR = "Bibliothécaire gangrené / Méphistroth", enUS = "Felborne Botanist / Dul'zak" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper les soins des botanistes et les salves des diablotins/bibliothécaires.",
                enUS = "Kick Felborne Botanist heals and Dreadwing volleys.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_seat_of_triumvirate",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1753,
    instanceType = "party",
    order = 120,
    name = { frFR = "Siège du Triumvirat", enUS = "Seat of the Triumvirate" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Déflagration de Vide / Sombre reconstruction", enUS = "Dark Mending / Void Discharge" },
            caster = { frFR = "Lieur du Vide de l'Ombre-garde / L'ura", enUS = "Shadowguard Voidbender / L'ura" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Sombre reconstruction, Malédiction & Salve de Vide sur tous les packs de l'Ombre-garde.",
                enUS = "Interrupt Dark Mending and Void Discharge on Shadowguard packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_violet_hold",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1544,
    instanceType = "party",
    order = 130,
    name = { frFR = "Assaut sur le fort Pourpre", enUS = "Assault on Violet Hold" },
    subtitle = { frFR = "Legion — Donjon", enUS = "Legion — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Invasion gangrenée / Trait d'ombre", enUS = "Portal Keeper casts / Fel Volley" },
            caster = { frFR = "Gardien de portail / Seigneur des flammes", enUS = "Portal Keeper / Fel Lord Betrug" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Tuer et couper rapidement les Gardiens de portail entre les vagues de boss.",
                enUS = "Interrupt and burn Portal Keepers rapidly between boss waves.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- Legion — Raids (5)
IM:RegisterInstance({
    id = "retail_legion_emerald_nightmare",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1520,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Le Cauchemar d'émeraude", enUS = "The Emerald Nightmare" },
    subtitle = { frFR = "Legion — Raid", enUS = "Legion — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Corruption / Salve (Il'gynoth & Xavius)", enUS = "Mind Flay / Nightmare Horrors (Il'gynoth & Xavius)" },
            caster = { frFR = "Tentacules d'Il'gynoth / Cénarius / Xavius", enUS = "Il'gynoth Deathglare Tentacles / Cenarius Wisps" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Il'gynoth : rotation de kicks stricte sur Écorchement mental des Tentacules !",
                enUS = "Il'gynoth: strict interrupt rotation on Deathglare Tentacle Mind Flays!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_trial_of_valor",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1648,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Le Jugement des Valeureux", enUS = "Trial of Valor" },
    subtitle = { frFR = "Legion — Raid", enUS = "Legion — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Briser la tempête / Porteur de runes (Odyn & Helya)", enUS = "Runebearers /Mariners (Odyn & Helya)" },
            caster = { frFR = "Porte-runes / Marinarques d'Helya", enUS = "Valarjar Runebearers / Grimelord & Mariner" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Odyn P1 : tuer les Porteurs de runes sur leurs runes. Helya P2 : kicker Lanterne des ténèbres / adds.",
                enUS = "Odyn P1: kill Runebearers on matching runes. Helya P2: kill Mariner before Lantern finishes.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_nighthold",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1530,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Palais Sacrenuit", enUS = "The Nighthold" },
    subtitle = { frFR = "Legion — Raid", enUS = "Legion — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Explosion arcanique / Soins (Botaniste & Elisande)", enUS = "Arcane/Solar Casts (Botanist & Elisande)" },
            caster = { frFR = "Grand magistrat Elisande / Aluriel / Gul'dan", enUS = "Spellblade Aluriel / Botanist Tel'arn / Elisande" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Elisande : kicker absolument les Élémentaires récursifs ! Botaniste : tuer les flagelleurs avant explosion.",
                enUS = "Elisande: kick Recursive Elementals immediately! Botanist: stun/kill Lashers fast.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_tomb_of_sargeras",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1676,
    instanceType = "raid",
    order = 240,
    name = { frFR = "Tombe de Sargeras", enUS = "Tomb of Sargeras" },
    subtitle = { frFR = "Legion — Raid", enUS = "Legion — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve gangrenée / Souffle de givre (Avatar & Kil'jaeden)", enUS = "Tormenting Burst / Singularity (Inquisition & KJ)" },
            caster = { frFR = "Inquisition démoniaque / Kil'jaeden", enUS = "Demonic Inquisition / Kil'jaeden Reflections" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Inquisition : couper Tourment d'Atrigan et purger la cage ! KJ : soak Armageddon et stopper les ombres.",
                enUS = "Inquisition: interrupt Bone Saw/Calcified Quills helpers! KJ: soak Armageddon & burst Reflections.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_legion_antorus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.LEGION,
    instanceID = 1712,
    instanceType = "raid",
    order = 250,
    name = { frFR = "Antorus, le Trône ardent", enUS = "Antorus, the Burning Throne" },
    subtitle = { frFR = "Legion — Raid", enUS = "Legion — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Décharge gangrenée / Chaînes d'Argus", enUS = "Pyroblast / Adds (Hasabel, Coven & Argus)" },
            caster = { frFR = "Gardienne de portail Hasabel / Sabbat / Argus", enUS = "Portal Keeper Hasabel / Coven of Shivarra / Argus" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Hasabel : kicks dédiés sur les Diablotins & Tisseurs sur les portails ! Sabbat : contrôler les Ombres d'Aman'thul.",
                enUS = "Hasabel: dedicated kicks on portal Imps & Feltouched! Coven: heal/CC Torments cleanly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
