local _, IM = ...

-- 1. Molten Core (409)
IM:RegisterInstance({
    id = "forever_molten_core",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 409,
    instanceType = "raid",
    order = 510,
    name = {
        frFR = "Cœur du Magma",
        enUS = "Molten Core",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 40 joueurs",
        enUS = "WoW Forever (1.60.1) — 40-Player Raid",
    },
    interrupts = {
        {
            spellID = 19775,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Guérison ténébreuse", enUS = "Dark Mending" },
            caster = { frFR = "Soigneur-flamme de Sulfuron (x4)", enUS = "Flamewaker Priest (Sulfuron)" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Sulfuron : 4 prêtres lancent des soins massifs — assigner 1 kicker par prêtre + séparer les adds !",
                enUS = "Sulfuron: 4 priests cast huge heals — assign 1 interrupter per priest & tank apart!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 605,
            fallbackName = { frFR = "Domination mentale", enUS = "Dominate Mind" },
            caster = { frFR = "Lucifron", enUS = "Lucifron" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Lucifron charme 2 joueurs : métamorphose/stun immédiat (ou dissipation Magie) et séparer les gardes.",
                enUS = "Lucifron charms 2 players — Polymorph/CC charmed allies immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dispersez rapidement Malédiction de Lucifron + Destin imminent.",
                    enUS = "Healer: rapidly dispel Lucifron's Curse and Impending Doom (Magic).",
                },
            },
        },
        {
            spellID = 19408,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Panique", enUS = "Panic" },
            caster = { frFR = "Magmadar / Shazzrah", enUS = "Magmadar / Shazzrah" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Magmadar : Gardien de peur / Totem séisme pour les CàC et Tir tranquillisant sur sa Frénésie.",
                enUS = "Magmadar: Fear Ward / Tremor Totem for Panic & Tranquilizing Shot his Enrage.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 20565,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Trait de magma", enUS = "Magma Blast" },
            caster = { frFR = "Garr / Shazzrah / Fils des flammes", enUS = "Garr / Shazzrah / Sons of Flame" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Garr : bannir les adds. Shazzrah : Explosion des arcanes. Ragnaros P2 : contrôler et tuer les Fils des flammes avant qu'ils vident la mana.",
                enUS = "Garr: Banish adds. Shazzrah: Arcane Explosion. Ragnaros P2: CC and burn Sons of Flame before healers go OOM.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 2. Onyxia's Lair (249)
IM:RegisterInstance({
    id = "forever_onyxias_lair",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 249,
    instanceType = "raid",
    order = 520,
    name = {
        frFR = "Repaire d'Onyxia",
        enUS = "Onyxia's Lair",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 40 joueurs",
        enUS = "WoW Forever (1.60.1) — 40-Player Raid",
    },
    interrupts = {
        {
            spellID = 18431,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Rugissement terrifiant (P3)", enUS = "Bellowing Roar (P3)" },
            caster = { frFR = "Onyxia", enUS = "Onyxia" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "P3 : peur de raid qui projette dans les crevasses de lave — Gardien de peur, Totem séisme ou Posture berserker !",
                enUS = "P3: Raid-wide fear sending players into lava fissures — Fear Ward, Tremor Totem, or Berserker Stance!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : placez Onyxia perpendiculaire (pas la queue vers le raid) et gérez les repoussements d'Aile.",
                    enUS = "Tank: keep Onyxia perpendicular to raid and recover threat after Wing Buffet.",
                },
            },
        },
        {
            spellID = 17086,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Souffle profond (P2)", enUS = "Deep Breath (P2)" },
            caster = { frFR = "Onyxia", enUS = "Onyxia" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "P2 : dispersez-vous en cercle, contrôlez/AoE les dragonnets et fuyez la ligne de Souffle profond.",
                enUS = "P2: Spread in a ring, control/AoE Onyxian Whelps, and dodge Deep Breath.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 3. Blackwing Lair (469)
IM:RegisterInstance({
    id = "forever_blackwing_lair",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 469,
    instanceType = "raid",
    order = 530,
    name = {
        frFR = "Repaire de l'Aile noire",
        enUS = "Blackwing Lair",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 40 joueurs",
        enUS = "WoW Forever (1.60.1) — 40-Player Raid",
    },
    interrupts = {
        {
            spellID = 22425,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Salve de boules de feu", enUS = "Fireball Volley" },
            caster = { frFR = "Tranchetripe / Mages griffe-noire", enUS = "Razorgore / Blackwing Mage" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Tranchetripe P1 : kiter/dormir les dragonniens, kicker/tuer les Mages pour protéger le contrôleur d'orbe (P2 : Conflagration).",
                enUS = "Razorgore P1: Sleep/kite dragonkin and interrupt Mages to protect the orb controller (P2: Conflagration).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose supérieure", enUS = "Greater Polymorph" },
            caster = { frFR = "Technicien / Sorcier griffe-noire", enUS = "Blackwing Spellbinder" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Salles des Techniciens : interrompre et dissiper la métamorphose en cours de pack.",
                enUS = "Suppression Room / Technicians: interrupt and dispel Polymorph immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 22686,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Rugissement terrifiant (Nefarian)", enUS = "Bellowing Roar (Nefarian)" },
            caster = { frFR = "Seigneur Victor Nefarius / Nefarian", enUS = "Lord Victor Nefarius / Nefarian" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "P1 : tuer/contrôler les Drakônides aux portes + cape en écailles d'Onyxia obligatoire pour Flamme d'ombre ; gérer les Appels de classe !",
                enUS = "P1: control/burn Drakonids at gates; equip Onyxia Scale Cloak for Shadow Flame and handle Class Calls!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : appel de Prêtre = ARRÊTER les soins directs sur les joueurs (soigner uniquement en bouclier/HOT) !",
                    enUS = "Healer: Priest Call = STOP direct heals (corrupts target into Shadow damage)!",
                },
            },
        },
        {
            spellID = 23342,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Frénésie (Flamegor)", enUS = "Frenzy (Flamegor)" },
            caster = { frFR = "Gueule-de-feu / Rochébène / Flamegor", enUS = "Firemaw / Ebonroc / Flamegor" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Flamegor : Tir tranquillisant instantané sur sa Frénésie. Garder un LoS sur Flamme d'ombre / Rafale.",
                enUS = "Flamegor: instant Tranquilizing Shot on Frenzy; LoS Firemaw stacks.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 4. Zul'Gurub (309)
IM:RegisterInstance({
    id = "forever_zul_gurub",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 309,
    instanceType = "raid",
    order = 540,
    name = {
        frFR = "Zul'Gurub",
        enUS = "Zul'Gurub",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 20 joueurs",
        enUS = "WoW Forever (1.60.1) — 20-Player Raid",
    },
    interrupts = {
        {
            spellID = 2054,
            fallbackName = { frFR = "Lumière sacrée / Soins (Thekal)", enUS = "Great Heal / Holy Light (Thekal)" },
            caster = { frFR = "Zélote Lor'Khan / Prêtresse Jeklik", enUS = "Zealot Lor'Khan / High Priestess Jeklik" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Thekal (P1) : Lor'Khan soigne les boss — kick dédié constant + tuer les 3 boss en même temps ! Jeklik P2 : kick Great Heal.",
                enUS = "Thekal P1: interrupt Lor'Khan's heal & kill all 3 together! Jeklik P2: kick Great Heal.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 24327,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Provoquer la démence (Hakkar)", enUS = "Cause Insanity (Hakkar)" },
            caster = { frFR = "Hakkar / Mandokir / Mar'li", enUS = "Hakkar / Bloodlord Mandokir / Mar'li" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Hakkar : MT charmé par Provoquer la démence = polymorph/stun immédiat et reprise d'aggro par l'off-tank (Blood Siphon : poison des Fils d'Hakkar).",
                enUS = "Hakkar: MT hit by Cause Insanity = immediate Polymorph/CC while OT picks up Hakkar (use Son of Hakkar poison for Blood Siphon).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : sur Venoxis & Mandokir, attention aux poisons et au Regard menaçant (stopper toute action/soin si ciblé).",
                    enUS = "Healer: dispel Poisons on Venoxis and stop all casts/healing if targeted by Mandokir's Threatening Gaze.",
                },
            },
        },
        {
            spellID = 24300,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Drain de vie", enUS = "Drain Life" },
            caster = { frFR = "Jin'do le Maléficieur / Prêtresse Mar'li", enUS = "Jin'do the Hexxer / Mar'li" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Jin'do : détruire vite les Totems de lavage de cerveau et les Totems guérisseurs ; tuer les ombres si maudit.",
                enUS = "Jin'do: burn Brain Wash Totems & Healing Wards fast; cursed players kill Shades.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 5. Ruins of Ahn'Qiraj — AQ20 (509)
IM:RegisterInstance({
    id = "forever_ruins_of_ahnqiraj",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 509,
    instanceType = "raid",
    order = 550,
    name = {
        frFR = "Ruines d'Ahn'Qiraj (AQ20)",
        enUS = "Ruins of Ahn'Qiraj (AQ20)",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 20 joueurs",
        enUS = "WoW Forever (1.60.1) — 20-Player Raid",
    },
    interrupts = {
        {
            spellID = 118,
            fallbackName = { frFR = "Météore / Frappe des arcanes", enUS = "Meteor / Arcane Burst" },
            caster = { frFR = "Moam / Capitaine Qiraji", enUS = "Moam / Qiraji Captain" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Moam : drainer sa mana en continu et bannir les Démons de mana à 100 % pour éviter l'Explosion des arcanes !",
                enUS = "Moam: drain Moam's mana continuously and Banish Mana Fiends to prevent wipe!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 25195,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Malédiction des langages (Ossirian)", enUS = "Curse of Tongues (Ossirian)" },
            caster = { frFR = "Ossirian l'Intouché / Gardiens Anubisath", enUS = "Ossirian the Unscarred / Anubisath Guardians" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Ossirian : cliquer les cristaux pour retirer Force d'Ossirian et enchaîner sur sa faiblesse élémentaire.",
                enUS = "Ossirian: click crystals to dispel Strength of Ossirian and nuke his active vulnerability.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 25749,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Jet de dards", enUS = "Stinger Spray" },
            caster = { frFR = "Ayamiss le Chasseur / Buru", enUS = "Ayamiss the Hunter / Buru the Gorger" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Ayamiss : tuer vite la larve sacrifiée à l'autel. Buru : le kiter sur les œufs et tuer les rejetons.",
                enUS = "Ayamiss: nuke the sacrificed larva on the altar. Buru: kite over eggs and kill hatchlings.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 6. Temple of Ahn'Qiraj — AQ40 (531)
IM:RegisterInstance({
    id = "forever_temple_of_ahnqiraj",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 531,
    instanceType = "raid",
    order = 560,
    name = {
        frFR = "Temple d'Ahn'Qiraj (AQ40)",
        enUS = "Temple of Ahn'Qiraj (AQ40)",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 40 joueurs",
        enUS = "WoW Forever (1.60.1) — 40-Player Raid",
    },
    interrupts = {
        {
            spellID = 605,
            fallbackName = { frFR = "Contrôle mental (Skeram & Qiraji)", enUS = "True Fulfillment / Mind Control" },
            caster = { frFR = "Prophète Skeram / Laveur d'esprit qiraji", enUS = "The Prophet Skeram / Qiraji Mindslayer" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Skeram : contrôler/sheep les joueurs charmés, kick son Explosion des arcanes et séparer les clones !",
                enUS = "Skeram: CC charmed allies immediately, interrupt Arcane Explosion, and tank illusions apart!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins massifs (Vem / Kri / Empereurs)", enUS = "Great Heal (Bug Trio & Twins)" },
            caster = { frFR = "Princesse Yauj / Empereur Vek'lor", enUS = "Princess Yauj / Twin Emperors" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Trio des Insectes : kick dédié sur Princesse Yauj (Great Heal) + dissiper sa Peur !",
                enUS = "Bug Trio: dedicated interrupt rotation on Princess Yauj's Great Heal and Fear!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 26083,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Tourbillon (Sartura)", enUS = "Whirlwind (Sartura)" },
            caster = { frFR = "Princesse Huhuran / Sartura / Éradicateur", enUS = "Princess Huhuran / Battleguard Sartura" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Sartura : rotation de stuns sur Sartura et les Gardes royaux pendant leurs Tourbillons.",
                enUS = "Sartura: stun rotation on Sartura & Royal Guards to interrupt Whirlwind bursts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : Huhuran à 30% = soins massifs sur les 15 joueurs en équipement Résistance Nature.",
                    enUS = "Healer: Huhuran under 30% = focus heavy raid healing on the Nature-resist soak group.",
                },
            },
        },
        {
            spellID = 26134,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Regard noir (C'Thun)", enUS = "Eye Beam (C'Thun)" },
            caster = { frFR = "Œil de C'Thun / Tentacules oculaires", enUS = "Eye of C'Thun / Eye Tentacles" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "C'Thun P2 : kicker et interrompre/stun les Tentacules oculaires géants dès leur apparition !",
                enUS = "C'Thun P2: interrupt/stun Giant Eye Tentacles (Eye Beam) and Mind Flay immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 7. Naxxramas (533)
IM:RegisterInstance({
    id = "forever_naxxramas",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 533,
    instanceType = "raid",
    order = 570,
    name = {
        frFR = "Naxxramas",
        enUS = "Naxxramas",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Raid 40 joueurs",
        enUS = "WoW Forever (1.60.1) — 40-Player Raid",
    },
    interrupts = {
        {
            spellID = 28478,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Trait de givre (Kel'Thuzad)", enUS = "Frostbolt (Kel'Thuzad)" },
            caster = { frFR = "Kel'Thuzad", enUS = "Kel'Thuzad" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kel'Thuzad P2 : rotation de kicks stricte sur son Trait de givre mono-cible (one-shot tank si non kické).",
                enUS = "Kel'Thuzad P2: strict interrupt rotation on single-target Frostbolt (lethal to tank if missed).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 605,
            fallbackName = { frFR = "Chaînes de Kel'Thuzad / Razuvious", enUS = "Chains of Kel'Thuzad / Mind Control" },
            caster = { frFR = "Kel'Thuzad / Instructeur Razuvious", enUS = "Kel'Thuzad / Instructor Razuvious" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kel'Thuzad : mouton/CC les joueurs contrôlés ! Razuvious : Prêtres maintiennent le Contrôle mental des Doublures.",
                enUS = "Kel'Thuzad: Polymorph/CC MC'd players immediately! Razuvious: Priests rotate Mind Control on Understudies.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 15245,
            fallbackName = { frFR = "Salve de traits de poison / Trait sombre", enUS = "Poison Bolt Volley / Rain of Fire" },
            caster = { frFR = "Dame Blaumeux / Dame Faerlina / Gargouilles", enUS = "Grand Widow Faerlina / Lady Blaumeux" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Faerlina : contrôler/sacrifier un Adorateur (Contrôle mental) pour stopper sa Frénésie avant qu'elle wipe le tank.",
                enUS = "Faerlina: Priests MC a Worshipper to sacrifice and dispel her Enrage!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 15453,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Explosion des arcanes (Chevaliers nécrotiques)", enUS = "Arcane Explosion (Necro Knights)" },
            caster = { frFR = "Gothik / Thaddius / Trash Araignées & Peste", enUS = "Naxxramas Trash / Gothic / Necro Knights" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Trash Aile de la Peste/Militaire : couper Soins impies, Peur et Peau de pierre sur les Chevaliers nécrotiques.",
                enUS = "Trash packs: kick Unholy heals, Fear, and stun Death Knight Captains quickly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})
