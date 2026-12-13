local _, IM = ...

IM:RegisterInstance({
    id = "retail_ruby_life_pools",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2521,
    instanceType = "party",
    order = 10,
    name = {
        frFR = "Bassins de l'Essence rubis",
        enUS = "Ruby Life Pools",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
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
                frFR = "Énormes dégâts de feu sur le groupe + soin si non interrompu.",
                enUS = "Heavy party fire damage + heal if not interrupted.",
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
            spellID = 373972,
            fallbackName = { frFR = "Brasier de gloire", enUS = "Blaze of Glory" },
            caster = { frFR = "Danse-flamme primaliste", enUS = "Primalist Flamedancer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Canalisation explosive : stun ou repousser dès le début.",
                enUS = "Explosive channel: stun or knockback immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dégâts AoE continus tant que le mob n'est pas contrôlé.",
                    enUS = "Healer: continuous AoE ticks until the mob is stopped.",
                },
            },
        },
        {
            spellID = 372743,
            fallbackName = { frFR = "Bouclier de glace", enUS = "Ice Shield" },
            caster = { frFR = "Tisse-givre givréclair", enUS = "Flashfrost Chillweaver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Bouclier absorbant pénible (ou à purger s'il passe).",
                enUS = "Large absorb shield (or purge if the cast finishes).",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : à purger (Chaman/Prêtre) si le bouclier passe.",
                    enUS = "Healer: purge off (Shaman/Priest) if the shield finishes.",
                },
            },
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
                enUS = "High repeated single-target damage on random players.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 372696,
            fallbackName = { frFR = "Déflagration excavatrice", enUS = "Excavating Blast" },
            caster = { frFR = "Mastodonte primal", enUS = "Primal Juggernaut" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Arrêter avec un contrôle pour éviter l'AoE au sol.",
                enUS = "Stop with CC to prevent ground AoE burst.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_temple_of_sethraliss",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 1877,
    instanceType = "party",
    order = 20,
    name = {
        frFR = "Temple de Sephraliss",
        enUS = "Temple of Sethraliss",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = 268008,
            fallbackName = { frFR = "Charme de serpent", enUS = "Snake Charm" },
            caster = { frFR = "Soigneur sans-foi", enUS = "Faithless Tender" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Contrôle mental / étourdissement long sur un allié.",
                enUS = "Long incapacitate / charm on an ally — must kick.",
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
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Buff cumulable (+50 % dégâts) qui rend le pack mortel.",
                enUS = "Stacking +50% damage buff; kick or purge quickly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : gros dégâts reçus si les charges s'accumulent — kick ou CD défensif.",
                    enUS = "Tank: heavy tank damage as stacks build — kick or use a defensive.",
                },
                HEALER = {
                    frFR = "Soigneur : purgez le buff si le kick manque pour éviter le burst sur le tank.",
                    enUS = "Healer: purge the buff if missed to prevent heavy tank spikes.",
                },
            },
        },
        {
            spellID = 272659,
            fallbackName = { frFR = "Écailles électrifiées", enUS = "Electrified Scales" },
            caster = { frFR = "Chevaucheur de krolusk écailleux", enUS = "Scaled Krolusk Rider" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Renvoie des dégâts Nature aux attaquants si actif.",
                enUS = "Reflects Nature damage back to attackers if completed.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 272657,
            fallbackName = { frFR = "Salve", enUS = "Volley" },
            caster = { frFR = "Tireur balafré par le sable", enUS = "Sandswept Marksman" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Cône de tir continu — stopper au stun/bump.",
                enUS = "Channeled cone barrage — interrupt with a stop.",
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
                frFR = "Dot poison cumulable très douloureux sur le groupe.",
                enUS = "Heavy poison DoT pressure on the party.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : poison cumulable lourd — préparez une dissipation Poison.",
                    enUS = "Healer: heavy stacking poison — keep Poison dispel ready.",
                },
            },
        },
    },
})

