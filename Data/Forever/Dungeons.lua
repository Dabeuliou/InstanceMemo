local _, IM = ...

-- 1. Ragefire Chasm (389)
IM:RegisterInstance({
    id = "forever_ragefire_chasm",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 389,
    instanceType = "party",
    order = 10,
    name = {
        frFR = "Gouffre de Ragefeu",
        enUS = "Ragefire Chasm",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins", enUS = "Heal" },
            caster = { frFR = "Chaman de la Lame ardente", enUS = "Searing Blade Cultist / Shaman" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin rapide sur les packs d'orcs et cultistes.",
                enUS = "Fast heal on Searing Blade packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Nova de flammes", enUS = "Flame Nova" },
            caster = { frFR = "Bazzalan / Invocateur de la Lame ardente", enUS = "Bazzalan / Searing Blade Warlock" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE Feu douloureuse au corps-à-corps si non interrompue.",
                enUS = "Painful melee-range Fire AoE if left uninterrupted.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pic de dégâts Feu sur le groupe au CàC.",
                    enUS = "Healer: Fire burst on melee players if cast completes.",
                },
            },
        },
        {
            spellID = 686,
            fallbackName = { frFR = "Trait de l'ombre", enUS = "Shadow Bolt" },
            caster = { frFR = "Démoniste de la Lame ardente", enUS = "Searing Blade Warlock" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Permet de ramener les casters sur le tank.",
                enUS = "Interrupt to pull ranged casters into melee.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 2. Wailing Caverns (43)
IM:RegisterInstance({
    id = "forever_wailing_caverns",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 43,
    instanceType = "party",
    order = 20,
    name = {
        frFR = "Cavernes des Lamentations",
        enUS = "Wailing Caverns",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 8040,
            fallbackName = { frFR = "Sommeil du druide", enUS = "Druid's Slumber" },
            caster = { frFR = "Druide du Croc / Seigneurs", enUS = "Druid of the Fang / Fanglords" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Endort la cible jusqu'à 15 s (souvent le soigneur).",
                enUS = "Puts target to sleep for up to 15s (often the healer).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : risque de dormir 15 s — gardez une dissipation ou un LoS prêt.",
                    enUS = "Healer: 15s sleep risk — stay ready to LoS or alert the group.",
                },
            },
        },
        {
            spellID = 3672,
            fallbackName = { frFR = "Toucher guérisseur", enUS = "Healing Touch" },
            caster = { frFR = "Seigneur Cobrahn / Druides du Croc", enUS = "Lord Cobrahn / Druids of the Fang" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Remonte fortement la vie du boss ou des élites.",
                enUS = "Heavily restores health on bosses or elites.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 403,
            fallbackName = { frFR = "Éclair", enUS = "Lightning Bolt" },
            caster = { frFR = "Lanceur de sorts du Croc", enUS = "Fanglord Caster" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Permet de regrouper les casters sur le tank.",
                enUS = "Kick to pull distant casters onto the tank.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 3. The Deadmines (36)
IM:RegisterInstance({
    id = "forever_deadmines",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 36,
    instanceType = "party",
    order = 30,
    name = {
        frFR = "Les Mortemines",
        enUS = "The Deadmines",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins sacrés", enUS = "Holy Light / Heal" },
            caster = { frFR = "Magicien / Clerc défias", enUS = "Defias Conjurer / Cleric" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin ennemi sur les packs défias dans la mine et le chantier naval.",
                enUS = "Enemy heal on Defias packs throughout the mine and dock.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Boule de feu", enUS = "Fireball" },
            caster = { frFR = "Évocateur défias", enUS = "Defias Evoker" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Gros dégâts Feu mono-cible ; couper pour regrouper.",
                enUS = "Heavy single-target Fire cast; kick to stack the caster.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Blizzard / Éclair de givre", enUS = "Frostbolt / Blizzard" },
            caster = { frFR = "Magicien défias / Cookie", enUS = "Defias Wizard / Cookie" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Cookie soigne ses alliés et lance des contrôles : garder un kick ou stun.",
                enUS = "Cookie heals allies and casts spells — keep an interrupt or stun.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : surveillez les DoT poison et ralentissements des sorciers défias.",
                    enUS = "Healer: watch for slows and burst damage on melee during Defias pulls.",
                },
            },
        },
    },
})

-- 4. Shadowfang Keep (33)
IM:RegisterInstance({
    id = "forever_shadowfang_keep",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 33,
    instanceType = "party",
    order = 40,
    name = {
        frFR = "Donjon d'Ombrecroc",
        enUS = "Shadowfang Keep",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Maléfice d'Arugal", enUS = "Arugal's Curse" },
            caster = { frFR = "Archimage Arugal", enUS = "Archmage Arugal" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Transforme un joueur en worgen hostile (contrôle mental) — contrôler l'allié.",
                enUS = "Turns a player into a hostile worgen (mind control) — CC the charmed ally.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : ne soignez pas le joueur charmé tant qu'il attaque le groupe ; contrôlez-le.",
                    enUS = "Healer: CC or kite the charmed ally until Arugal's Curse expires.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Salve du vide / Trait des arcanes", enUS = "Void Bolt / Arcane Bolt" },
            caster = { frFR = "Archimage Arugal / Sorcier ombrecroc", enUS = "Archmage Arugal / Shadowfang Sorcerer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Salve du vide inflige d'énormes dégâts sur le tank (Arugal).",
                enUS = "Void Bolt hits the tank very hard on Arugal.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Hurlement terrifiant", enUS = "Terrifying Howl" },
            caster = { frFR = "Worgen lugubre / Baron Mantebrume", enUS = "Bleak Worgen / Baron Silverlaine" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Peur de zone au CàC qui peut pull les couloirs du donjon.",
                enUS = "Melee-range AoE fear that can pull nearby corridors.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 5. Blackfathom Deeps (48)
IM:RegisterInstance({
    id = "forever_blackfathom_deeps",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 48,
    instanceType = "party",
    order = 50,
    name = {
        frFR = "Profondeurs de Brassenoire",
        enUS = "Blackfathom Deeps",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Vague de soins", enUS = "Healing Wave" },
            caster = { frFR = "Prêtresse de Brassenoire / Dame Sarevess", enUS = "Blackfathom Priestess / Lady Sarevess" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin puissant des nagas et prêtresses du Crépuscule.",
                enUS = "Strong heal cast by Naga and Twilight Priestesses.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 116,
            fallbackName = { frFR = "Éclair de givre / Nova", enUS = "Frostbolt / Frost Nova" },
            caster = { frFR = "Seigneur du crépuscule Kelris / Mages", enUS = "Twilight Lord Kelris / Twilight Mages" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Kelris enchaîne Sommeil et Salves d'Ombre/Givre : priorité absolue au kick.",
                enUS = "Kelris casts Sleep and Mind Blast — top interrupt priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipations Magie prêtes pour Sommeil sur le tank ou les DPS.",
                    enUS = "Healer: keep Magic dispel ready for Sleep casts on party members.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136183,
            fallbackName = { frFR = "Sommeil", enUS = "Sleep" },
            caster = { frFR = "Seigneur du crépuscule Kelris", enUS = "Twilight Lord Kelris" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Endort un joueur pendant 10 s durant le combat de fin.",
                enUS = "Puts a player to sleep for 10s on the final boss.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 6. The Stockade (34)
IM:RegisterInstance({
    id = "forever_stockade",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 34,
    instanceType = "party",
    order = 60,
    name = {
        frFR = "La Prison",
        enUS = "The Stockade",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136183,
            fallbackName = { frFR = "Cri psychique / Peur", enUS = "Psychic Scream / Fear" },
            caster = { frFR = "Bazil Thredd / Prisonnier défias", enUS = "Bazil Thredd / Defias Prisoner" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Les cellules sont très proches : un fear envoie le groupe dans d'autres salles !",
                enUS = "Cells are tightly packed — fear easily pulls adjacent rooms!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : combattez à l'intérieur des cellules, dos aux couloirs.",
                    enUS = "Tank: fight inside cells with your back away from the corridor.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 132357,
            fallbackName = { frFR = "Heurtoir / Étourdissement", enUS = "Concussion Blow / Stun" },
            caster = { frFR = "Détenu défias / Dextren Ward", enUS = "Defias Inmate / Dextren Ward" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Stun CàC long sur le tank ; contrôlez les fuyards à bas PV.",
                enUS = "Long melee stun on the tank; stop fleeing mobs before they pull.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 7. Gnomeregan (90)
IM:RegisterInstance({
    id = "forever_gnomeregan",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 90,
    instanceType = "party",
    order = 70,
    name = {
        frFR = "Gnomeregan",
        enUS = "Gnomeregan",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135824,
            fallbackName = { frFR = "Invoquer un robot d'alerte", enUS = "Summon Alarm-o-Bot" },
            caster = { frFR = "Technicien sombrefer / Ingénieur", enUS = "Dark Iron Agent / Mechanized Sentry" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Le robot d'alarme ramène des packs entiers : focus / stun immédiat.",
                enUS = "Alarm-o-Bot pulls entire rooms if not destroyed or stunned immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136048,
            fallbackName = { frFR = "Arc électrique / Horion de radiation", enUS = "Chain Lightning / Radiation" },
            caster = { frFR = "Electrocuteur 6000 / Élémentaire", enUS = "Electrocutioner 6000 / Dark Iron" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Chaîne d'éclairs sur le groupe : s'espacer et interrompre.",
                enUS = "Chain Lightning bounces between melee — spread out and interrupt.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135843,
            fallbackName = { frFR = "Détonation de bombe ambulante", enUS = "Walking Bomb Detonation" },
            caster = { frFR = "Mekgénieur Thermojoncteur", enUS = "Mekgineer Thermaplugg" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Détruisez/ralentissez les bombes et cliquez sur les boutons des piliers !",
                enUS = "Destroy or snare Walking Bombs and press the pillar buttons!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 8. Razorfen Kraul (47)
IM:RegisterInstance({
    id = "forever_razorfen_kraul",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 47,
    instanceType = "party",
    order = 80,
    name = {
        frFR = "Kraal de Tranchebauge",
        enUS = "Razorfen Kraul",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 3672,
            fallbackName = { frFR = "Toucher guérisseur", enUS = "Healing Touch" },
            caster = { frFR = "Geomancien / Chaman tête-de-mort", enUS = "Death's Head Geomancer / Warder" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin puissant des hurans et gardes près de Charlga.",
                enUS = "Strong heal cast by Quilboar shamans and warders.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 339,
            fallbackName = { frFR = "Sarments", enUS = "Entangling Roots" },
            caster = { frFR = "Charlga Trancheflanc", enUS = "Charlga Razorflank" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Immobilise et inflige des dégâts Nature (dissiper ou kicker).",
                enUS = "Roots and deals Nature damage (interrupt or dispel).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie sur les joueurs enracinés.",
                    enUS = "Healer: Magic dispel players caught in Entangling Roots.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136102,
            fallbackName = { frFR = "Totem de terre / Éclair", enUS = "Earthbind Totem / Lightning" },
            caster = { frFR = "Chaman tête-de-mort", enUS = "Death's Head Shaman" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Détruisez les totems de lien terrestre et contrôlez les fuyards.",
                enUS = "Destroy totems quickly and stop low-HP quilboar runners.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 9. Scarlet Monastery (189)
IM:RegisterInstance({
    id = "forever_scarlet_monastery",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 189,
    instanceType = "party",
    order = 90,
    name = {
        frFR = "Monastère écarlate",
        enUS = "Scarlet Monastery",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs (4 ailes)",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon (4 Wings)",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135955,
            fallbackName = { frFR = "Résurrection écarlate", enUS = "Scarlet Resurrection" },
            caster = { frFR = "Grand inquisiteur Blanchetête", enUS = "High Inquisitor Whitemane" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Blanchetête ressuscite Mograine après le Sommeil profond — préparez un kick sur ses soins !",
                enUS = "Whitemane resurrects Mograine after Deep Sleep — interrupt her follow-up heals!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins / Soins supérieurs", enUS = "Heal / Greater Heal" },
            caster = { frFR = "Aumônier écarlate / Blanchetête", enUS = "Scarlet Chaplain / Whitemane" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Priorité absolue dans la Cathédrale : les moines et Blanchetête soignent très fort.",
                enUS = "Top priority in Cathedral: Chaplains and Whitemane cast huge heals.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Explosion des arcanes / Trait de flammes", enUS = "Arcane Explosion / Flamestrike" },
            caster = { frFR = "Arcaniste Doan / Évocateur écarlate", enUS = "Arcanist Doan / Scarlet Evoker" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Détonation de Doan après son bouclier : couper dès la fin d'immunité ou s'éloigner.",
                enUS = "Doan's Detonation after his bubble — run behind pillars or interrupt his Polymorph.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose", enUS = "Polymorph" },
            caster = { frFR = "Arcaniste Doan / Magicien écarlate", enUS = "Arcanist Doan / Scarlet Wizard" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Transforme le tank ou le soigneur en mouton.",
                enUS = "Polymorphs the tank or healer.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie sur le joueur transformé.",
                    enUS = "Healer: Magic dispel the polymorphed ally.",
                },
            },
        },
    },
})

-- 10. Razorfen Downs (129)
IM:RegisterInstance({
    id = "forever_razorfen_downs",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 129,
    instanceType = "party",
    order = 100,
    name = {
        frFR = "Souilles de Tranchebauge",
        enUS = "Razorfen Downs",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 15245,
            fallbackName = { frFR = "Salve de traits de givre / Trait de l'ombre", enUS = "Frostbolt Volley / Shadow Bolt" },
            caster = { frFR = "Amnennar le Porte-froid / Nécromancien", enUS = "Amnennar the Coldbringer / Necromancer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Amnennar lance des traits de givre et invoque des goules de glace — kick constant.",
                enUS = "Amnennar spams Frostbolt and summons Frost Spectres — interrupt regularly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Invocation de squelettes", enUS = "Summon Skeletons" },
            caster = { frFR = "Nécromancien tête-de-mort", enUS = "Death's Head Necromancer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Empêcher l'invocation de renforts morts-vivants pendant les vagues.",
                enUS = "Stop undead summons during trash waves and escort.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Vague de soins / Trait de sang", enUS = "Heal / Blood Bolt" },
            caster = { frFR = "Acolyte tête-de-mort / Mordresh", enUS = "Death's Head Acolyte / Mordresh" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins et boules de feu autour de l'autel de Mordresh.",
                enUS = "Interrupt heals and Fire casts around Mordresh's fire pit.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 11. Uldaman (70)
IM:RegisterInstance({
    id = "forever_uldaman",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 70,
    instanceType = "party",
    order = 110,
    name = {
        frFR = "Uldaman",
        enUS = "Uldaman",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136089,
            fallbackName = { frFR = "Éveil des gardiens de pierre", enUS = "Awaken Earthen Guardians" },
            caster = { frFR = "Archaedas", enUS = "Archaedas" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Archaedas anime les statues de la salle : contrôlez/focus les adds et évitez les secousses.",
                enUS = "Archaedas animates room statues — focus/CC adds and manage ground tremors.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Choc de flammes / Chaîne d'éclairs", enUS = "Flamestrike / Chain Lightning" },
            caster = { frFR = "Invocateur ombrelame / Prophète trogg", enUS = "Shadowforge Conjurer / Stonevault Shaman" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE Feu/Nature très punitive dans les couloirs étroits.",
                enUS = "Punishing Fire/Nature AoE casts in narrow corridors.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins / Régénération", enUS = "Heal / Rejuvenation" },
            caster = { frFR = "Prêtre trogg / Nain ombrelame", enUS = "Stonevault Geomancer / Shadowforge" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins sur les packs de nains ombrelame.",
                enUS = "Interrupt heals on Shadowforge Dwarf packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 12. Zul'Farrak (209)
IM:RegisterInstance({
    id = "forever_zul_farrak",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 209,
    instanceType = "party",
    order = 120,
    name = {
        frFR = "Zul'Farrak",
        enUS = "Zul'Farrak",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Vague de soins / Totem guérisseur", enUS = "Healing Wave / Healing Ward" },
            caster = { frFR = "Féticheur furie-des-sables / Hydromancienne", enUS = "Sandfury Witch Doctor / Shadowpriest" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Détruire les totems de soins et kicker les prêtres des sables !",
                enUS = "Destroy Healing Wards and kick Sandfury Shadowpriests!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Maléfice (Hex)", enUS = "Hex" },
            caster = { frFR = "Féticheur furie-des-sables / Zum'rah", enUS = "Sandfury Witch Doctor / Witch Doctor Zum'rah" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Transforme le tank ou le soigneur en grenouille — dissipation Malédiction ou kick.",
                enUS = "Turns tank or healer into a frog — kick or Curse dispel immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez une dissipation Malédiction (Mage/Druide) si le tank est hex.",
                    enUS = "Healer: alert Mage/Druid to decurse if Hex lands on a key role.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Réveil des morts / Salve d'ombre", enUS = "Raise Dead / Shadow Bolt Volley" },
            caster = { frFR = "Sorcier-docteur Zum'rah / Nécromancien", enUS = "Witch Doctor Zum'rah / Necromancer" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper Zum'rah pour limiter les zombies et les salves sur l'escalier.",
                enUS = "Interrupt Zum'rah and event casters on the pyramid stairs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 13. Maraudon (349)
IM:RegisterInstance({
    id = "forever_maraudon",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 349,
    instanceType = "party",
    order = 130,
    name = {
        frFR = "Maraudon",
        enUS = "Maraudon",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136102,
            fallbackName = { frFR = "Chagrin de la terre / Repoussement", enUS = "Repulsive Gaze / Dust Field" },
            caster = { frFR = "Princesse Theradras", enUS = "Princess Theradras" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Theradras repousse et étourdit tout le groupe : éloignez-vous pendant son tourbillon.",
                enUS = "Theradras knocks back and stuns the party — run out during Dust Field.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : placez-vous dos au mur et reprenez vite l'aggro après Repulsive Gaze (wipe threat).",
                    enUS = "Tank: watch threat drops after Repulsive Gaze (fear/threat drop).",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Régénération / Toucher guérisseur", enUS = "Healing Touch / Rejuvenation" },
            caster = { frFR = "Gardienne de bosquet / Dryade corrompue", enUS = "Sister of Celebras / Dryad" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins des dryades et prêtresses centaures.",
                enUS = "Interrupt heals on Dryad and Centaur packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Nuage de poison / Éclair de terre", enUS = "Poison Cloud / Earth Shock" },
            caster = { frFR = "Noxxion / Primordius", enUS = "Noxxion / Landslide" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Gérer rapidement les adds de Noxxion et dissiper le poison.",
                enUS = "AoE Noxxion spawns fast and dispel party Poisons.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 14. The Temple of Atal'Hakkar (109)
IM:RegisterInstance({
    id = "forever_sunken_temple",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 109,
    instanceType = "party",
    order = 140,
    name = {
        frFR = "Le temple d'Atal'Hakkar",
        enUS = "The Temple of Atal'Hakkar",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 605,
            fallbackName = { frFR = "Contrôle mental / Sommeil", enUS = "Hex of Jammal'an / Sleep" },
            caster = { frFR = "Jammal'an le Prophète", enUS = "Jammal'an the Prophet" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Jammal'an charme un allié (Maléfice) et pose des Flamestrike — CC le joueur charmé et coupez ses casts.",
                enUS = "Jammal'an hexes/charms an ally and casts Flamestrike — CC charmed allies and interrupt!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dispersez les totems/flammes et attention au joueur transformé.",
                    enUS = "Healer: watch the charmed ally and dispel Shadow/Magic debuffs.",
                },
            },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Vague de soins / Totem guérisseur", enUS = "Healing Wave / Healing Ward" },
            caster = { frFR = "Prêtre des ombres Atal'ai / Ogom", enUS = "Atal'ai Witch Doctor / Ogom" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Focus Ogom le Misérable avant Jammal'an et détruisez les totems de soins.",
                enUS = "Focus Ogom before Jammal'an and kill Healing Wards immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Sommeil profond (Eranikus)", enUS = "Deep Slumber (Eranikus)" },
            caster = { frFR = "Ombre d'Eranikus", enUS = "Shade of Eranikus" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Eranikus endort le tank et fait un reset de menace ! Prévoir un off-tank ou kiting.",
                enUS = "Eranikus sleeps the tank and drops threat — keep an off-tank or stun ready.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

-- 15. Blackrock Depths (230)
IM:RegisterInstance({
    id = "forever_blackrock_depths",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 230,
    instanceType = "party",
    order = 150,
    name = {
        frFR = "Profondeurs de Rochenoire",
        enUS = "Blackrock Depths",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Guérison complète (Princesse)", enUS = "Greater Heal / Heal (Princess)" },
            caster = { frFR = "Princesse Moira Barbe-de-Bronze / Prêtre crépuscule", enUS = "Princess Moira Bronzebeard / Twilight Priest" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dans la salle du trône, assignez un kick dédié sur Moira pour éviter qu'elle remonte Dagran Thaurissan.",
                enUS = "Assign a dedicated interrupter on Moira so she doesn't heal Emperor Thaurissan!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Choc de flammes / Explosion des arcanes", enUS = "Flamestrike / Mind Blast" },
            caster = { frFR = "Magmus / Pyromancien de la Forge", enUS = "Magmus / Anvilrage Medic & Officer" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Couper les mages/soigneurs du Lyceum (salle des porteurs de torche) pour avancer vite.",
                enUS = "Interrupt Anvilrage Medics and Firecasters rapidly during the Lyceum gauntlet.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 15245,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadow Bolt Volley" },
            caster = { frFR = "Ambassadeur Cinglefouet / Sombrefer", enUS = "Ambassador Flamelash / Twilight Emissary" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Gros dégâts Ombre sur le groupe autour des coffres et du pont sombrefer.",
                enUS = "Heavy group Shadow burst near the vault and Shadowforge.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Mot de pouvoir : Bouclier / Soins", enUS = "Power Word: Shield / Heal" },
            caster = { frFR = "Médecin du Marteau-du-Crépuscule", enUS = "Anvilrage Medic" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soigneur très prioritaire dans les packs sombrefer.",
                enUS = "Priority healer mob in Anvilrage packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 16. Blackrock Spire — LBRS & UBRS (229)
IM:RegisterInstance({
    id = "forever_blackrock_spire",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 229,
    instanceType = "party",
    order = 160,
    name = {
        frFR = "Pic Rochenoire (Bas & Haut)",
        enUS = "Blackrock Spire (LBRS / UBRS)",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5–10 joueurs",
        enUS = "WoW Forever (1.60.1) — 5–10-Player Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Déflagration / Malédiction de Drakkisath", enUS = "Conflagration / Flamestrike" },
            caster = { frFR = "Général Drakkisath / Lanceur de flammes main-noire", enUS = "General Drakkisath / Blackhand Summoner" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "UBRS : kiter Drakkisath avec un Chasseur pour tuer les deux gardes avant de le tomber.",
                enUS = "UBRS: Hunter-kite Drakkisath while burning his two guards first.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : Conflagration étourdit et drop l'aggro — prévoir un off-tank ou CD.",
                    enUS = "Healer: Conflagration stuns the tank and drops threat — keep tank CDs ready.",
                },
            },
        },
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose", enUS = "Polymorph" },
            caster = { frFR = "Solakar / Invocateur Scarshield", enUS = "Scarshield Spellbinder / Spirestone Mystic" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Transforme le tank ou le soigneur en plein pack de la Roche Noire.",
                enUS = "Polymorphs tank or healer during heavy Blackrock pulls.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins supérieurs / Vague de soins", enUS = "Greater Heal / Healing Wave" },
            caster = { frFR = "Mère des couvées / Soigneur Main-Noire", enUS = "Spirestone Mystic / Blackhand Veteran" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin massif des orcs et ogres — couper en priorité.",
                enUS = "Large enemy heal on Spirestone/Blackhand packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Maléfice de la Mère / Peur", enUS = "Mother's Milk / Fear" },
            caster = { frFR = "Matriarche de sang / Nécrolyte", enUS = "Bloodaxe Evoker / Spirestone Warlord" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "LBRS : contrôlez les mobs fuyards pour éviter d'aggro les ponts inférieurs.",
                enUS = "LBRS: stun runners before they pull extra bridge packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 17. Dire Maul (429)
IM:RegisterInstance({
    id = "forever_dire_maul",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 429,
    instanceType = "party",
    order = 170,
    name = {
        frFR = "Hache-Tripes (Est / Ouest / Nord)",
        enUS = "Dire Maul (East / West / North)",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs (3 ailes)",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon (3 Wings)",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Sacrifice / Trait de l'ombre", enUS = "Sacrifice / Shadow Bolt" },
            caster = { frFR = "Alzzin le Modeleur / Immol'thar", enUS = "Alzzin the Wildshaper / Prince Tortheldrin" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Est : kick Alzzin en forme de satyre (Flétrissement). Ouest : tuer les 5 pylônes avant Immol'thar.",
                enUS = "East: kick Alzzin's Wither/Wild Regeneration. West: kill all 5 pylons before Immol'thar.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins / Régénération", enUS = "Healing Touch / Rejuvenation" },
            caster = { frFR = "Satyre corrompu / Cho'Rush l'Observateur", enUS = "Cho'Rush the Observer / Wildspawn" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Tribute Nord : en forme prêtre, Cho'Rush soigne le Roi Gordok ! Kick dédié obligatoire.",
                enUS = "North Tribute: Priest-form Cho'Rush heals King Gordok — keep a dedicated kicker!",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Horion des arcanes / Explosion", enUS = "Arcane Explosion / Polymorph" },
            caster = { frFR = "Magistère Kalendris / Bien-né", enUS = "Magister Kalendris / Shen'dralar" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper les invocateurs Bien-nés (Hache-Tripes Ouest) et contrôler les fuyards satyres.",
                enUS = "Interrupt Highborne casters (West) and stun fleeing Satyrs (East).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 18. Scholomance (289)
IM:RegisterInstance({
    id = "forever_scholomance",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 289,
    instanceType = "party",
    order = 180,
    name = {
        frFR = "Scholomance",
        enUS = "Scholomance",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 15245,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadow Bolt Volley" },
            caster = { frFR = "Occultiste de la Scholomance", enUS = "Scholomance Occultist" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gros dégâts de groupe ; enchaînement mortel sur multi-pull.",
                enUS = "Heavy party Shadow AoE; lethal when multiple casters overlap.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pic AoE brutal sur tout le groupe si plusieurs occultistes castent.",
                    enUS = "Healer: brutal party AoE spike if multiple occultists cast together.",
                },
            },
        },
        {
            spellID = 5782,
            fallbackName = { frFR = "Peur", enUS = "Fear" },
            caster = { frFR = "Nécromancien de la Scholomance", enUS = "Scholomance Necromancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Risque d'aggro des salles voisines — kick prioritaire.",
                enUS = "Can pull adjacent rooms — top interrupt priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : gardez une dissipation Magie / Gardien de peur prête.",
                    enUS = "Healer: keep Magic dispel / Fear Ward ready.",
                },
            },
        },
        {
            spellID = 19775,
            fallbackName = { frFR = "Guérison des ténèbres", enUS = "Dark Mending" },
            caster = { frFR = "Acolyte de la Scholomance", enUS = "Scholomance Acolyte" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin rapide à interrompre en priorité sur les packs.",
                enUS = "Fast enemy heal to interrupt during trash pulls.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 17173,
            fallbackName = { frFR = "Armure d'os", enUS = "Bone Armor" },
            caster = { frFR = "Occultiste de la Scholomance", enUS = "Scholomance Occultist" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Bouclier absorbant pénible (ou à dissiper).",
                enUS = "Absorb shield buff (interrupt or dispel).",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : à purger (Chaman/Prêtre) s'il passe.",
                    enUS = "Healer: purge off (Shaman/Priest) if cast finishes.",
                },
            },
        },
        {
            spellID = 689,
            fallbackName = { frFR = "Drain de vie", enUS = "Drain Life" },
            caster = { frFR = "Adepte de la Scholomance", enUS = "Scholomance Adept" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Canalisation qui régénère le mob — couper au stun/bump.",
                enUS = "Channeled life drain — break with stun or knockback.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

-- 19. Stratholme (329)
IM:RegisterInstance({
    id = "forever_stratholme",
    flavor = IM.FLAVOR.FOREVER,
    expansion = IM.EXPANSION.CLASSIC,
    instanceID = 329,
    instanceType = "party",
    order = 190,
    name = {
        frFR = "Stratholme",
        enUS = "Stratholme",
    },
    subtitle = {
        frFR = "WoW Forever (1.60.1) — Donjon 5 joueurs",
        enUS = "WoW Forever (1.60.1) — 5-Player Dungeon",
    },
    interrupts = {
        {
            spellID = 605,
            fallbackName = { frFR = "Domination mentale", enUS = "Dominate Mind" },
            caster = { frFR = "Baronne Anastari", enUS = "Baroness Anastari" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Contrôle mental d'un joueur — garder un kick ou stun prêt.",
                enUS = "Mind controls a player — keep a kick or stun ready.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : si un DPS est charmé, préparez une dissipation/contrôle défensif.",
                    enUS = "Healer: if an ally is charmed, prepare defensive utility/dispel.",
                },
            },
        },
        {
            spellID = 16567,
            fallbackName = { frFR = "Plaindre de banshee", enUS = "Banshee Wail" },
            caster = { frFR = "Baronne Anastari / Banshee hurlante", enUS = "Baroness Anastari / Shrieking Banshee" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Silence de zone / dégâts Ombre — priorité absolue.",
                enUS = "AoE silence / Shadow burst — top priority interrupt.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : silence de zone très dangereux — restez à distance max si non kické.",
                    enUS = "Healer: dangerous AoE silence — stay at max range if unkickable.",
                },
            },
        },
        {
            spellID = 15245,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadow Bolt Volley" },
            caster = { frFR = "Lanceur d'ombre thuzadin", enUS = "Thuzadin Shadowcaster" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE Ombre lourde sur tout le groupe.",
                enUS = "Heavy group-wide Shadow AoE.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : gros dégâts de groupe instantanés si l'incantation aboutit.",
                    enUS = "Healer: heavy group-wide burst if cast finishes.",
                },
            },
        },
        {
            spellID = 5782,
            fallbackName = { frFR = "Peur", enUS = "Fear" },
            caster = { frFR = "Nécromancien cramoisi", enUS = "Crimson Necromancer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Risque d'aggro massif dans les rues étroites.",
                enUS = "High risk of pulling nearby packs in tight streets.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie immédiate sur le joueur apeuré.",
                    enUS = "Healer: immediate Magic dispel on the feared ally.",
                },
            },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins", enUS = "Heal" },
            caster = { frFR = "Prêtre cramoisi", enUS = "Crimson Priest" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin ennemi sur les packs de la croisade écarlate.",
                enUS = "Enemy heal on Scarlet Crusade packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})
