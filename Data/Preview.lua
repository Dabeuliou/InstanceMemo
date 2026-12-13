local _, IM = ...

--[[
    Reserved future sections per instance definition:
      dispels = {},     -- Ally dispels (Magic, Curse, Poison, Disease, Bleed) & Purges/Soothes
      trashTraps = {},  -- Frontals, tank busters, big AoE, special mob behaviors
      recap = {},       -- BL/Heroism timings, 2-3 bullet boss recaps, class/profession bonuses
    Reserved future field per entry:
      roles = { "TANK", "HEALER", "DAMAGER" }
]]

IM:RegisterInstance({
    id = "preview",
    flavor = IM.FLAVOR.ALL,
    expansion = IM.EXPANSION.PREVIEW,
    isPreview = true,
    instanceID = nil,
    instanceType = "preview",
    order = 999,
    name = {
        frFR = "Aperçu — Guide visuel",
        enUS = "Preview — Visual Guide",
    },
    subtitle = {
        frFR = "Fiche de démonstration consultable hors instance",
        enUS = "Showcase sheet available outside instances",
    },
    interrupts = {
        {
            spellID = 5782,
            fallbackName = { frFR = "Peur", enUS = "Fear" },
            caster = { frFR = "Lanceur d'exemple (Boss)", enUS = "Sample Caster (Boss)" },
            isBoss = true,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "Rouge = critique / risque de wipe. KICK = interruption classique.",
                enUS = "Red = critical / wipe risk. KICK = standard interrupt.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                TANK = {
                    frFR = "Tank : kick prioritaire ou prévoir un stop pour éviter une fuite du boss.",
                    enUS = "Tank: priority kick or stop to avoid boss repositioning.",
                },
                HEALER = {
                    frFR = "Soigneur : si le kick passe à travers, préparez une dissipation Magie immédiate.",
                    enUS = "Healer: if missed, be ready for an immediate Magic dispel.",
                },
                DAMAGER = {
                    frFR = "DPS : gardez votre interruption disponible pour ce sort critique.",
                    enUS = "DPS: keep your interrupt ready for this critical cast.",
                },
            },
        },
        {
            spellID = 118,
            fallbackName = { frFR = "Métamorphose", enUS = "Polymorph" },
            caster = { frFR = "Mage d'exemple", enUS = "Sample Mage" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.CRITICAL,
            note = {
                frFR = "STOP = contrôle (stun, bump, désorientation) si incantation non kickable ou kick en CD.",
                enUS = "STOP = crowd control (stun, knock, disorient) when unkickable or kicks are on CD.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 2054,
            fallbackName = { frFR = "Soins", enUS = "Heal" },
            caster = { frFR = "Prêtre d'exemple", enUS = "Sample Priest" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.UTILITY,
            note = {
                frFR = "Jaune = soin ennemi ou buff gênant à couper rapidement.",
                enUS = "Yellow = enemy heal or annoying buff to interrupt quickly.",
            },
            roles = { IM.ROLE.DAMAGER },
        },
        {
            spellID = 15407,
            fallbackName = { frFR = "Fouet mental", enUS = "Mind Flay" },
            caster = { frFR = "Ombre d'exemple", enUS = "Sample Shadowcaster" },
            isBoss = false,
            action = IM.ACTION.STOP,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "Survolez n'importe quelle ligne pour afficher l'infobulle native du sort.",
                enUS = "Hover any row to display the native localized spell tooltip.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : canalisation soutenue sur la cible — surveillez les pics de dégâts.",
                    enUS = "Healer: sustained channel on target — watch for health spikes.",
                },
            },
        },
        {
            spellID = 133,
            fallbackName = { frFR = "Boule de feu", enUS = "Fireball" },
            caster = { frFR = "Pyromancien d'exemple", enUS = "Sample Pyromancer" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "La fiche réelle se charge automatiquement dès l'entrée en donjon ou raid.",
                enUS = "The matching sheet loads automatically upon entering a dungeon or raid.",
            },
            roles = { IM.ROLE.TANK, IM.ROLE.DAMAGER },
        },
        {
            spellID = 589,
            fallbackName = { frFR = "Mot de l'ombre : Douleur", enUS = "Shadow Word: Pain" },
            caster = { frFR = "Prêtre sombre d'exemple", enUS = "Sample Dark Priest" },
            isBoss = false,
            action = IM.ACTION.KICK,
            priority = IM.PRIORITY.HIGH,
            note = {
                frFR = "DoT Magie douloureux sur plusieurs joueurs s'il n'est pas coupé.",
                enUS = "Painful Magic DoT on players if left uninterrupted.",
            },
            roles = { IM.ROLE.HEALER, IM.ROLE.DAMAGER },
            roleNotes = {
                HEALER = {
                    frFR = "Soigneur : priorité de dissipation Magie si le DoT touche un joueur fragile.",
                    enUS = "Healer: priority Magic dispel if this DoT lands on a squishy ally.",
                },
            },
        },
    },
})
