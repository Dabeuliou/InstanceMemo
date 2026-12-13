local _, IM = ...

-- Shadowlands — Dungeons (9)
IM:RegisterInstance({
    id = "retail_sl_necrotic_wake",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2286,
    instanceType = "party",
    order = 10,
    name = { frFR = "Le Sillage nécrotique", enUS = "The Necrotic Wake" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve de traits nécrotiques", enUS = "Necrotic Bolt Volley" },
            caster = { frFR = "Zolramus / Nalthor / Nécro-lieur", enUS = "Zolramus Bonecarver / Necromancer / Amarth" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Applique une absorption de soins énorme sur tout le groupe — kick absolument prioritaire !",
                enUS = "Applies massive party healing absorb — absolute top interrupt priority!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : si une salve passe, prévoyez un CD pour percer l'absorption nécrotique.",
                    enUS = "Healer: if a Volley completes, burst heal through the Necrotic absorb.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Réparation de chair / Sombre guérison", enUS = "Drain Fluids / Repair Flesh" },
            caster = { frFR = "Chirurgien suturé / Docteur Stitchflesh", enUS = "Suture Assistant / Surgeon Stitchflesh" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper Drain de fluides (étourdit un joueur) et Réparation de chair sur les abominations.",
                enUS = "Interrupt Drain Fluids (stuns ally) and Repair Flesh on creations.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_plaguefall",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2289,
    instanceType = "party",
    order = 20,
    name = { frFR = "Malepeste", enUS = "Plaguefall" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Merveilleuse infusion / Gelée guérisseuse", enUS = "Wonder Grow / Wretched Phlegm" },
            caster = { frFR = "Médecin fongique / Globgrog", enUS = "Plaguebinder / Fungalmancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Croissance merveilleuse rend tout le pack géant (+dégâts) — kick ou purge immédiate !",
                enUS = "Wonder Grow buffs enemies hugely — kick or purge immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Crachat virulent / Contrôle", enUS = "Grip of Infection / Slime Injection" },
            caster = { frFR = "Docteur Ickus / Margrave Stradama", enUS = "Doctor Ickus / Brood Ambusher" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler les limons avant qu'ils rejoignent Globgrog ou explosent sur Ickus.",
                enUS = "CC/slow Slimes on Globgrog and burn Plague Bombs on Doctor Ickus.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_mists_tirna_scithe",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2290,
    instanceType = "party",
    order = 30,
    name = { frFR = "Brumes de Tirna Scithe", enUS = "Mists of Tirna Scithe" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Croissance nourricière / Soins (Patty Cake)", enUS = "Nourish the Forest / Patty Cake" },
            caster = { frFR = "Tisse-rêve drust / Mandebrume", enUS = "Drust Harvester / Mistcaller / Boughbreaker" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Patty Cake (Mandebrume) : SEUL le tank doit kicker ! Nourrir la forêt : kick absolu sur les packs.",
                enUS = "Patty Cake (Mistcaller): ONLY the tank kicks! Nourish the Forest: mandatory group kick on trash!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : vous êtes la seule cible de Patty Cake — gardez toujours votre kick prêt.",
                    enUS = "Tank: only you can interrupt Patty Cake — always hold your kick for it.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Bramblethorn / Soins parasites", enUS = "Consumption / Parasitic Pacification" },
            caster = { frFR = "Gorm mâche-épines / Tred'ova", enUS = "Spinemaw Staghorn / Tred'ova" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Tred'ova : casser son bouclier à 70% et 40% puis interrompre Consommation !",
                enUS = "Tred'ova: break shield at 70%/40% then interrupt Consumption immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_halls_of_atonement",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2287,
    instanceType = "party",
    order = 40,
    name = { frFR = "Salles de l'Expiation", enUS = "Halls of Atonement" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Fléau maudit / Malédiction d'obsolescence", enUS = "Wicked Bolt / Curse of Obliteration" },
            caster = { frFR = "Oblitérant dépravé / Echelon", enUS = "Depraved Houndmaster / Depraved Collector" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Malédiction d'obsolescence et Soins impies. Stun Loyal Beasts (Maître-chien) !",
                enUS = "Mandatory kicks on Curse of Obliteration & Wicked Bolt; stun/soothe Loyal Beasts!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Siphon de vie / Trait de péché", enUS = "Siphon Life / Sinbolt" },
            caster = { frFR = "Grand adjudicateur Alizée / Chambellan", enUS = "High Adjudicator Aleez / Darkblade" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Alizée : assigner une rotation de kicks sur Trait de péché tout le combat.",
                enUS = "Aleez: maintain a kick rotation on Sinbolt / Anima Fountain.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_theater_of_pain",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2293,
    instanceType = "party",
    order = 50,
    name = { frFR = "Théâtre de la Souffrance", enUS = "Theater of Pain" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve flétrissante / Nécrose", enUS = "Withering Discharge / Necrotic Bolt" },
            caster = { frFR = "Nécromancien osseux / Kul'tharok", enUS = "Blighted Sludge-Spewer / Rancid Gasbag" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Aile de Liche (Kul'tharok) : kicks absolus sur Décharge flétrissante & Trait de mort !",
                enUS = "Lich wing: mandatory interrupts on Withering Discharge and Death Bolt!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Chair recousue / Rugissement", enUS = "Meat Shield / Battle Trance" },
            caster = { frFR = "Abomination / Portebannière", enUS = "Ancient Captain / Portal Guardian" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper Bouclier de viande et interrompre les Portails de Tempête (contrôles).",
                enUS = "Interrupt Meat Shield and stun Battle Trance / Soulstorm.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_de_other_side",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2291,
    instanceType = "party",
    order = 60,
    name = { frFR = "L'Autre côté", enUS = "De Other Side" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Maléfice / Vague de soins / Rage", enUS = "Hex / Healing Wave / Rage" },
            caster = { frFR = "Prêtre sombre hakkari / Masque enragé", enUS = "Atal'ai Devoted / Enraged Spirit" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Esprit enragé (Rage) : stun/contrôle à 100 % ou wipe ! Couper aussi Maléfice & Soins en Ardenweald.",
                enUS = "Enraged Spirit Rage: stun/CC immediately or wipe! Also kick Hex & Heal casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Surcharge / Lubrifier (Mécagnomes)", enUS = "Haywire / Lubricate" },
            caster = { frFR = "Mécagnome / Millificent Tempête-de-Mana", enUS = "Lubricator / Millificent Manastorm" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Aile Méca : kicker absolument Lubrification (+hâte sur le robot) et Détraqué.",
                enUS = "Mech wing: kick Lubricate and stun Haywire immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_spires_of_ascension",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2285,
    instanceType = "party",
    order = 70,
    name = { frFR = "Flèches de l'Ascension", enUS = "Spires of Ascension" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Fardeau de savoir / Châtiment rebelle", enUS = "Burden of Knowledge / Rebellious Fist" },
            caster = { frFR = "Mande-ciel kyrian / Oryphrion", enUS = "Forsworn Mender / Forsworn Castigator" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Poing rebelle (AoE groupe très lourde) & Soin des Désavoués : kicks absolus !",
                enUS = "Rebellious Fist (heavy party AoE) & Forsworn Mends — top kick priorities!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Bénédiction sombre / Reconstruction", enUS = "Dark Lash / Internal Strife" },
            caster = { frFR = "Acolyte désavoué / Devos", enUS = "Forsworn Stealthclaw / Ventunax" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper Lutte interne et étourdir les griffes furtives sur les escaliers.",
                enUS = "Interrupt Internal Strife and stun stealthclaws on stair packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_sanguine_depths",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2284,
    instanceType = "party",
    order = 80,
    name = { frFR = "Profondeurs Sanguines", enUS = "Sanguine Depths" },
    subtitle = { frFR = "Shadowlands — Donjon", enUS = "Shadowlands — Dungeon" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Trait maudit / Sombre écho", enUS = "Wicked Bolt / Gloom Squall" },
            caster = { frFR = "Sentinelle du caveau / Chambellan", enUS = "Wicked Oppressor / Research Scribe" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Bourrasque lugubre (Gargouille) et Trait maudit : rotation de kicks stricte dans les couloirs.",
                enUS = "Gloom Squall and Wicked Bolt hit brutally — strict kick rotation!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Drain d'anima / Bouclier sanguin", enUS = "Anima Drain / Wrack Soul" },
            caster = { frFR = "Collecteur dépravé / Général Kaal", enUS = "Depths Warden / General Kaal" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper Torture d'âme (DoT lourd) et activer la lanterne sur les packs pour les stacks.",
                enUS = "Interrupt Wrack Soul and trigger Naaru lantern before large trash pulls.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_tazavesh",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2441,
    instanceType = "party",
    order = 90,
    name = { frFR = "Tazavesh, le marché dissimulé", enUS = "Tazavesh, the Veiled Market" },
    subtitle = { frFR = "Shadowlands — Mégadonjon (2 ailes M+)", enUS = "Shadowlands — Mega-Dungeon (2 Wings)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Hyper-lumière / Salve arcanique / Soins", enUS = "Hyperlight Bolt / Invigorating Fish Stick" },
            caster = { frFR = "Négociant du Cartel / So'leah", enUS = "Cartel Wiseguy / Timecap'n Hooktail / So'leah" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rues : couper Blocage / Rayonnement ! Gambit : tuer le bâtonnet de poisson sur le boss Murloc !",
                enUS = "Streets: interrupt Lockdown & Hyperlight. Gambit: burn/kick Invigorating Fish Stick!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Verrouillage / Canalisation de star", enUS = "Double Time / Unstable Rift" },
            caster = { frFR = "Gardien de porte / Zo'phex / Myza", enUS = "Support Officer / Cartel Muscle" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les soins de l'officier de soutien et stopper les charges des brutes.",
                enUS = "Kick Support Officer heals and stun Cartel charges.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- Shadowlands — Raids (3)
IM:RegisterInstance({
    id = "retail_sl_castle_nathria",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2296,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Château Nathria", enUS = "Castle Nathria" },
    subtitle = { frFR = "Shadowlands — Raid (S1)", enUS = "Shadowlands — Raid (S1)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve d'anima / Trait impie (Kael'thas & Denathrius)", enUS = "Crimson Flurry / Scorn (Kael'thas & Denathrius)" },
            caster = { frFR = "Occultistes de Kael'thas / Cabalistes de Denathrius", enUS = "Vile Occultists / Crimson Cabalists" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kael'thas : kicker Vulgar Curse sur les Occultistes ! Denathrius P2 : kicker/grip les Cabalistes.",
                enUS = "Kael'thas: interrupt Vile Occultist curses! Denathrius P2: grip & interrupt Cabalists.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Contrôle d'adds / Dissipation de grâce", enUS = "Add Stuns / Stone Legion Skirmishers" },
            caster = { frFR = "Généraux de la Légion de pierre / Altimor", enUS = "Stone Legion Generals / Huntsman Altimor" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Altimor : CC l'âme de Margore et soigner les ombres. Généraux : focus/stun les Commandeurs.",
                enUS = "Altimor: CC Bargast's Shades. Generals: interrupt Wicked Blast & burn Skirmishers.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_sanctum_of_domination",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2450,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Sanctum de Domination", enUS = "Sanctum of Domination" },
    subtitle = { frFR = "Shadowlands — Raid (S2)", enUS = "Shadowlands — Raid (S2)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Hurlement de lamentation / Salve (Kel'Thuzad & Sylvanas)", enUS = "Frost Blast / Ruin (Kel'Thuzad & Sylvanas)" },
            caster = { frFR = "Phylactère de Kel'Thuzad / Sentinelles de Sylvanas", enUS = "Remnant of Kel'Thuzad / Dark Sentinels" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kel'Thuzad : rotation de kicks stricte dans le Phylactère ! Sylvanas P2 : kicker Ruine sur les adds.",
                enUS = "Kel'Thuzad: strict kick rotation inside the Phylactery! Sylvanas P2: interrupt Ruin!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Chaînes / Boules à pointes (Tourmenteur)", enUS = "Spiked Balls / Mawsworn Adds" },
            caster = { frFR = "Painsmith Raznal / Vestige de Ner'zhul", enUS = "Painsmith Raznal / Remnant of Ner'zhul" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Raznal : détruire vite une boule à pointes + contrôler les ombres en intermission.",
                enUS = "Raznal: burn a spiked ball cleanly and stun/grip adds in intermission.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_sl_sepulcher_of_first_ones",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.SL,
    instanceID = 2481,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Sépulcre des Fondateurs", enUS = "Sepulcher of the First Ones" },
    subtitle = { frFR = "Shadowlands — Raid (S3)", enUS = "Shadowlands — Raid (S3)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Décharge cosmique / Matrice (Rygelon & Geôlier)", enUS = "Cosmic Bolt / Dark Martyrdom (Anduin & Jailer)" },
            caster = { frFR = "Adds d'Anduin / Seigneurs de l'effroi / Geôlier", enUS = "Anduin Hope Adds / Lords of Dread / Jailer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Anduin : kicker les Monstruosités et stopper les âmes ! Seigneurs de l'effroi : trouver les imposteurs.",
                enUS = "Anduin: interrupt Fiends and CC Despair adds! Lords of Dread: call out impostors.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Siphon d'énergie / Contrôle (Prototype & Halondrus)", enUS = "Reclaim / Add Control (Prototype & Halondrus)" },
            caster = { frFR = "Panthéon des prototypes / Halondrus", enUS = "Prototype Pantheon / Halondrus" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Panthéon des prototypes : kicker Vent d'hiver et contrôler/tuer les graines du devoir.",
                enUS = "Prototype Pantheon: kick Windswept Wings and control Wild Seed adds.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
