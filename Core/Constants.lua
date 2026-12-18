local addonName, IM = ...

IM.ADDON_NAME = addonName or "InstanceMemo"
IM.VERSION = "1.0.0"

IM.FLAVOR = {
    RETAIL = "RETAIL",
    FOREVER = "FOREVER",
    ALL = "ALL",
}

IM.ACTION = {
    KICK = "KICK",
    STOP = "STOP",
    STEAL = "STEAL",
    PURGE = "PURGE",
}

IM.PRIORITY = {
    CRITICAL = "CRITICAL",
    UTILITY = "UTILITY",
    HIGH = "HIGH",
}

IM.PRIORITY_ORDER = {
    CRITICAL = 1,
    UTILITY = 2,
    HIGH = 3,
}

IM.ROLE = {
    ALL = "ALL",
    TANK = "TANK",
    HEALER = "HEALER",
    DAMAGER = "DAMAGER",
}

IM.ROLE_MODE = {
    AUTO = "AUTO",
    MANUAL = "MANUAL",
}

IM.EXPANSION = {
    PREVIEW  = "PREVIEW",
    CLASSIC  = "CLASSIC",
    TBC      = "TBC",
    WOTLK    = "WOTLK",
    CATA     = "CATA",
    MOP      = "MOP",
    WOD      = "WOD",
    LEGION   = "LEGION",
    BFA      = "BFA",
    SL       = "SL",
    DF       = "DF",
    TWW      = "TWW",
    MIDNIGHT = "MIDNIGHT",
}

IM.EXPANSION_ORDER = {
    PREVIEW  = 0,
    MIDNIGHT = 10,
    TWW      = 20,
    DF       = 30,
    SL       = 40,
    BFA      = 50,
    LEGION   = 60,
    WOD      = 70,
    MOP      = 80,
    CATA     = 90,
    WOTLK    = 100,
    TBC      = 110,
    CLASSIC  = 120,
}

IM.THEME = {
    GRIMOIRE = "GRIMOIRE",
    MIDNIGHT = "MIDNIGHT",
    CODEX = "CODEX",
    STONE = "STONE",
    CLASSIC_SLATE = "CLASSIC_SLATE",
}

IM.FALLBACK_ICON_ID = 134400 -- Interface\Icons\INV_Misc_QuestionMark

IM.DEFAULTS = {
    visible = true,
    locked = false,
    collapsed = false,
    compactMode = false,
    autoCompactInInstance = false,
    autoFullOutside = false,
    autoShow = true,
    autoHideOutside = false,
    autoRoleInInstance = true,
    chatNotifications = true,
    compactAutoHeight = true,
    showTooltips = true,
    point = "CENTER",
    relativePoint = "CENTER",
    x = 320,
    y = 0,
    width = 360,
    height = 420,
    compactWidth = 236,
    compactHeight = 0,
    bgAlpha = 95,
    compactBgAlpha = 80,
    frameAlpha = 100,
    scale = 100,
    theme = "GRIMOIRE",
    selectedInstanceId = nil,
    -- Future-ready hooks (Dispels/Purges, Trash Traps, Express Recap, Role Filters, Personal Notes)
    activeTab = "INTERRUPTS",
    roleMode = "AUTO",
    roleFilter = "ALL",
    notes = {},
}
