local _, IM = ...

-- Battle for Azeroth — Dungeons (11)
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
            spellID = 255835,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Transfusion", enUS = "Transfusion" },
            caster = { frFR = "Prêtresse Alun'za / Augure zanchuli", enUS = "Priestess Alun'za / Zanchuli Witch-Doctor" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Alun'za : marcher dans le Sang contaminé AVANT Transfusion ! Augures : kicker Frénésie / Maléfice / Sombre reconstitution.",
                enUS = "Alun'za: soak Tainted Blood before Transfusion! Witch-Doctors: kick Hex & Mending Word.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 255371,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Visage terrifiant", enUS = "Terrifying Visage" },
            caster = { frFR = "Rezan / Confesseur dazar'ai", enUS = "Dazar'ai Confessor / Shadowblade Stalker" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Rezan : rompre la ligne de mire derrière un pilier sur Visage terrifiant. Stun/repousser Fureur sauvage et Soins sur les packs centraux.",
                enUS = "Rezan: LoS Terrifying Visage behind a pillar. Stun Fanatic's Rage and kick Confessor heals on central trash packs.",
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
            spellID = 257397,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Baume guérisseur", enUS = "Healing Balm" },
            caster = { frFR = "Chante-tempête / Écumeuse des mers", enUS = "Irontide Stormcaller / Oarsman" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper absolument Baume guérisseur et Explosion de vagues (Sea Spout) sur les packs de pirates.",
                enUS = "Mandatory interrupts on Healing Balm and Sea Spout on pirate packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 257899,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Motivation douloureuse", enUS = "Painful Motivation" },
            caster = { frFR = "Enforceur des Lamineurs / Ravageur", enUS = "Irontide Ravager / Enforcer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Étourdir Motivation douloureuse (hâte massive aux alliés) et rugissements de zone (Shattering Bellow).",
                enUS = "Stun Painful Motivation before mobs buff their pack, and watch for Shattering Bellow.",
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
            spellID = 268185,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Spritzer glacé", enUS = "Iced Spritzer" },
            caster = { frFR = "Alchimiste / Cerveau de la KapitalRisk", enUS = "Venture Co. Alchemist / Mastermind" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper Transmutation d'azérite, Barrière tectonique et Spritzer glacé !",
                enUS = "Interrupt Transmute: Enemy to Goo, Tectonic Barrier, and Iced Spritzer!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 263202,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Lance de roc", enUS = "Rock Lance" },
            caster = { frFR = "Terrassier / Rixxa Fluxfume", enUS = "Earthshaper / Azerokk" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler les élémentaires enragés d'Azerokk, couper Lance de roc et stopper Foreuse en zone.",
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
            spellID = 266106,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Cri sonique", enUS = "Sonic Screech" },
            caster = { frFR = "Faucheuse / Tique grotesque", enUS = "Grotesque Horror / Faceless Corruptor" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Stun/stopper Cri sonique sur les essaims et couper Malédiction de flétrissement (Withering Curse).",
                enUS = "Stop Sonic Screech on Bloodswarmers/Horrors and kick Withering Curse.",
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
            spellID = 264050,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Épine infectée", enUS = "Infected Thorn" },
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
            spellID = 268030,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Rapides guérisseurs", enUS = "Mending Rapids" },
            caster = { frFR = "Spiritualiste des marées / Seigneur Chantorage", enUS = "Tidesage Spiritualist / Lord Stormsong" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Donjon à 100 % de kicks : couper Rapides guérisseurs, Trait mental et Entaille de chair (Carving Flesh) !",
                enUS = "Interrupt-heavy dungeon: mandatory kicks on Mending Rapids, Carving Flesh, and Mind Rend!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 268297,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Toucher du noyé", enUS = "Touch of the Drowned" },
            caster = { frFR = "Tisseur abyssal / Vol'zith", enUS = "Deepsea Ritualist / Abyssal Cultist" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Vol'zith : rotation de kicks stricte en phase d'adds immergés (tank/soigneur séparés). Couper Toucher du noyé et Trait de Vide.",
                enUS = "Vol'zith: strict interrupt rotation on submerged Void adds. Kick Touch of the Drowned and Void Bolt.",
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
            spellID = 273681,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Coque étanche", enUS = "Watertight Shell" },
            caster = { frFR = "Mage des marées corsaire / Ravaleur", enUS = "Bilge Rat Tempest / Kul Tiran Waveshaper" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper/purger Coque étanche et interrompre Eaux suffocantes (Choking Waters) & Trait saumâtre sur les quais !",
                enUS = "Mandatory kicks/purges on Watertight Shell, Choking Waters, and Brackish Bolt on the docks!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 275826,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Cri de galvanisation", enUS = "Bolstering Shout" },
            caster = { frFR = "Commandant korsaire / Capitaine", enUS = "Irontide Commander / Ashvane Spotter" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Stun/repousser Cri de galvanisation avant que tout le pack prenne moins de dégâts (et couper Hurlement terrifiant).",
                enUS = "Use stops on Bolstering Shout before the pack gains DR, and watch Terrifying Roar.",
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
            spellID = 258153,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Dôme aqueux", enUS = "Watery Dome" },
            caster = { frFR = "Médic / Prêtresse corsaire / Jess Howlis", enUS = "Ashvane Priest / Jes Howlis" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Jess Howlis : interrompre Cri motivant à 100 % ! Sur les packs : couper Flammes intérieures & Dôme aqueux.",
                enUS = "Jes Howlis: interrupt Motivating Cry! Trash: kick Inner Flames and Watery Dome.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 258313,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Menottes", enUS = "Handcuff" },
            caster = { frFR = "Garde corsaire / Surveillante", enUS = "Ashvane Warden / Knight-Captain Valyri" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Écarter les tonneaux avant les détonations sur Valyri et stopper Menottes / Verrouillage (Lockdown).",
                enUS = "Move powder kegs out on Valyri and stop Handcuff / Lockdown casts.",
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
            spellID = 284219,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Réduction", enUS = "Shrink" },
            caster = { frFR = "Bricoleur de la casse / Méca-construct", enUS = "Scrapbone Grinder / Rocket Tonk / Machinist's Garden" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Atelier : couper Réparation et Surcadençage (Overclock) ! Casse : couper/dissiper Réduction.",
                enUS = "Workshop: interrupt Repair Protocol & Overclock! Junkyard: kick/dispel Shrink!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 298718,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Méga-taser", enUS = "Mega Taze" },
            caster = { frFR = "Tête-étincelle / Roi Mécagone", enUS = "K.U.-J.0. / King Mechagon" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "K.U.-J.0. : se cacher derrière les cubes ! Trixie : se cacher dans la fumée sur Méga-taser. Roi Mécagone : gérer Giga-zap.",
                enUS = "K.U.-J.0.: LoS Venting Flames behind cubes! Trixie: smoke on Mega Taze! King Mechagon: handle Giga-Zap!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_temple_of_sethraliss",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1877,
    instanceType = "party",
    order = 100,
    name = {
        frFR = "Temple de Sephraliss",
        enUS = "Temple of Sethraliss",
    },
    subtitle = {
        frFR = "Battle for Azeroth — Donjon",
        enUS = "Battle for Azeroth — Dungeon",
    },
    interrupts = {
        {
            spellID = 1308100,
            fallbackName = { frFR = "Coup bas empoisonné", enUS = "Poisoned Cheap Shot" },
            caster = { frFR = "Croc voilé", enUS = "Shrouded Fang" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Embuscade furtive avec étourdissement et lourd poison — kick prioritaire S2 (ou casser le camouflage avant l'ouverture).",
                enUS = "Stealth opener stun with heavy Poison DoT — top S2 interrupt priority (or break stealth before the cast).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipez le Poison immédiatement si l'étourdissement passe.",
                    enUS = "Healer: dispel the Poison immediately if the stun lands.",
                },
            },
        },
        {
            spellID = 1293307,
            fallbackName = { frFR = "Esprit troublé", enUS = "Addle Mind" },
            caster = { frFR = "Subjugateur sans-foi", enUS = "Faithless Subjugator" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Désorientation de 5 s (Malédiction) — interruption prioritaire sur les packs sans-foi.",
                enUS = "5s disorient (Curse) — high-priority interrupt on Faithless packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez une dissipation Malédiction si le kick échoue.",
                    enUS = "Healer: keep a Curse dispel ready if the kick is missed.",
                },
            },
        },
        {
            spellID = 268008,
            fallbackName = { frFR = "Charme de serpent", enUS = "Snake Charm" },
            caster = { frFR = "Soigneur sans-foi", enUS = "Faithless Tender" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Contrôle / neutralisation longue d'un allié — interruption obligatoire (aussi lié aux Médecins de peste).",
                enUS = "Long incapacitate / charm on an ally — must kick (also seen on Plague Doctor packs).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipez l'allié charmé immédiatement si l'incantation passe.",
                    enUS = "Healer: dispel the charmed ally immediately if the cast completes.",
                },
            },
        },
        {
            spellID = 265912,
            fallbackName = { frFR = "Accumulation de charge", enUS = "Accumulate Charge" },
            caster = { frFR = "Nimbe agité", enUS = "Agitated Nimbus" },
            isBoss = false,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Buff Magie cumulable (+50 % dégâts, alimente Libération de charge) — Vol de sort (Mage) ou Purge immédiate !",
                enUS = "Stacking Magic buff (+50% damage, empowers Release Charge) — Spellsteal (Mage) or Purge immediately!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : gros pic de dégâts si les charges s'accumulent — demandez une purge ou lancez un CD défensif.",
                    enUS = "Tank: heavy damage spike as stacks build — call for a purge or use a defensive.",
                },
                HEALER = {
                    frFR = "Soigneur : purgez/dissipez la Magie pour éviter le burst AoE de Libération de charge.",
                    enUS = "Healer: purge/dispel Magic to prevent heavy Release Charge party burst.",
                },
            },
        },
        {
            spellID = 272659,
            fallbackName = { frFR = "Écailles électrifiées", enUS = "Electrified Scales" },
            caster = { frFR = "Chevaucheur de krolusk écailleux", enUS = "Scaled Krolusk Rider" },
            isBoss = false,
            action = IM.ACTION.STEAL,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Buff Magie d'épines (renvoie des dégâts Nature aux attaquants) — Vol de sort (Mage) ou Purge !",
                enUS = "Magic thorns buff (reflects Nature damage to attackers) — Spellsteal (Mage) or Purge!",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Barrage de flèches", enUS = "Arrow Barrage" },
            caster = { frFR = "Chasseur balafré par le sable", enUS = "Sandswept Hunter" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Salve canalisée en cône (ancien ID 272657 retiré car erroné) — casser au stun, bump ou contrôle de zone.",
                enUS = "Channeled cone barrage (erroneous legacy ID 272657 removed) — break with stun, knockback, or AoE stop.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 272699,
            fallbackName = { frFR = "Crachat venimeux", enUS = "Venomous Spit" },
            caster = { frFR = "Subjugateur sans-foi", enUS = "Faithless Subjugator" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "DoT Poison douloureux (aussi lancé par les Gardiens de couvée) — kick de secours si dispo.",
                enUS = "Heavy Poison DoT (also cast by Brood Tenders) — priority filler kick.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : poison cumulable lourd — gardez une dissipation Poison prête.",
                    enUS = "Healer: heavy stacking poison — keep Poison dispel ready.",
                },
            },
        },
    },
})

IM:RegisterInstance({
    id = "retail_kings_rest",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.BFA,
    instanceID = 1762,
    instanceType = "party",
    order = 110,
    name = {
        frFR = "Repos des rois",
        enUS = "King's Rest",
    },
    subtitle = {
        frFR = "Battle for Azeroth — Donjon",
        enUS = "Battle for Azeroth — Dungeon",
    },
    interrupts = {
        {
            spellID = 270920,
            fallbackName = { frFR = "Séduction", enUS = "Seduction" },
            caster = { frFR = "Reine Wasi (Conseil des tribus)", enUS = "Queen Wasi (Council of Tribes)" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Charme un joueur (Lien d'âme / Bind Soul en S2). La Reine Wasi est insensible aux contrôles : kick obligatoire !",
                enUS = "Charms a player (called Bind Soul in S2). Queen Wasi is CC-immune — every cast must be kicked!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipez/purgez la cible charmée immédiatement si un kick est raté.",
                    enUS = "Healer: dispel/purge the charmed ally immediately if a kick is missed.",
                },
            },
        },
        {
            spellID = 267899,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadow Bolt Volley" },
            caster = { frFR = "Féticheur ombre-né", enUS = "Shadowborne Witch Doctor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE Ombre massive sur tout le groupe — assignez une rotation de kicks stricte (surveillez aussi Décharge abjecte sur les momies).",
                enUS = "Massive group-wide Shadow AoE burst — assign strict kicks (also watch Wretched Discharge on mummies).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : très gros pic de dégâts de groupe si l'incantation passe.",
                    enUS = "Healer: huge group-wide damage spike if the cast goes off.",
                },
            },
        },
        {
            spellID = 270492,
            fallbackName = { frFR = "Maléfice", enUS = "Hex" },
            caster = { frFR = "Féticheur ombre-né", enUS = "Shadowborne Witch Doctor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Transforme un allié pendant 5 s (aussi lancé par les Prêtres maléfiques fantômes) — kick ou dissipation Malédiction.",
                enUS = "Hexes a party member for 5s (also Phantom Hex Priest) — kick or Curse dispel.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Malédiction urgente si un allié est transformé.",
                    enUS = "Healer: urgent Curse dispel if an ally gets hexed.",
                },
            },
        },
        {
            spellID = 267618,
            fallbackName = { frFR = "Drain des fluides", enUS = "Drain Fluids" },
            caster = { frFR = "Mchimba l'Embaumeur", enUS = "Mchimba the Embalmer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Canalisation de boss obligatoire à interrompre — inflige sinon le débuff Dessiccation qui draine les PV du groupe.",
                enUS = "Mandatory boss interrupt — if completed, applies the heavy Desiccation health-drain debuff.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : remontez vite les PV si le cast passe pour dissiper Dessiccation.",
                    enUS = "Healer: top off affected players rapidly if missed to clear Desiccation.",
                },
            },
        },
        {
            spellID = 269935,
            fallbackName = { frFR = "Lié par l'ombre", enUS = "Bound by Shadow" },
            caster = { frFR = "Séide de Zul", enUS = "Minion of Zul" },
            isBoss = false,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Bouclier Magie : le purger tue instantanément le Séide de Zul et évite la peur AoE (non volable en S2 — purge uniquement !).",
                enUS = "Magic shield: purging it instantly kills the Minion of Zul and prevents AoE fear (not stealable in S2 — Purge only!).",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation offensive (Purge / Dissipation de la magie) pour tuer l'add en un GCD.",
                    enUS = "Healer: offensive dispel (Purge / Dispel Magic) one-shots the add in one GCD.",
                },
            },
        },
        {
            spellID = 269976,
            fallbackName = { frFR = "Fureur ancestrale", enUS = "Ancestral Fury" },
            caster = { frFR = "Champion portelombre", enUS = "Shadow-Borne Champion" },
            isBoss = false,
            action = IM.ACTION.PURGE,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Enragement (+150 % dégâts infligés, mortel avec Tourbillon d'ombre) — Apaiser (Druide), Tir tranquillisant (Chasseur) ou Écorcher.",
                enUS = "Enrage (+150% damage done, lethal with Shadow Whirlwind) — Soothe (Druid), Tranquilizing Shot (Hunter), or Shiv!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : gros risque de burst sans Apaiser — CD défensif ou kite pendant Tourbillon d'ombre.",
                    enUS = "Tank: severe spike without Soothe — pop a defensive or kite during Shadow Whirlwind.",
                },
            },
        },
        {
            spellID = 270507,
            fallbackName = { frFR = "Barrage de poison", enUS = "Poison Barrage" },
            caster = { frFR = "Maître des bêtes spectral", enUS = "Spectral Beastmaster" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Cône toxique canalisé — casser via stun ou repoussement (aussi éviter les flaques).",
                enUS = "Channeled poison cone — break with stun or knockback.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : applique des dégâts Poison continus au groupe tant que non stoppé.",
                    enUS = "Healer: deals ongoing Poison damage to the party until stopped.",
                },
            },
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