IM:RegisterInstance({
    id = "retail_kings_rest",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 1762,
    instanceType = "party",
    order = 30,
    name = {
        frFR = "Repos des rois",
        enUS = "King's Rest",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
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
                frFR = "Charme un joueur pendant le Conseil — kick immédiat.",
                enUS = "Charms a player during Council — immediate kick.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : alerte sur le joueur ciblé si le kick est raté.",
                    enUS = "Healer: watch the targeted ally closely if missed.",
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
                frFR = "Transforme un allié (souvent le heal ou le tank).",
                enUS = "Hexes a party member (often healer or tank).",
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
            spellID = 267899,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadow Bolt Volley" },
            caster = { frFR = "Féticheur ombre-né", enUS = "Shadowborne Witch Doctor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE Ombre massive sur tout le groupe.",
                enUS = "Massive group-wide Shadow AoE burst.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : très gros pic de dégâts de groupe si l'incantation passe.",
                    enUS = "Healer: huge group-wide damage spike if cast goes off.",
                },
            },
        },
        {
            spellID = 270901,
            fallbackName = { frFR = "Guérison impie", enUS = "Unholy Mending" },
            caster = { frFR = "Féticheur spectral", enUS = "Spectral Witch Doctor" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Gros soin ennemi sur les packs de fin de donjon.",
                enUS = "Large enemy heal on late-dungeon packs.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 270507,
            fallbackName = { frFR = "Barrage de poison", enUS = "Poison Barrage" },
            caster = { frFR = "Prêtre maléfique spectral", enUS = "Spectral Hex Priest" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Canalisation toxique — couper via stun ou bump.",
                enUS = "Toxic channel — break with stun or knockback.",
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

IM:RegisterInstance({
    id = "retail_altar_of_fangs",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2993,
    instanceType = "party",
    order = 40,
    name = {
        frFR = "Autel des crochets",
        enUS = "Altar of Fangs",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = 1294557,
            fallbackName = { frFR = "Sifflement perçant", enUS = "Piercing Hiss" },
            caster = { frFR = "Serpent primal", enUS = "Primal Serpent" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dégâts physiques ignorant l'armure + lourde réduction de Hâte du groupe.",
                enUS = "Armor-ignoring physical burst + severe party Haste reduction.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : réduction de Hâte pénalisante sur vos incantations si le kick rate.",
                    enUS = "Healer: severe Haste debuff slows your casts if missed.",
                },
            },
        },
        {
            spellID = 1310974,
            fallbackName = { frFR = "Atrophie toxique", enUS = "Toxic Atrophy" },
            caster = { frFR = "L'Anneau grouillant", enUS = "The Writhing Coil" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Affaiblissement AoE réduisant les dégâts et la vitesse — rotation de kicks stricte.",
                enUS = "AoE debuff sapping damage and speed — assign strict kick rotation.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pression de dégâts et ralentissement de groupe si un cast passe.",
                    enUS = "Healer: group damage pressure and slow if a cast gets through.",
                },
            },
        },
        {
            spellID = 1294197,
            fallbackName = { frFR = "Toxine expérimentale", enUS = "Experimental Toxin" },
            caster = { frFR = "Trash de Zul'jan", enUS = "Zul'jan Trash" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "AoE toxique pénible — stopper par contrôle ou esquiver les zones.",
                enUS = "Dangerous toxic AoE — stop with CC or clear ground zones.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez un soin de zone ou une dissipation Poison si touché.",
                    enUS = "Healer: prepare AoE healing or Poison dispel if allies get hit.",
                },
            },
        },
        {
            spellID = 1294859,
            fallbackName = { frFR = "Cliquetis", enUS = "Rattle" },
            caster = { frFR = "Trash de l'Anneau grouillant", enUS = "Writhing Coil Trash" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Couper via stun ou repoussement pour limiter la pression sur le pack.",
                enUS = "Interrupt with stun or knockback to reduce pack pressure.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_the_blinding_vale",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2859,
    instanceType = "party",
    order = 50,
    name = {
        frFR = "Val Aveuglant",
        enUS = "The Blinding Vale",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = 1301834,
            fallbackName = { frFR = "Salve d'éclairs de Lumière", enUS = "Light Bolt Volley" },
            caster = { frFR = "Semeur de sorts radieux", enUS = "Radiant Spellsower" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Énorme AoE Sacré sur tout le groupe — kick obligatoire à chaque incantation.",
                enUS = "Heavy party-wide Holy AoE — mandatory interrupt on every cast.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pic de dégâts sur tout le groupe si la salve n'est pas coupée.",
                    enUS = "Healer: massive group-wide spike if the volley goes off.",
                },
            },
        },
        {
            spellID = 1235752,
            fallbackName = { frFR = "Prolifération lumiflorale", enUS = "Lightbloom Overgrowth" },
            caster = { frFR = "Fleur de lumière", enUS = "Lightblossom" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Prolifération AoE dangereuse — contrôler ou focaliser la fleur rapidement.",
                enUS = "Dangerous AoE overgrowth — CC or burn the Lightblossom quickly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dégâts Nature/Sacré soutenus tant que la zone reste active.",
                    enUS = "Healer: sustained party damage while overgrowth remains active.",
                },
            },
        },
        {
            spellID = 1238076,
            fallbackName = { frFR = "Lame-épine", enUS = "Thornblade" },
            caster = { frFR = "Traqueur des sous-bois", enUS = "Underbrush Stalker" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Applique un saignement sévère — contrôler le mob pour réduire l'application.",
                enUS = "Applies a heavy Bleed — control the mob to limit stacks.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : saignement lourd à soigner (ou dissiper si Évocateur/Paladin).",
                    enUS = "Healer: heavy Bleed pressure (cleanse if Evoker/Paladin).",
                },
            },
        },
        {
            spellID = 1236731,
            fallbackName = { frFR = "Rugissement d'appel d'épines", enUS = "Thorncaller Roar" },
            caster = { frFR = "Ikuzz le Chasse-lumière", enUS = "Ikuzz the Light Hunter" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Gros rugissement AoE sur le groupe — prévoir un CD défensif sous Frénésie.",
                enUS = "Heavy group AoE roar — use defensives during Frenzy.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : placez Ikuzz sur les racines pour libérer les alliés et gardez un CD.",
                    enUS = "Tank: cleave Ikuzz over rooted allies and hold a defensive.",
                },
                HEALER = {
                    frFR = "Soigneur : préparez un CD de soin de groupe pour le rugissement à <50 % PV.",
                    enUS = "Healer: hold a group healing CD for roars below 50% HP.",
                },
            },
        },
        {
            spellID = 1239919,
            fallbackName = { frFR = "Rayons de feu sacré", enUS = "Lightfire Beams" },
            caster = { frFR = "Garde-lumière Ruia", enUS = "Lightwarden Ruia" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Rayons AoE évitables — s'écarter des trajectoires et soigner les cibles touchées.",
                enUS = "Avoidable AoE beams — spread out and dodge beam paths.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_murder_row",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2813,
    instanceType = "party",
    order = 60,
    name = {
        frFR = "Allée du meurtre",
        enUS = "Murder Row",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = 1201554,
            fallbackName = { frFR = "Séduction", enUS = "Seduction" },
            caster = { frFR = "Sayaad séductrice", enUS = "Seductive Sayaad" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Charme un allié — kick ou contrôle immédiat.",
                enUS = "Charms an ally — interrupt or CC immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie immédiate si l'incantation aboutit.",
                    enUS = "Healer: immediate Magic dispel if the cast completes.",
                },
            },
        },
        {
            spellID = 1264110,
            fallbackName = { frFR = "Gangretempête", enUS = "Felstorm" },
            caster = { frFR = "Kystia Cœur-de-mana (Images)", enUS = "Kystia Manaheart (Images)" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Les images canalisent une AoE Feu chaque seconde — stun/kick/contrôle immédiat.",
                enUS = "Mirror Images pulse Fire AoE every second — stun/interrupt at once.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dégâts continus sur tout le groupe tant que les images canalisent.",
                    enUS = "Healer: heavy ticking party AoE until images are interrupted.",
                },
            },
        },
        {
            spellID = 1214922,
            fallbackName = { frFR = "Rage gangrenée", enUS = "Fel Rage" },
            caster = { frFR = "Écorcheur garde-courroux", enUS = "Wrathguard Flayer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Enrage dangereux — interrompre ou apaiser (Druide/Chasseur/Évocateur).",
                enUS = "Dangerous Enrage — interrupt or Soothe immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : gros pic de dégâts physiques si le mob reste enragé.",
                    enUS = "Tank: heavy physical spike while enraged — use mitigation.",
                },
                HEALER = {
                    frFR = "Soigneur : apaisez si vous avez l'utilitaire, sinon surveillez le tank.",
                    enUS = "Healer: soothe if able, otherwise watch for tank spikes.",
                },
            },
        },
        {
            spellID = 1217973,
            fallbackName = { frFR = "Malédiction funeste", enUS = "Curse of Doom" },
            caster = { frFR = "Démoniste corrompu", enUS = "Corrupted Warlock" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Lourde malédiction à couper ou dissiper rapidement.",
                enUS = "Heavy Curse to interrupt or decurse quickly.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Malédiction prioritaire dès qu'elle est appliquée.",
                    enUS = "Healer: priority Curse dispel as soon as it lands.",
                },
            },
        },
        {
            spellID = 1229433,
            fallbackName = { frFR = "Folie gangrenée", enUS = "Fel Crazed" },
            caster = { frFR = "Mage félon", enUS = "Felonious Mage" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler ou focus le mage pour stopper ses salves gangrenées.",
                enUS = "CC or focus the mage to stop boosted fel casts.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_voidscar_arena",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2923,
    instanceType = "party",
    order = 70,
    name = {
        frFR = "Arène de la Cicatrice du Vide",
        enUS = "Voidscar Arena",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = 1299938,
            fallbackName = { frFR = "Salve de traits de l'ombre", enUS = "Shadowbolt Volley" },
            caster = { frFR = "Mage touché par le Vide", enUS = "Voidtouched Magi" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE Ombre lourde sur tout le groupe — kick prioritaire.",
                enUS = "Heavy party-wide Shadow AoE — top interrupt priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pic de dégâts sur tout le groupe si la salve passe.",
                    enUS = "Healer: party-wide Shadow burst if left uninterrupted.",
                },
            },
        },
        {
            spellID = 1252406,
            fallbackName = { frFR = "Rugissement d'effroi", enUS = "Dreadbellow" },
            caster = { frFR = "Brutaliseur dévorant", enUS = "Devouring Brutalizer" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rugissement AoE très dangereux sur les packs finaux — contrôler sans délai.",
                enUS = "Dangerous AoE bellow on final trash — stop with CC immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : gros dégâts AoE + peur potentielle si non stoppé.",
                    enUS = "Healer: heavy AoE damage and disruption if not stopped.",
                },
            },
        },
        {
            spellID = 1250695,
            fallbackName = { frFR = "Aura insidieuse", enUS = "Insidious Aura" },
            caster = { frFR = "Chitigoth", enUS = "Chitigoth" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Aura AoE pénible sur le pack — interrompre/contrôler ou burst la cible.",
                enUS = "Punishing AoE aura — disrupt with CC or focus target down.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 1249238,
            fallbackName = { frFR = "Crachat de feu", enUS = "Fire Spit" },
            caster = { frFR = "Drakônide enlevé", enUS = "Abducted Drakonid" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Dégâts Feu AoE + effet Magie sur les joueurs touchés.",
                enUS = "Fire AoE hit + Magic effect on struck players.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie disponible si un allié subit le DoT.",
                    enUS = "Healer: Magic dispel ready if an ally takes the DoT.",
                },
            },
        },
        {
            spellID = 1251319,
            fallbackName = { frFR = "Sauvagerie", enUS = "Savagery" },
            caster = { frFR = "Tourmenteur vicieux", enUS = "Vicious Harrower" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Applique un saignement brutal — kiter ou contrôler lors des gros pulls.",
                enUS = "Applies a brutal Bleed — CC or kite during large pulls.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : fort saignement cumulable — prévoyez un CD défensif ou du contrôle.",
                    enUS = "Tank: heavy stacking Bleed — use a defensive or CC.",
                },
                HEALER = {
                    frFR = "Soigneur : saignement lourd sur le tank (ou purge saignement si possible).",
                    enUS = "Healer: heavy tank Bleed pressure (cleanse if available).",
                },
            },
        },
    },
})

