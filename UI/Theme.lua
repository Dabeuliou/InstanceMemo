local _, IM = ...

IM.UI = IM.UI or {}
IM.Theme = {}

IM.Theme.Colors = {
    frameBg = { 0.07, 0.08, 0.11, 0.94 },
    frameBorder = { 0.22, 0.25, 0.31, 0.95 },
    headerBg = { 0.11, 0.13, 0.17, 0.98 },
    panelBg = { 0.09, 0.11, 0.14, 0.95 },
    rowBg = { 0.10, 0.12, 0.16, 0.85 },
    rowAltBg = { 0.11, 0.13, 0.18, 0.85 },
    rowHoverBg = { 0.16, 0.19, 0.26, 0.95 },
    buttonBg = { 0.14, 0.17, 0.22, 0.95 },
    buttonHoverBg = { 0.20, 0.24, 0.31, 1.0 },
    dropdownBg = { 0.09, 0.11, 0.15, 0.98 },
    dropdownSelectedBg = { 0.15, 0.23, 0.33, 0.95 },

    textPrimary = { 0.94, 0.95, 0.97, 1.0 },
    textSecondary = { 0.72, 0.76, 0.83, 1.0 },
    textMuted = { 0.50, 0.54, 0.62, 1.0 },
    textGold = { 0.98, 0.79, 0.24, 1.0 },
    textGreen = { 0.29, 0.87, 0.50, 1.0 },
    textAmber = { 0.98, 0.75, 0.14, 1.0 },

    accentBlue = { 0.22, 0.74, 0.97, 1.0 },
    accentViolet = { 0.75, 0.52, 0.99, 1.0 },
    accentRed = { 0.94, 0.27, 0.27, 1.0 },
    accentYellow = { 0.98, 0.80, 0.15, 1.0 },
    accentOrange = { 0.98, 0.57, 0.24, 1.0 },
}

IM.Theme.Priority = {
    CRITICAL = {
        color = { 0.94, 0.27, 0.27, 1.0 },
        badgeBg = { 0.34, 0.10, 0.12, 0.95 },
        badgeBorder = { 0.76, 0.24, 0.24, 0.90 },
        labelKey = "PRIO_CRITICAL_SHORT",
    },
    UTILITY = {
        color = { 0.98, 0.80, 0.15, 1.0 },
        badgeBg = { 0.32, 0.26, 0.08, 0.95 },
        badgeBorder = { 0.78, 0.64, 0.16, 0.90 },
        labelKey = "PRIO_UTILITY_SHORT",
    },
    HIGH = {
        color = { 0.98, 0.57, 0.24, 1.0 },
        badgeBg = { 0.33, 0.19, 0.08, 0.95 },
        badgeBorder = { 0.80, 0.45, 0.18, 0.90 },
        labelKey = "PRIO_HIGH_SHORT",
    },
}

IM.Theme.Action = {
    KICK = {
        color = { 0.22, 0.74, 0.97, 1.0 },
        badgeBg = { 0.09, 0.22, 0.31, 0.95 },
        badgeBorder = { 0.22, 0.62, 0.84, 0.90 },
        labelKey = "ACTION_KICK",
    },
    STOP = {
        color = { 0.75, 0.52, 0.99, 1.0 },
        badgeBg = { 0.23, 0.13, 0.33, 0.95 },
        badgeBorder = { 0.62, 0.40, 0.86, 0.90 },
        labelKey = "ACTION_STOP",
    },
}

IM.Theme.Role = {
    AUTO = {
        color = { 0.29, 0.87, 0.50, 1.0 },
        activeBg = { 0.09, 0.24, 0.16, 0.95 },
        activeBorder = { 0.29, 0.87, 0.50, 0.90 },
        labelKey = "ROLE_AUTO",
    },
    ALL = {
        color = { 0.94, 0.95, 0.97, 1.0 },
        activeBg = { 0.16, 0.23, 0.33, 0.95 },
        activeBorder = { 0.22, 0.74, 0.97, 0.90 },
        labelKey = "ROLE_ALL",
    },
    TANK = {
        color = { 0.38, 0.65, 0.98, 1.0 },
        activeBg = { 0.10, 0.20, 0.34, 0.95 },
        activeBorder = { 0.38, 0.65, 0.98, 0.95 },
        detectedBorder = { 0.38, 0.65, 0.98, 0.55 },
        labelKey = "ROLE_TANK",
    },
    HEALER = {
        color = { 0.29, 0.87, 0.50, 1.0 },
        activeBg = { 0.09, 0.24, 0.16, 0.95 },
        activeBorder = { 0.29, 0.87, 0.50, 0.95 },
        detectedBorder = { 0.29, 0.87, 0.50, 0.55 },
        labelKey = "ROLE_HEALER",
    },
    DAMAGER = {
        color = { 0.94, 0.40, 0.40, 1.0 },
        activeBg = { 0.32, 0.11, 0.13, 0.95 },
        activeBorder = { 0.94, 0.40, 0.40, 0.95 },
        detectedBorder = { 0.94, 0.40, 0.40, 0.55 },
        labelKey = "ROLE_DAMAGER",
    },
}

function IM.Theme.ApplyBackdrop(frame, bgColor, borderColor, edgeSize)
    if not frame or type(frame.SetBackdrop) ~= "function" then
        return
    end
    local edge = edgeSize or 1
    frame:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        tile = false,
        tileSize = 0,
        edgeSize = edge,
        insets = { left = edge, right = edge, top = edge, bottom = edge },
    })
    if bgColor then
        frame:SetBackdropColor(bgColor[1], bgColor[2], bgColor[3], bgColor[4] or 1)
    end
    if borderColor then
        frame:SetBackdropBorderColor(borderColor[1], borderColor[2], borderColor[3], borderColor[4] or 1)
    end
end
