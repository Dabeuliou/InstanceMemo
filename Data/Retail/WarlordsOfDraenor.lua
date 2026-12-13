local _, IM = ...

-- Warlords of Draenor — Dungeons (8)
IM:RegisterInstance({
    id = "retail_wod_auchindoun",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1182,
    instanceType = "party",
    order = 10,
    name = { frFR = "Auchindoun", enUS = "Auchindoun" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Guérison sacrée / Trait sacré / Peur", enUS = "Mend / Mind Spike / Seed of Malevolence" },
            caster = { frFR = "Clerc sargerei / Nyami / Teron'gor", enUS = "Sargerei Cleric / Soulbinder Nyami / Teron'gor" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Clercs : couper Guérison ! Teron'gor : interrompre Graine de malveillance et Trait du chaos !",
                enUS = "Clerics: kick Mend! Teron'gor: interrupt Chaos Wave / Drain Life & Seed of Malevolence!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_bloodmaul_slag_mines",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1175,
    instanceType = "party",
    order = 20,
    name = { frFR = "Mines de la Masse-Sanglante", enUS = "Bloodmaul Slag Mines" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Salve de lave / Bouclier / Peur", enUS = "Lava Burst / Ferocious Yell / Scorch" },
            caster = { frFR = "Géomancien masse-sanglante / Gug'rokk", enUS = "Bloodmaul Geomancer / Gug'rokk" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Cri féroce des ogres et Trait de magma sur Gug'rokk !",
                enUS = "Interrupt Ferocious Yell on ogres and Magma Blast / Molten Blast on Gug'rokk!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_grimrail_depot",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1208,
    instanceType = "party",
    order = 30,
    name = { frFR = "Dépôt de Tristerail", enUS = "Grimrail Depot" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Grenade / Flammes / Charge imprudente", enUS = "Stormshield / Activating Cannon / Dash" },
            caster = { frFR = "Technicienne / Canonnière main-noire", enUS = "Grimrail Technician / Grom'kar Boomer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Wagons étroits : couper Bouclier tempête, stopper les fuyards et utiliser les canons sur Borka.",
                enUS = "Narrow train cars: kick Stormshield, stop Boomers, and fire cannons at Rocketspark!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_iron_docks",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1195,
    instanceType = "party",
    order = 40,
    name = { frFR = "Quais de Fer", enUS = "Iron Docks" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Cri de guerre / Trait de feu / Filet", enUS = "Throw Trap / Lava Blast / Shattering Blade" },
            caster = { frFR = "Grom'kar Battlemaster / Ogron", enUS = "Grom'kar Incinerator / Siegemaster Olugar" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Utiliser les Étoiles de Fer pour écraser les packs, couper les Techniciens et stopper les charges.",
                enUS = "Roll Iron Stars through packs, kick Technicians, and stun Ogron charges.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_shadowmoon_burial_grounds",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1176,
    instanceType = "party",
    order = 50,
    name = { frFR = "Terres sacrées d'Ombrelune", enUS = "Shadowmoon Burial Grounds" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait du Vide / Soins / Peste nécro", enUS = "Void Bolt / Necrotic Burst / Domination" },
            caster = { frFR = "Lieur d'ombre / Araignée / Ner'zhul", enUS = "Shadowmoon Bone-Mender / Void Spawn / Sadana" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Ombre-réparation & Décharge nécro ! Peste d'araignée : rotation de kicks stricte.",
                enUS = "Mandatory kicks on Shadow Mend, Necrotic Burst, and Domination on trash!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_skyreach",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1209,
    instanceType = "party",
    order = 60,
    name = { frFR = "Orée-du-Ciel", enUS = "Skyreach" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Soins solaires / Éclat aveuglant", enUS = "Solar Heal / Flash Bang / Four Winds" },
            caster = { frFR = "Zélote solaire / Grand sage Viryx", enUS = "Soaring Chakram Master / Solar Familiar / Viryx" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Soins solaires et contrôler l'add Construct qui pose le bouclier sur Viryx !",
                enUS = "Interrupt Solar Heal and stun Shielding Construct before it shields High Sage Viryx!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_everbloom",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1279,
    instanceType = "party",
    order = 70,
    name = { frFR = "La Flore éternelle", enUS = "The Everbloom" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Eaux vitales / Boule de feu / Croissance", enUS = "Revitalizing Waters / Briarskin" },
            caster = { frFR = "Tisseur de vie / Protégé / Yalnu", enUS = "Everbloom Naturalist / Infested Icecaller / Sol" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Anciens protecteurs : rotation de kicks stricte sur Eaux revitalisantes (soin énorme sur le trio) !",
                enUS = "Ancient Protectors: strict kick rotation on Revitalizing Waters & Choking Vines!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_ubrs",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1358,
    instanceType = "party",
    order = 80,
    name = { frFR = "Sommet du pic Rochenoire", enUS = "Upper Blackrock Spire" },
    subtitle = { frFR = "Warlords of Draenor — Donjon", enUS = "Warlords of Draenor — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Ralliement / Incinérer / Tempête de fer", enUS = "Rallying Banner / Debilitating Fixation" },
            caster = { frFR = "Invocateur Main-Noire / Zaela", enUS = "Black Iron Summoner / Kyrak / Ragewing" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kyrak : couper Sérum rajeunissant sur ses adds ! Trash : interrompre les Bannières et Invocations.",
                enUS = "Kyrak: kick Rejuvenating Serum on Drakonid adds! Trash: kick Summon portals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- Warlords of Draenor — Raids (3)
IM:RegisterInstance({
    id = "retail_wod_highmaul",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1228,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Cognefort", enUS = "Highmaul" },
    subtitle = { frFR = "Warlords of Draenor — Raid", enUS = "Warlords of Draenor — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Nova / Trait du Néant (Imperator Mar'gok)", enUS = "Warmages / Nether Blast (Tectus & Mar'gok)" },
            caster = { frFR = "Mages de guerre gorians / Ko'ragh", enUS = "Gorian Warmages / Imperator Mar'gok" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Mar'gok P3 : interrompre les Mages de guerre gorians et contrôler les adds en intermission.",
                enUS = "Mar'gok intermissions: interrupt Gorian Warmages and stun Volatile Anomalies.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_blackrock_foundry",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1205,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Fonderie des Rochenoires", enUS = "Blackrock Foundry" },
    subtitle = { frFR = "Warlords of Draenor — Raid", enUS = "Warlords of Draenor — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Réparation de fourneau / Invocation (Haut-fourneau)", enUS = "Repair / Earthcall (Blast Furnace & Blackhand)" },
            caster = { frFR = "Mande-feu / Ingénieurs du Haut-fourneau", enUS = "Furnace Engineer / Firecaller / Security Guard" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Haut-fourneau P2 : kicks obligatoires sur Cauteriser des Mande-feu (soigne les Élémentaires) !",
                enUS = "Blast Furnace P2: mandatory kicks on Firecaller Cauterize (heals Primal Elementalists)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_wod_hellfire_citadel",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.WOD,
    instanceID = 1448,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Citadelle des Flammes infernales", enUS = "Hellfire Citadel" },
    subtitle = { frFR = "Warlords of Draenor — Raid", enUS = "Warlords of Draenor — Raid" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve d'ombre / Appel infernal (Xhul / Mannoroth / Archimonde)", enUS = "Fel Blaze / Doomfire (Gorefiend & Archimonde)" },
            caster = { frFR = "Infernaux / Invocateurs d'Archimonde", enUS = "Sargerei Dominator / Hellfire Deathcaller / Archimonde" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Fielsang : casser les âmes/essences avant qu'elles s'échappent. Socrethar : kick le Dominateur !",
                enUS = "Socrethar: strict kick rotation on Sargerei Dominators! Xhul: CC/grip Imps!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