IM:RegisterInstance({
    id = "retail_den_of_nalorakk",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2825,
    instanceType = "party",
    order = 80,
    name = {
        frFR = "Antre de Nalorakk",
        enUS = "Den of Nalorakk",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Donjon Mythique+",
        enUS = "Midnight Season 2 — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = 1247030,
            fallbackName = { frFR = "Salve de lances empoisonnées", enUS = "Poison Spear Volley" },
            caster = { frFR = "Trash de Nalorakk", enUS = "Nalorakk Trash" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Salve AoE empoisonnée sur le groupe — couper ou contrôler en priorité.",
                enUS = "Group-wide poisoned spear volley — top kick/stop priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Poison + soin de zone si la salve passe.",
                    enUS = "Healer: Poison dispel + AoE healing if the volley completes.",
                },
            },
        },
        {
            spellID = 1239860,
            fallbackName = { frFR = "Déferlante cryogénique", enUS = "Cryo Surge" },
            caster = { frFR = "Revenant glacial", enUS = "Glacial Revenant" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gros dégâts Givre + débuff Magie qui cleave — s'écarter et couper.",
                enUS = "Heavy Frost hit + cleaving Magic debuff — spread and interrupt.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie rapide et attention aux dégâts de zone.",
                    enUS = "Healer: quick Magic dispel and watch for cleave damage.",
                },
            },
        },
        {
            spellID = 1238801,
            fallbackName = { frFR = "Faim insatiable", enUS = "Insatiable Hunger" },
            caster = { frFR = "Trash du Magotier", enUS = "Hoardmonger Trash" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Malédiction gênante sur les joueurs — couper ou décurser rapidement.",
                enUS = "Punishing Curse on players — interrupt or decurse promptly.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Malédiction dès l'application.",
                    enUS = "Healer: Curse dispel immediately on application.",
                },
            },
        },
    },
})

