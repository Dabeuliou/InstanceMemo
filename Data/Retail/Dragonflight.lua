local _, IM = ...

-- Dragonflight — Dungeons (9)
IM:RegisterInstance({
    id = "retail_df_algethar_academy",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2526,
    instanceType = "party",
    order = 10,
    name = { frFR = "Académie d'Algeth'ar", enUS = "Algeth'ar Academy" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 396812,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Décharge mystique", enUS = "Mystic Blast" },
            caster = { frFR = "Sceptre animé / Érudit spectral", enUS = "Spectral Invoker / Corrupted Manafiend" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Trait mystique (Vexamus / Pont) inflige de lourds dégâts AoE — rotation de kicks stricte !",
                enUS = "Mystic Blast deals heavy party AoE — strict interrupt rotation on the bridge!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 388625,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Lancer de branche", enUS = "Branch Out" },
            caster = { frFR = "Ancien envahi / Vilenie fouettante", enUS = "Aggravated Skitterfly / Lasher" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Arbre Ancien : couper les soins/croissance des adds de l'arbre.",
                enUS = "Overgrown Ancient: interrupt lasher heals and Branch Out spawns.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 377034,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Bourrasque accablante", enUS = "Overpowering Gust" },
            caster = { frFR = "Crawth / Aigles gardiens", enUS = "Crawth / Guardian Sentry" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler les oiseaux autour de l'arène de Crawth pour éviter les charges/repoussements.",
                enUS = "Stop eagle casts around Crawth's arena before playing the goals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_nokhud_offensive",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2516,
    instanceType = "party",
    order = 20,
    name = { frFR = "L'Offensive nokhud", enUS = "The Nokhud Offensive" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 396376,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Chant des morts", enUS = "Chant of the Dead" },
            caster = { frFR = "Orateur funeste ukhel / Teera & Maruuk", enUS = "Ukhel Deathspeaker / Soulharvester" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Cimetière (3e boss) : couper absolument Mortel hurlement & Salves de traits mortels !",
                enUS = "Graveyard area: mandatory interrupts on Deathly Shout and Mortifying Volleys!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Éclair de tempête / Totem de foudre", enUS = "Tempest / Stormbolt" },
            caster = { frFR = "Mandetempête primaliste / Balakar", enUS = "Primalist Stormspeaker / Balakar Khan" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Balakar P2 intermission : couper les 4 Mande-tempête en priorité pendant les boucliers !",
                enUS = "Balakar intermission: interrupt Stormspeakers around the arena immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 384481,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Ralliement du clan", enUS = "Rally the Clan" },
            caster = { frFR = "Chef de guerre nokhud / Mystique", enUS = "Nokhud Warspear / Batak" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Stun/repousser pour casser Cri de ralliement (donne du bouclier/dégâts au pack).",
                enUS = "Use stops on Rally the Clan before the pack gains shields/damage.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_azure_vault",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2515,
    instanceType = "party",
    order = 30,
    name = { frFR = "Le Caveau d'Azur", enUS = "The Azure Vault" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 377488,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Liens glacials", enUS = "Icy Bindings" },
            caster = { frFR = "Tisseuse des arcanes / Flagelleur", enUS = "Arcane Elemental / Shrieking Whelp" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Liens glacials (root de groupe mortel) et Fléau d'éveil (sommeil 6 s) !",
                enUS = "Interrupt Icy Bindings (party root) and Waking Bane (6s sleep)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie sur Liens glacials ou Fléau d'éveil s'ils passent.",
                    enUS = "Healer: Magic dispel Icy Bindings or Waking Bane if missed.",
                },
            },
        },
        {
            spellID = 375596,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Croissance erratique", enUS = "Erratic Growth" },
            caster = { frFR = "Tome arcanique / Lieur-de-runes", enUS = "Conjured Lasher / Tarasek" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les invocations de flagelleurs et stopper Croissance erratique.",
                enUS = "Interrupt Lasher summons and stop Erratic Growth casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_brackenhide_hollow",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2520,
    instanceType = "party",
    order = 40,
    name = { frFR = "Creux des Fougerobes", enUS = "Brackenhide Hollow" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 367500,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Rire hideux", enUS = "Hideous Cackle" },
            caster = { frFR = "Sorce-putréfaction / Déchireuse de chair", enUS = "Rotbow Ranger / Bracken Warscourge" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rire hideux (fear de masse) & Contagion : kicks/stops absolus sur tous les gnolls !",
                enUS = "Hideous Cackle (AoE fear) & Withering casts — mandatory kicks/stops!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 373698,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Toucher de putréfaction", enUS = "Touch of Decay" },
            caster = { frFR = "Chaman fougerobe / Poigne-dents", enUS = "Brackenhide Shaper / Gutshot" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Détruire immédiatement les Totems de putréfaction et couper Toucher de putréfaction.",
                enUS = "Destroy Decay Totems instantly and interrupt Touch of Decay.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_halls_of_infusion",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2527,
    instanceType = "party",
    order = 50,
    name = { frFR = "Salles de l'Imprégnation", enUS = "Halls of Infusion" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 387431,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Barrière aqueuse", enUS = "Aqueous Barrier" },
            caster = { frFR = "Naga imprégnée / Lieu-eau", enUS = "Infuser Sariya / Dazzling Dragonfly" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Barrière aqueuse (énorme bouclier + soin) et Divergence des marées !",
                enUS = "Mandatory interrupts on Aqueous Barrier (huge shield + heal) and Tidal Divergence!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 374045,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Expulser", enUS = "Expulse" },
            caster = { frFR = "Gardien de Tyr / Garde-flammes", enUS = "Refti Defender / Containment Apparatus" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Éviter que les sphères explosent avec Expulser — stun/kick rapide.",
                enUS = "Interrupt Expulse on containment orbs to avoid party-wide knockback/burst.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_neltharus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2519,
    instanceType = "party",
    order = 60,
    name = { frFR = "Neltharus", enUS = "Neltharus" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 378282,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Noyau fondu", enUS = "Molten Core" },
            caster = { frFR = "Forgeron djaradin / Lanceur qalashi", enUS = "Qalashi Lavamancer / Thaumaturge" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Noyau fondu (AoE Feu lourde) & Trait de lave : rotation de kicks stricte + utiliser les chaînes sur trash !",
                enUS = "Molten Core & Lava Bolt hit very hard — strict kick rotation + pull Burning Chains!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 377017,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Bouclier de magma", enUS = "Magma Shield" },
            caster = { frFR = "Forgemaster Gorek / Qalashi", enUS = "Qalashi Blacksmith / Bonechewer" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Casser les canalisations et stuns sur les traqueurs qalashi.",
                enUS = "Stop channels and keep kicks for Thaumaturges.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_uldaman_legacy",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2451,
    instanceType = "party",
    order = 70,
    name = { frFR = "Uldaman : l'héritage de Tyr", enUS = "Uldaman: Legacy of Tyr" },
    subtitle = { frFR = "Dragonflight — Donjon", enUS = "Dragonflight — Dungeon" },
    interrupts = {
        {
            spellID = 369365,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Malédiction de pierre", enUS = "Curse of Stone" },
            caster = { frFR = "Trogg / Érudit de pierre / Sentinel Talondras", enUS = "Stonevault Geomancer / Earthen Weaver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Malédiction de pierre pétrifie un allié (kick ou Malédiction). Grêle de pierres : stun !",
                enUS = "Curse of Stone petrifies an ally (kick or decurse). Hail of Stone: AoE stop!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Régénération / Sceau de protection", enUS = "Stone Shield / Ancient Mending" },
            caster = { frFR = "Garde d'ébène / Géomancien", enUS = "Earthen Custodian / Geomancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins et boucliers de pierre sur les packs nains.",
                enUS = "Interrupt heals and stone shields on earthen trash.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_dawn_of_infinite",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2579,
    instanceType = "party",
    order = 80,
    name = { frFR = "Aube de l'Infini", enUS = "Dawn of the Infinite" },
    subtitle = { frFR = "Dragonflight — Mégadonjon (2 ailes M+)", enUS = "Dragonflight — Mega-Dungeon (2 Wings)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Chronofonte", enUS = "Chronomelt" },
            caster = { frFR = "Tisse-chrones infini (Chute de Galakrond)", enUS = "Infinite Chronoweaver (Galakrond's Fall)" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Canalisation arcanique (DoT pendant 8 s) qui réduit Hâte et vitesse de 50 % — interrompre ou contrôler immédiatement !",
                enUS = "Arcane channel (8s DoT) reducing Haste and movement speed by 50% — interrupt or CC immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : lourds dégâts continus toutes les 0,5 s si non interrompu.",
                    enUS = "Healer: heavy ticking Arcane damage every 0.5s if missed.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Salve de traits infinis", enUS = "Infinite Bolt Volley" },
            caster = { frFR = "Temps coalescé (Chute de Galakrond)", enUS = "Coalesced Time (Galakrond's Fall)" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Salve AoE sur tout le groupe avant les Voies temporelles matérialisées — rotation de kicks obligatoire !",
                enUS = "Heavy party-wide AoE volley before Manifested Timeways — strict interrupt rotation!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Tranche-temps", enUS = "Temposlice" },
            caster = { frFR = "Tranche-temps infini (Chute de Galakrond)", enUS = "Infinite Timeslicer (Galakrond's Fall)" },
            isBoss = false,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Buff Magie (+100 % Hâte en mêlée et +15 % dégâts subis cumulable sur le tank) : Vol de sort, Purge ou stop CC !",
                enUS = "Magic buff (+100% melee Haste and stacking +15% tank damage taken): Spellsteal, Purge, or hard CC stop!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : purger le buff Magie (Chaman/Prêtre) si aucun Mage ne le vole.",
                    enUS = "Healer: purge the Magic buff (Shaman/Priest) if no Mage spellsteals it.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 132152,
            fallbackName = { frFR = "Faim implacable", enUS = "Relentless Hunger" },
            caster = { frFR = "Morceau de chancre / Dragon ressuscité (Chute de Galakrond)", enUS = "Blight Chunk / Risen Dragon (Galakrond's Fall)" },
            isBoss = false,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Enragement (+50 % dégâts en mêlée pendant 10 s) : Apaiser (Druide/Chasseur/Évocateur/Voleur) immédiatement !",
                enUS = "Enrage (+50% melee damage for 10s): Soothe immediately (Druid/Hunter/Evoker/Rogue)!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : gros CD défensif si l'Enragement n'est pas apaisé rapidement.",
                    enUS = "Tank: use a heavy defensive if the Enrage is not soothed immediately.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Salve de traits de poisson", enUS = "Fish Bolt Volley" },
            caster = { frFR = "Modele-vagues perdu dans le temps (Cime de Murozond)", enUS = "Time-Lost Waveshaper (Murozond's Rise)" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Salve AoE sur le groupe : couper ou contrôler chaque incantation !",
                enUS = "Party-wide volley: interrupt or CC every single cast!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 132152,
            fallbackName = { frFR = "Morsure baveuse", enUS = "Slobbering Bite" },
            caster = { frFR = "Chasse-marée perdu dans le temps (Cime de Murozond)", enUS = "Time-Lost Tidehunter (Murozond's Rise)" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Cible un joueur en mêlée aléatoire : stopper avec un étourdissement ou un contrôle.",
                enUS = "Targets a random melee player: stop with a stun or incapacitate.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Déplacement chronoséquentiel", enUS = "Displace Chronosequence" },
            caster = { frFR = "Maraudeur temporel (Cime de Murozond)", enUS = "Timeline Marauder (Murozond's Rise)" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Crée une faille/bouclier si l'incantation aboutit — non purgeable ni volable, à interrompre absolument !",
                enUS = "Creates a protective rift/shield if cast finishes — NOT purgeable or stealable, must interrupt!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_ruby_life_pools",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2521,
    instanceType = "party",
    order = 90,
    name = {
        frFR = "Bassins de l'Essence rubis",
        enUS = "Ruby Life Pools",
    },
    subtitle = {
        frFR = "Dragonflight — Donjon",
        enUS = "Dragonflight — Dungeon",
    },
    interrupts = {
        {
            spellID = 392451,
            fallbackName = { frFR = "Éclair de flammes", enUS = "Flashfire" },
            caster = { frFR = "Canaliseur des flammes", enUS = "Flame Channeler" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Enflamme un joueur pendant 6 s (AoE Feu à 5 m chaque seconde) et soigne le lanceur de 3 % PV si non interrompu.",
                enUS = "Ignites a player for 6s (5yd pulsing Fire AoE every second) and heals the caster for 3% HP if not interrupted.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : gros pic AoE sur tout le groupe si un kick est raté — prévoir un CD.",
                    enUS = "Healer: massive party-wide spike if missed — keep a healing CD ready.",
                },
            },
        },
        {
            spellID = 385536,
            fallbackName = { frFR = "Danse de flammes", enUS = "Flame Dance" },
            caster = { frFR = "Danse-flamme primaliste", enUS = "Primalist Flamedancer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Canalisation AoE de Feu non interrompable par un kick : étourdir, repousser ou désorienter immédiatement !",
                enUS = "Uninterruptible Fire AoE channel: stun, knockback, or disorient immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : lourds dégâts AoE continus tant que le mob n'est pas contrôlé.",
                    enUS = "Healer: heavy continuous AoE ticks until the mob is stopped.",
                },
            },
        },
        {
            spellID = 372743,
            fallbackName = { frFR = "Bouclier de glace", enUS = "Ice Shield" },
            caster = { frFR = "Tisse-givre givréclair", enUS = "Flashfrost Chillweaver" },
            isBoss = false,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Bouclier Magie absorbant (cumulable, immunise aux contrôles/kicks) : Vol de sort (Mage), Purge, ou interrompre la canalisation !",
                enUS = "Stacking Magic absorb shield (grants CC/interrupt immunity): Mage Spellsteal, Purge, or interrupt the channel!",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : purger (Chaman/Prêtre) si le bouclier passe sans être volé par un Mage.",
                    enUS = "Healer: purge off (Shaman/Priest) if the shield completes without a Mage Spellsteal.",
                },
            },
        },
        {
            spellID = 373972,
            fallbackName = { frFR = "Brasier de gloire", enUS = "Blaze of Glory" },
            caster = { frFR = "Danse-flamme primaliste / Fouette-flamme cendre-vue", enUS = "Primalist Flamedancer / Ashseer Flamelasher" },
            isBoss = false,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Tourbillon de flammes / effet à la mort : PURGER le buff pour tuer le mob proprement (ne PAS Voler le sort en Mage !).",
                enUS = "Flame whirlwind / on-death buff: PURGE it to finish the mob safely early (do NOT Spellsteal as Mage!).",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                DAMAGER = {
                    frFR = "Mage : NE PAS utiliser Vol de sort ici (risque de dégâts mortels) — utiliser Purge/Dissipation uniquement.",
                    enUS = "Mage: do NOT Spellsteal this buff (dangerous self-effect) — Purge/Dispel Magic only.",
                },
            },
        },
        {
            spellID = 372735,
            fallbackName = { frFR = "Heurt tectonique", enUS = "Tectonic Slam" },
            caster = { frFR = "Sculpte-terre givréclair", enUS = "Flashfrost Earthshaper" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Lourds dégâts Nature AoE sur le groupe : stopper avec un étourdissement/CC (ou interrompre).",
                enUS = "Heavy party-wide Nature AoE slam: stop with a stun/CC (or interrupt).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 384194,
            fallbackName = { frFR = "Trait de cendre", enUS = "Cinderbolt" },
            caster = { frFR = "Tisse-cendre primaliste", enUS = "Primalist Cinderweaver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Gros dégâts mono-cible répétés sur un joueur aléatoire.",
                enUS = "High repeated single-target Fire damage on random players.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- Dragonflight — Raids (3)
IM:RegisterInstance({
    id = "retail_df_vault_of_incarnates",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2522,
    instanceType = "raid",
    order = 210,
    name = { frFR = "Caveau des Incarnations", enUS = "Vault of the Incarnates" },
    subtitle = { frFR = "Dragonflight — Raid (S1)", enUS = "Dragonflight — Raid (S1)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Éruption primaliste / Orage (Raszageth)", enUS = "Tempest Adds / Primalist Mages (Dathea & Raszageth)" },
            caster = { frFR = "Infuseurs de Dathea / Cherche-tempête de Raszageth", enUS = "Volatile Infusers / Stormseekers" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dathea (plateforme) & Raszageth P2.5 : assigner des kicks dédiés sur les adds Infuseurs/Tempête !",
                enUS = "Dathea platforms & Raszageth P2.5: assign dedicated kicks on Infusers/Stormseekers!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 375716,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Barrage de glace", enUS = "Ice Barrage" },
            caster = { frFR = "Adds de Diurna / Kurog", enUS = "Broodkeeper Diurna Adds / Kurog" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Diurna : rotation de kicks/stuns stricte sur les mages Draconides près des œufs.",
                enUS = "Diurna: strict kick/stun rotation on Drakonid mages near eggs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_aberrus",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2569,
    instanceType = "raid",
    order = 220,
    name = { frFR = "Aberrus, le creuset de l'Ombre", enUS = "Aberrus, the Shadowed Crucible" },
    subtitle = { frFR = "Dragonflight — Raid (S2)", enUS = "Dragonflight — Raid (S2)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Bombardement de lave / Néant (Zskarn & Sarkareth)", enUS = "Lava Bolt / Void Blast (Neltharion & Sarkareth)" },
            caster = { frFR = "Adds d'Assaut / Écho de Sarkareth", enUS = "Assault of the Zaqali / Sarkareth Adds" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Assaut des Zaqali : kick les mystiques/flammemages. Sarkareth P2 : contrôler/kick les échos.",
                enUS = "Zaqali Assault: kick mystics/flamemages. Sarkareth P2/P3: CC & kick Void adds.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Corruption aberrante / Contrôle", enUS = "Temporal Shift / Add Stuns" },
            caster = { frFR = "Golems de Zskarn / Expériences", enUS = "Zskarn Golems / Forgotten Experiments" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Zskarn : tuer et ralentir/stopper les golems avant qu'ils activent les pièges.",
                enUS = "Zskarn: stun/slow golems before they activate Dragonfire traps.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_df_amirdrassil",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.DF,
    instanceID = 2549,
    instanceType = "raid",
    order = 230,
    name = { frFR = "Amirdrassil, l'Espoir du Rêve", enUS = "Amirdrassil, the Dream's Hope" },
    subtitle = { frFR = "Dragonflight — Raid (S3)", enUS = "Dragonflight — Raid (S3)" },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Salve de feu / Pièges de racines (Tindral & Fyrakka)", enUS = "Flaming Seed / Root Adds (Tindral & Fyrakk)" },
            caster = { frFR = "Adds de Gnarlroot / Fyrakka P2", enUS = "Gnarlroot Tainted Adds / Fyrakk Burning Colossi" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Fyrakka P2 : contrôler/focus les adds avant qu'ils atteignent les Esprits Kaldorei !",
                enUS = "Fyrakk P2: stun/grip/slow Screaming Souls & adds before they reach Kaldorei Spirits!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : remonter les Esprits Kaldorei en priorité pendant la P2 de Fyrakka !",
                    enUS = "Healer: top off Kaldorei Spirits immediately during Fyrakk P2!",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Métamorphose de rêve / Contrôle", enUS = "Polymorph / Song of the Dragon" },
            caster = { frFR = "Conseil des rêves (Pip)", enUS = "Council of Dreams (Pip)" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Conseil des rêves : contrer les mécaniques de chaque membre (canard, ours, charge).",
                enUS = "Council of Dreams: clear Polymorph ducks using flowers/charge cleanly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