-- ============================================================================
-- Raids Midnight (Saison 1, Patchs intermédiaires & Saison 2)
-- ============================================================================

IM:RegisterInstance({
    id = "retail_raid_unbinding_kithix",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 3095,
    instanceType = "raid",
    order = 110,
    name = {
        frFR = "Le Déliement de Kith'ix",
        enUS = "The Unbinding of Kith'ix",
    },
    subtitle = {
        frFR = "Midnight (12.1.5) — Raid (1 boss)",
        enUS = "Midnight (12.1.5) — Raid (1 Boss)",
    },
    interrupts = {
        {
            spellID = 1286922,
            fallbackName = { frFR = "Tombée de la nuit", enUS = "Nightfall" },
            caster = { frFR = "Tisse-Vide", enUS = "Voidweaver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gros dégâts Ombre de raid + débuff cumulable — couper et focus les Tisse-Vide.",
                enUS = "Heavy raid-wide Shadow damage + stacking debuff — kick and burn Voidweavers.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : les charges de Tombée de la nuit augmentent vite les dégâts sur le raid.",
                    enUS = "Healer: Nightfall stacks rapidly amplify raid damage if missed.",
                },
            },
        },
        {
            spellID = 1303165,
            fallbackName = { frFR = "Ténèbres suffocantes", enUS = "Suffocating Darkness" },
            caster = { frFR = "Kith'ix", enUS = "Kith'ix" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Intermission à 100 d'énergie : tout le raid dans la barrière de Dame Liadrin.",
                enUS = "100-energy intermission: entire raid must stack inside Lady Liadrin's barrier.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez les CD de soins de raid pendant la fermeture de la zone.",
                    enUS = "Healer: sequence raid healing CDs as the darkness closes in.",
                },
            },
        },
        {
            spellID = 1305876,
            fallbackName = { frFR = "Éclipse octuple", enUS = "Eightfold Eclipse" },
            caster = { frFR = "Kith'ix", enUS = "Kith'ix" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Phase burn à 25 % PV : furie sanguinaire et exécution avant la 8e éclipse.",
                enUS = "25% HP burn phase: Bloodlust and burn before the 8th eclipse.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dégâts de raid croissants sur toute la fin de combat.",
                    enUS = "Healer: escalating raid-wide damage throughout the final burn.",
                },
            },
        },
        {
            spellID = 1303261,
            fallbackName = { frFR = "Frénésie sombre", enUS = "Dark Frenzy" },
            caster = { frFR = "Adds aqir", enUS = "Aqir Adds" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Contrôler et achever les adds aqir avant l'intermission pour éviter leur enrage.",
                enUS = "CC and finish aqir adds before intermission to avoid frenzy overlap.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 1301668,
            fallbackName = { frFR = "Essaim du Vide", enUS = "Voidswarm" },
            caster = { frFR = "Kith'ix", enUS = "Kith'ix" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Regrouper et contrôler les vagues d'adds (stuns, grips, vortex).",
                enUS = "Group and control incoming add waves (stuns, grips, vortex).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_raid_venomous_abyss",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 3004,
    instanceType = "raid",
    order = 120,
    name = {
        frFR = "L'abîme Venimeux",
        enUS = "The Venomous Abyss",
    },
    subtitle = {
        frFR = "Midnight Saison 2 — Raid (8 boss)",
        enUS = "Midnight Season 2 — Raid (8 Bosses)",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = "Interface\\Icons\\Spell_Shadow_PsychicScream",
            fallbackName = { frFR = "Cri d'angoisse", enUS = "Anguished Cry" },
            caster = { frFR = "Écaille-funeste affaibli (Ula'tek)", enUS = "Weakened Doomscale (Ula'tek)" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rotation de kicks stricte sur les adds — coup critique sur le raid si manqué.",
                enUS = "Strict kick rotation on adds — devastating raid pressure if missed.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pic AoE critique sur le raid si une rotation de kick échoue.",
                    enUS = "Healer: critical raid-wide spike if an interrupt rotation fails.",
                },
            },
        },
        {
            spellID = 1286835,
            fallbackName = { frFR = "Vapeurs nécrotiques", enUS = "Necrotic Vapors" },
            caster = { frFR = "Ula'tek", enUS = "Ula'tek" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Vapeurs AoE évitables — placer hors du groupe et sortir immédiatement des zones.",
                enUS = "Avoidable AoE vapors — position carefully and move out immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : surveillez les joueurs pris dans les vapeurs pendant les transitions.",
                    enUS = "Healer: watch players clipped by vapors during phase transitions.",
                },
            },
        },
        {
            spellID = 1284258,
            fallbackName = { frFR = "Contamination", enUS = "Contaminate" },
            caster = { frFR = "Sentinelles ensevelies", enUS = "Entombed Sentinels" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Effet toxique gênant à interrompre ou gérer proprement sur les Sentinelles.",
                enUS = "Toxic Sentinel mechanic to interrupt or handle cleanly.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : surveillez les cibles affectées pour éviter les chevauchements.",
                    enUS = "Healer: monitor affected targets to prevent overlapping damage.",
                },
            },
        },
        {
            spellID = 1284209,
            fallbackName = { frFR = "Venin vivant", enUS = "Living Venom" },
            caster = { frFR = "Sentinelles ensevelies", enUS = "Entombed Sentinels" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Zones venimeuses AoE à esquiver et contrôler autour des Sentinelles.",
                enUS = "Avoidable AoE venom zones around the Entombed Sentinels.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 1284210,
            fallbackName = { frFR = "Venin de sang", enUS = "Blood Venom" },
            caster = { frFR = "Sentinelles ensevelies", enUS = "Entombed Sentinels" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Éviter les flaques de venin de sang et libérer l'espace de la salle.",
                enUS = "Stay clear of Blood Venom pools and keep room space clean.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_raid_sporefall",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 1592,
    instanceType = "raid",
    order = 130,
    name = {
        frFR = "Chute-des-Spores",
        enUS = "Sporefall",
    },
    subtitle = {
        frFR = "Midnight (12.0.7) — Raid (1 boss)",
        enUS = "Midnight (12.0.7) — Raid (1 Boss)",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = "Interface\\Icons\\Spell_Nature_CorrosiveBreath",
            fallbackName = { frFR = "Éclatement empoisonné", enUS = "Poison Burst" },
            caster = { frFR = "Chapeau-spore (Rotmire)", enUS = "Sporecap (Rotmire)" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Incanté toutes les ~8 s par les Chapeau-spore — kicks distants dédiés obligatoires.",
                enUS = "Cast every ~8s by Sporecaps — dedicated ranged kicks mandatory.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : chaque cast non coupé ajoute un DoT Nature cumulable sur le raid.",
                    enUS = "Healer: each missed kick adds a stacking Nature DoT across the raid.",
                },
            },
        },
        {
            spellID = 1222684,
            fallbackName = { frFR = "Pollinisation croisée", enUS = "Cross-Fertilization" },
            caster = { frFR = "Rotmire", enUS = "Rotmire" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Séparer les cadavres de Champignons à >10 m en Mythique pour éviter le wipe.",
                enUS = "Keep Shroomling and Fungling corpses >10 yds apart on Mythic to prevent wipe.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : éloignez le boss et les adds des autres cadavres fongiques.",
                    enUS = "Tank: keep boss and adds well away from other fungal corpses.",
                },
            },
        },
        {
            spellID = 1221622,
            fallbackName = { frFR = "Éveil des champignons", enUS = "Awaken Fungi" },
            caster = { frFR = "Rotmire", enUS = "Rotmire" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Fait apparaître les adds et Chapeau-spore — contrôler et placer les adds proprement.",
                enUS = "Spawns adds and Sporecaps — control and position adds cleanly.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_raid_voidspire",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2912,
    instanceType = "raid",
    order = 140,
    name = {
        frFR = "La flèche du Vide",
        enUS = "The Voidspire",
    },
    subtitle = {
        frFR = "Midnight Saison 1 — Raid (6 boss)",
        enUS = "Midnight Season 1 — Raid (6 Bosses)",
    },
    interrupts = {
        {
            spellID = 1245302,
            fallbackName = { frFR = "Hurlement du Vide", enUS = "Void Howl" },
            caster = { frFR = "Vaelgor et Ezzorak", enUS = "Vaelgor & Ezzorak" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gros hurlement du Vide — coordonner kicks/défensifs sur le duo draconique.",
                enUS = "Heavy Void Howl — coordinate kicks/defensives on the dragon duo.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez un CD de soin de raid lors des hurlements.",
                    enUS = "Healer: prepare a raid healing cooldown for Void Howl windows.",
                },
            },
        },
        {
            spellID = 1249251,
            fallbackName = { frFR = "Bouleversement ténébreux", enUS = "Dark Upheaval" },
            caster = { frFR = "Imperator Averzian", enUS = "Imperator Averzian" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Onde de choc ténébreuse majeure — contrôler les adds et utiliser les défensifs.",
                enUS = "Major shadow upheaval — control adds and pop defensive cooldowns.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : pic de dégâts sur le raid couplé aux déplacements.",
                    enUS = "Healer: heavy raid damage spike paired with movement.",
                },
            },
        },
        {
            spellID = 1244419,
            fallbackName = { frFR = "Impulsion écrasante", enUS = "Overpowering Pulse" },
            caster = { frFR = "Vorasius", enUS = "Vorasius" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Impulsion AoE puissante — s'écarter des zones et stabiliser le raid.",
                enUS = "Heavy AoE pulse — clear danger zones and stabilize the raid.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : remontée rapide du raid après l'impulsion.",
                    enUS = "Healer: top the raid quickly right after Overpowering Pulse.",
                },
            },
        },
    },
})

IM:RegisterInstance({
    id = "retail_raid_march_queldanas",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2913,
    instanceType = "raid",
    order = 150,
    name = {
        frFR = "Marche sur Quel'Danas",
        enUS = "March on Quel'Danas",
    },
    subtitle = {
        frFR = "Midnight Saison 1 — Raid (2 boss)",
        enUS = "Midnight Season 1 — Raid (2 Bosses)",
    },
    interrupts = {
        {
            spellID = 1287445,
            fallbackName = { frFR = "Ciel et enfer", enUS = "Heaven & Hell" },
            caster = { frFR = "Chute de Minuit", enUS = "Midnight Falls" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Phase 4 (Réintégration) — respecter strictement l'alignement Lumière / Vide.",
                enUS = "Stage 4 (Reintegration) — strictly respect Light / Void alignment.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dégâts de raid massifs pendant Ciel et enfer — gardez vos gros CD.",
                    enUS = "Healer: massive raid damage during Heaven & Hell — hold major CDs.",
                },
            },
        },
        {
            spellID = 1281123,
            fallbackName = { frFR = "Fusion noire", enUS = "Dark Meltdown" },
            caster = { frFR = "Chute de Minuit", enUS = "Midnight Falls" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Phase 2 (Réacteur sombre) — gérer les orbes/adds et utiliser les défensifs.",
                enUS = "Stage 2 (The Dark Reactor) — manage orbs/adds and use defensives.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : forte pression constante sur le raid pendant le réacteur.",
                    enUS = "Healer: heavy sustained raid pressure during reactor phase.",
                },
            },
        },
        {
            spellID = 1282425,
            fallbackName = { frFR = "Moisson du cœur", enUS = "Core Harvest" },
            caster = { frFR = "Chute de Minuit", enUS = "Midnight Falls" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Mécanique du Réacteur sombre — interrompre ou stopper les casts prioritaires selon la couleur.",
                enUS = "Dark Reactor mechanic — interrupt/stop priority casts matching your color.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 1276173,
            fallbackName = { frFR = "Rupture", enUS = "Severance" },
            caster = { frFR = "Chute de Minuit", enUS = "Midnight Falls" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Phase 3 — surveiller les coups critiques sur le tank et le positionnement.",
                enUS = "Stage 3 — watch tank hits and positioning closely.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : mitigez Rupture avec un CD actif ou échangez selon les charges.",
                    enUS = "Tank: mitigate Severance with active mitigation or swap as needed.",
                },
            },
        },
    },
})

IM:RegisterInstance({
    id = "retail_raid_dreamrift",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2939,
    instanceType = "raid",
    order = 160,
    name = {
        frFR = "Faille du Rêve",
        enUS = "The Dreamrift",
    },
    subtitle = {
        frFR = "Midnight Saison 1 — Raid (1 boss)",
        enUS = "Midnight Season 1 — Raid (1 Boss)",
    },
    interrupts = {
        {
            spellID = 1249207,
            fallbackName = { frFR = "Rugissement discordant", enUS = "Discordant Roar" },
            caster = { frFR = "Chimaerus, le dieu inrêvé", enUS = "Chimaerus, the Undreamt God" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rugissement massif + contrôle des adds du Rêve d'Aln (stuns/silences/grips).",
                enUS = "Massive roar + control adds crossing from Aln Realm (stuns/silences/grips).",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez les CD de soins sur le rugissement et les peurs d'adds.",
                    enUS = "Healer: prepare healing CDs for roar spikes and add casts.",
                },
            },
        },
        {
            spellID = 1245486,
            fallbackName = { frFR = "Dévastation corrompue", enUS = "Corrupted Devastation" },
            caster = { frFR = "Chimaerus, le dieu inrêvé", enUS = "Chimaerus, the Undreamt God" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Dégâts corrompus de grande ampleur — stopper les manifestations et esquiver.",
                enUS = "Heavy corrupted devastation — control manifestations and dodge zones.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : gros burst sur le raid — coordonner vos CD défensifs.",
                    enUS = "Healer: heavy raid burst — coordinate defensive cooldowns.",
                },
            },
        },
        {
            spellID = 1245406,
            fallbackName = { frFR = "Plongeon vorace", enUS = "Ravenous Dive" },
            caster = { frFR = "Chimaerus, le dieu inrêvé", enUS = "Chimaerus, the Undreamt God" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Plongeon AoE du boss — s'écarter de la zone d'impact et regrouper les adds.",
                enUS = "Boss AoE dive — clear impact zone and clump emerging adds.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})


IM:RegisterInstance({
    id = "retail_windrunner_spire",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2805,
    instanceType = "party",
    order = 90,
    name = {
        frFR = "Flèche des Coursevent",
        enUS = "Windrunner Spire",
    },
    subtitle = {
        frFR = "Midnight — Donjon Mythique+",
        enUS = "Midnight — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Salve d'ombre arcanique", enUS = "Void Shadow Volley" },
            caster = { frFR = "Tisseur crépusculaire / Garde hanté", enUS = "Restless Spellweaver / Void Steward" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "AoE magique lourde sur tout le groupe — rotation de kicks stricte.",
                enUS = "Heavy group-wide shadow/arcane AoE — strict kick rotation.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : préparez un CD ou une dissipation si plusieurs salves passent.",
                    enUS = "Healer: prepare a CD or dispel if overlapping volleys finish.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Réanimation / Soins spectraux", enUS = "Spectral Mending / Mend" },
            caster = { frFR = "Prêtresse déchue / Soigneur mort-vivant", enUS = "Fallen Cleric / Spectral Mender" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin ennemi sur les élites de la Flèche — interrompre immédiatement.",
                enUS = "Enemy heal on Spire elites — interrupt immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Hurlement de la Flèche / Contrôle", enUS = "Spire Wail / Banshee Shriek" },
            caster = { frFR = "Écho des Coursevent / Boss de la Flèche", enUS = "Restless Heart / Spire Bosses" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Étourdir/repousser les adds qui incantent un cri de peur et stopper les canalisations.",
                enUS = "Stun or knockback shrieking adds and break boss summon channels.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_magisters_terrace_mn",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2811,
    instanceType = "party",
    order = 100,
    name = {
        frFR = "Terrasse des Magistères (Midnight)",
        enUS = "Magisters' Terrace (Midnight)",
    },
    subtitle = {
        frFR = "Midnight — Donjon Mythique+",
        enUS = "Midnight — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135812,
            fallbackName = { frFR = "Déflagration arcanique / Surcharge", enUS = "Arcane Volley / Overload" },
            caster = { frFR = "Magistère solarien / Arcaniste", enUS = "Sunblade Magister / Arcane Weaver" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Gros dégâts Arcanes sur le groupe — couper en priorité dans les salles.",
                enUS = "Heavy group Arcane burst — top kick priority in the halls.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose / Contrôle arcanique", enUS = "Polymorph / Arcane Seal" },
            caster = { frFR = "Prêtresse Delrissa / Enchanteur", enUS = "Arcane Enchanter / Sunblade" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Neutralise un joueur (tank ou soigneur) — kicker ou dissiper immédiatement.",
                enUS = "Incapacitates a player — interrupt or Magic dispel immediately.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : dissipation Magie prête dès qu'une Métamorphose passe.",
                    enUS = "Healer: keep Magic dispel ready if a Polymorph lands.",
                },
            },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Régénération / Soins solaires", enUS = "Solar Heal / Flash Heal" },
            caster = { frFR = "Prêtre solarien / Garde-soleil", enUS = "Sunblade Priest / Physician" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin rapide à interrompre et boucliers à purger.",
                enUS = "Fast heal to interrupt and shields to purge.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_maisara_caverns",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2874,
    instanceType = "party",
    order = 110,
    name = {
        frFR = "Cavernes de Maisara",
        enUS = "Maisara Caverns",
    },
    subtitle = {
        frFR = "Midnight — Donjon Mythique+",
        enUS = "Midnight — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136197,
            fallbackName = { frFR = "Invocation du Vide / Rituel sombre", enUS = "Void Ritual / Dark Invocation" },
            caster = { frFR = "Ritualiste de Maisara / Cultiste", enUS = "Maisara Ritualist / Void Mystic" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Fait apparaître des horreurs du Vide ou inflige de lourds dégâts d'Ombre.",
                enUS = "Summons Void adds or triggers heavy Shadow party damage.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136042,
            fallbackName = { frFR = "Venin caverneux / Soins fétiches", enUS = "Cavernous Mending / Hex" },
            caster = { frFR = "Féticheur troll / Chaman souterrain", enUS = "Cavern Witch Doctor /Hexxer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Couper les soins et malédictions ; détruire les totems sur les pulls.",
                enUS = "Interrupt heals and hexes; kill totems on sight.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136121,
            fallbackName = { frFR = "Éruption cristalline / Cri résonnant", enUS = "Echoing Screech / Cavern Tremor" },
            caster = { frFR = "Rôdeur des cavernes / Gardien des profondeurs", enUS = "Cavern Stalker / Deep Guardian" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Interrompre par étourdissement/repoussement avant l'écho AoE.",
                enUS = "Use stun or knockback before the echoing AoE finishes.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_nexus_point_xenas",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2915,
    instanceType = "party",
    order = 120,
    name = {
        frFR = "Point-nexus Xenas",
        enUS = "Nexus-Point Xenas",
    },
    subtitle = {
        frFR = "Midnight — Donjon Mythique+",
        enUS = "Midnight — Mythic+ Dungeon",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 136224,
            fallbackName = { frFR = "Singularité arcanique / Décharge", enUS = "Arcane Singularity / Void Surge" },
            caster = { frFR = "Nexus-Lieuse / Construct éthérien", enUS = "Nexus-Binder / Arcane Construct" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Attire et explose en AoE sur le groupe — interruption prioritaire.",
                enUS = "Pulls and blasts the group — top interrupt priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 136071,
            fallbackName = { frFR = "Matrice de stase / Barrière", enUS = "Stasis Matrix / Phase Barrier" },
            caster = { frFR = "Technomancien éthérien", enUS = "Ethereal Technomancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Bouclier absorbant pénible (kicker ou purger rapidement).",
                enUS = "Heavy absorb shield (interrupt or purge rapidly).",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
        },
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Salve dimensionnelle", enUS = "Dimensional Volley" },
            caster = { frFR = "Traqueur du Nexus / Boss de Xenas", enUS = "Nexus Stalker / Xenas Guardian" },
            isBoss = true,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Contrôler les adds éthériens et casser les canalisations d'Ombre/Arcane.",
                enUS = "CC ethereal adds and disrupt Void/Arcane channels.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})

IM:RegisterInstance({
    id = "retail_tidebound_grotto",
    flavor = IM.FLAVOR.RETAIL,
    expansion = IM.EXPANSION.MIDNIGHT,
    instanceID = 2987,
    instanceType = "raid",
    order = 270,
    name = {
        frFR = "La Grotte des Marées",
        enUS = "The Tidebound Grotto",
    },
    subtitle = {
        frFR = "Midnight — Raid",
        enUS = "Midnight — Raid",
    },
    interrupts = {
        {
            spellID = nil,
            fallbackIcon = 135846,
            fallbackName = { frFR = "Raz-de-marée abyssal / Salve", enUS = "Abyssal Tide / Sea Volley" },
            caster = { frFR = "Lieu-lame naga / Gardien des marées", enUS = "Tidebound Binder / Naga Tideguard" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Assigner une rotation de kicks sur les lieuses d'eau et boss de la grotte.",
                enUS = "Assign an interrupt rotation on Tidebinders and grotto encounters.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : prévoir des CD de raid sur les vagues et DoT Magie/Poison.",
                    enUS = "Healer: prepare raid CDs for tidal surges and Magic/Poison dispels.",
                },
            },
        },
        {
            spellID = nil,
            fallbackIcon = 135906,
            fallbackName = { frFR = "Régénération des profondeurs", enUS = "Abyssal Mending" },
            caster = { frFR = "Sirène des marées / Prêtresse", enUS = "Tidebound Siren / Sea Priestess" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Soin ennemi puissant sur les adds du raid — interrompre en priorité.",
                enUS = "Heavy enemy heal on raid adds — top interrupt priority.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
    },
})
