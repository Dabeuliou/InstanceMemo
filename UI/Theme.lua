local _, IM = ...

IM.UI = IM.UI or {}
IM.Theme = {}

IM.Theme.Order = {
    "GRIMOIRE",
    "MIDNIGHT",
    "CODEX",
    "STONE",
    "CLASSIC_SLATE",
}

IM.Theme.LabelKeys = {
    GRIMOIRE = "THEME_GRIMOIRE",
    MIDNIGHT = "THEME_MIDNIGHT",
    CODEX = "THEME_CODEX",
    STONE = "THEME_STONE",
    CLASSIC_SLATE = "THEME_CLASSIC_SLATE",
}

IM.Theme.Presets = {
    GRIMOIRE = {
        ornate = true,
        colors = {
            frameBg = { 0.09, 0.06, 0.05, 0.94 },
            frameBorder = { 0.55, 0.41, 0.20, 0.95 },
            headerBg = { 0.16, 0.11, 0.08, 0.98 },
            headerGradTop = { 0.20, 0.14, 0.09, 0.98 },
            headerGradBottom = { 0.11, 0.08, 0.05, 0.98 },
            panelBg = { 0.15, 0.11, 0.07, 0.92 },
            rowBg = { 0.13, 0.09, 0.07, 0.88 },
            rowAltBg = { 0.16, 0.12, 0.08, 0.88 },
            rowHoverBg = { 0.24, 0.18, 0.12, 0.95 },
            rowBorder = { 0.55, 0.41, 0.20, 0.40 },
            buttonBg = { 0.16, 0.12, 0.08, 0.95 },
            buttonHoverBg = { 0.25, 0.18, 0.12, 1.0 },
            dropdownBg = { 0.12, 0.09, 0.06, 0.98 },
            dropdownSelectedBg = { 0.26, 0.19, 0.11, 0.95 },
            pillBg = { 0.30, 0.22, 0.10, 0.80 },
            pillBorder = { 0.83, 0.65, 0.29, 0.72 },
            pillText = { 0.96, 0.82, 0.51, 1.0 },

            titleText = { 0.96, 0.82, 0.51, 1.0 },
            accentTheme = { 0.89, 0.70, 0.33, 1.0 },
            cornerAccent = { 0.83, 0.65, 0.29, 0.95 },

            textPrimary = { 0.97, 0.92, 0.83, 1.0 },
            textSecondary = { 0.78, 0.70, 0.58, 1.0 },
            textMuted = { 0.64, 0.55, 0.44, 1.0 },
            textGold = { 0.98, 0.79, 0.24, 1.0 },
            textGreen = { 0.29, 0.87, 0.50, 1.0 },
            textAmber = { 0.96, 0.80, 0.44, 1.0 },
        },
    },
    MIDNIGHT = {
        ornate = true,
        colors = {
            frameBg = { 0.05, 0.04, 0.09, 0.94 },
            frameBorder = { 0.43, 0.29, 1.00, 0.92 },
            headerBg = { 0.11, 0.07, 0.20, 0.98 },
            headerGradTop = { 0.15, 0.09, 0.26, 0.98 },
            headerGradBottom = { 0.07, 0.05, 0.14, 0.98 },
            panelBg = { 0.10, 0.07, 0.18, 0.90 },
            rowBg = { 0.09, 0.06, 0.15, 0.88 },
            rowAltBg = { 0.11, 0.08, 0.19, 0.88 },
            rowHoverBg = { 0.18, 0.13, 0.30, 0.95 },
            rowBorder = { 0.55, 0.36, 0.96, 0.34 },
            buttonBg = { 0.12, 0.09, 0.20, 0.95 },
            buttonHoverBg = { 0.20, 0.14, 0.33, 1.0 },
            dropdownBg = { 0.08, 0.06, 0.14, 0.98 },
            dropdownSelectedBg = { 0.22, 0.14, 0.38, 0.95 },
            pillBg = { 0.25, 0.15, 0.46, 0.72 },
            pillBorder = { 0.65, 0.55, 0.98, 0.70 },
            pillText = { 0.87, 0.84, 1.00, 1.0 },

            titleText = { 0.91, 0.87, 1.00, 1.0 },
            accentTheme = { 0.65, 0.55, 0.98, 1.0 },
            cornerAccent = { 0.65, 0.55, 0.98, 0.95 },

            textPrimary = { 0.95, 0.93, 1.00, 1.0 },
            textSecondary = { 0.72, 0.67, 0.85, 1.0 },
            textMuted = { 0.57, 0.52, 0.71, 1.0 },
            textGold = { 0.98, 0.79, 0.24, 1.0 },
            textGreen = { 0.29, 0.87, 0.50, 1.0 },
            textAmber = { 0.87, 0.74, 1.00, 1.0 },
        },
    },
    CODEX = {
        ornate = true,
        colors = {
            frameBg = { 0.08, 0.09, 0.10, 0.94 },
            frameBorder = { 0.55, 0.48, 0.34, 0.95 },
            headerBg = { 0.15, 0.14, 0.13, 0.98 },
            headerGradTop = { 0.18, 0.17, 0.15, 0.98 },
            headerGradBottom = { 0.10, 0.10, 0.09, 0.98 },
            panelBg = { 0.11, 0.11, 0.12, 0.94 },
            rowBg = { 0.13, 0.13, 0.12, 0.92 },
            rowAltBg = { 0.16, 0.15, 0.14, 0.92 },
            rowHoverBg = { 0.23, 0.21, 0.18, 0.95 },
            rowBorder = { 0.50, 0.44, 0.33, 0.42 },
            buttonBg = { 0.15, 0.14, 0.13, 0.95 },
            buttonHoverBg = { 0.24, 0.22, 0.19, 1.0 },
            dropdownBg = { 0.10, 0.10, 0.11, 0.98 },
            dropdownSelectedBg = { 0.24, 0.21, 0.14, 0.95 },
            pillBg = { 0.26, 0.22, 0.10, 0.75 },
            pillBorder = { 0.80, 0.68, 0.32, 0.75 },
            pillText = { 1.00, 0.82, 0.00, 1.0 },

            titleText = { 1.00, 0.82, 0.00, 1.0 },
            accentTheme = { 1.00, 0.82, 0.00, 1.0 },
            cornerAccent = { 0.78, 0.69, 0.47, 0.95 },

            textPrimary = { 0.96, 0.94, 0.90, 1.0 },
            textSecondary = { 0.78, 0.73, 0.65, 1.0 },
            textMuted = { 0.62, 0.58, 0.51, 1.0 },
            textGold = { 1.00, 0.82, 0.00, 1.0 },
            textGreen = { 0.29, 0.87, 0.50, 1.0 },
            textAmber = { 1.00, 0.82, 0.24, 1.0 },
        },
    },
    STONE = {
        ornate = false,
        colors = {
            frameBg = { 0.11, 0.10, 0.09, 0.94 },
            frameBorder = { 0.61, 0.44, 0.28, 0.95 },
            headerBg = { 0.17, 0.14, 0.12, 0.98 },
            headerGradTop = { 0.21, 0.17, 0.14, 0.98 },
            headerGradBottom = { 0.13, 0.11, 0.10, 0.98 },
            panelBg = { 0.13, 0.12, 0.11, 0.92 },
            rowBg = { 0.15, 0.13, 0.12, 0.90 },
            rowAltBg = { 0.18, 0.16, 0.14, 0.90 },
            rowHoverBg = { 0.25, 0.21, 0.18, 0.95 },
            rowBorder = { 0.61, 0.44, 0.28, 0.34 },
            buttonBg = { 0.16, 0.15, 0.13, 0.95 },
            buttonHoverBg = { 0.24, 0.21, 0.18, 1.0 },
            dropdownBg = { 0.12, 0.11, 0.10, 0.98 },
            dropdownSelectedBg = { 0.26, 0.20, 0.13, 0.95 },
            pillBg = { 0.30, 0.20, 0.09, 0.72 },
            pillBorder = { 0.85, 0.54, 0.29, 0.70 },
            pillText = { 0.98, 0.83, 0.55, 1.0 },

            titleText = { 0.96, 0.75, 0.54, 1.0 },
            accentTheme = { 0.96, 0.62, 0.04, 1.0 },
            cornerAccent = { 0.85, 0.54, 0.29, 0.95 },

            textPrimary = { 0.96, 0.94, 0.91, 1.0 },
            textSecondary = { 0.78, 0.74, 0.69, 1.0 },
            textMuted = { 0.63, 0.58, 0.54, 1.0 },
            textGold = { 0.98, 0.79, 0.24, 1.0 },
            textGreen = { 0.29, 0.87, 0.50, 1.0 },
            textAmber = { 0.96, 0.72, 0.36, 1.0 },
        },
    },
    CLASSIC_SLATE = {
        ornate = false,
        colors = {
            frameBg = { 0.07, 0.08, 0.11, 0.94 },
            frameBorder = { 0.22, 0.25, 0.31, 0.95 },
            headerBg = { 0.11, 0.13, 0.17, 0.98 },
            headerGradTop = { 0.12, 0.14, 0.19, 0.98 },
            headerGradBottom = { 0.10, 0.12, 0.15, 0.98 },
            panelBg = { 0.09, 0.11, 0.14, 0.95 },
            rowBg = { 0.10, 0.12, 0.16, 0.85 },
            rowAltBg = { 0.11, 0.13, 0.18, 0.85 },
            rowHoverBg = { 0.16, 0.19, 0.26, 0.95 },
            rowBorder = { 0.17, 0.20, 0.26, 0.70 },
            buttonBg = { 0.14, 0.17, 0.22, 0.95 },
            buttonHoverBg = { 0.20, 0.24, 0.31, 1.0 },
            dropdownBg = { 0.09, 0.11, 0.15, 0.98 },
            dropdownSelectedBg = { 0.15, 0.23, 0.33, 0.95 },
            pillBg = { 0.09, 0.11, 0.14, 0.95 },
            pillBorder = { 0.22, 0.25, 0.31, 0.95 },
            pillText = { 0.22, 0.74, 0.97, 1.0 },

            titleText = { 0.94, 0.95, 0.97, 1.0 },
            accentTheme = { 0.22, 0.74, 0.97, 1.0 },
            cornerAccent = { 0.22, 0.74, 0.97, 0.80 },

            textPrimary = { 0.94, 0.95, 0.97, 1.0 },
            textSecondary = { 0.72, 0.76, 0.83, 1.0 },
            textMuted = { 0.50, 0.54, 0.62, 1.0 },
            textGold = { 0.98, 0.79, 0.24, 1.0 },
            textGreen = { 0.29, 0.87, 0.50, 1.0 },
            textAmber = { 0.98, 0.75, 0.14, 1.0 },
        },
    },
}

IM.Theme.Colors = {
    frameBg = { 0.09, 0.06, 0.05, 0.94 },
    frameBorder = { 0.55, 0.41, 0.20, 0.95 },
    headerBg = { 0.16, 0.11, 0.08, 0.98 },
    headerGradTop = { 0.20, 0.14, 0.09, 0.98 },
    headerGradBottom = { 0.11, 0.08, 0.05, 0.98 },
    panelBg = { 0.15, 0.11, 0.07, 0.92 },
    rowBg = { 0.13, 0.09, 0.07, 0.88 },
    rowAltBg = { 0.16, 0.12, 0.08, 0.88 },
    rowHoverBg = { 0.24, 0.18, 0.12, 0.95 },
    rowBorder = { 0.55, 0.41, 0.20, 0.40 },
    buttonBg = { 0.16, 0.12, 0.08, 0.95 },
    buttonHoverBg = { 0.25, 0.18, 0.12, 1.0 },
    dropdownBg = { 0.12, 0.09, 0.06, 0.98 },
    dropdownSelectedBg = { 0.26, 0.19, 0.11, 0.95 },
    pillBg = { 0.30, 0.22, 0.10, 0.80 },
    pillBorder = { 0.83, 0.65, 0.29, 0.72 },
    pillText = { 0.96, 0.82, 0.51, 1.0 },

    titleText = { 0.96, 0.82, 0.51, 1.0 },
    accentTheme = { 0.89, 0.70, 0.33, 1.0 },
    cornerAccent = { 0.83, 0.65, 0.29, 0.95 },

    textPrimary = { 0.97, 0.92, 0.83, 1.0 },
    textSecondary = { 0.78, 0.70, 0.58, 1.0 },
    textMuted = { 0.64, 0.55, 0.44, 1.0 },
    textGold = { 0.98, 0.79, 0.24, 1.0 },
    textGreen = { 0.29, 0.87, 0.50, 1.0 },
    textAmber = { 0.96, 0.80, 0.44, 1.0 },

    accentBlue = { 0.22, 0.74, 0.97, 1.0 },
    accentViolet = { 0.75, 0.52, 0.99, 1.0 },
    accentCyan = { 0.13, 0.83, 0.93, 1.0 },
    accentTeal = { 0.20, 0.84, 0.62, 1.0 },
    accentRed = { 0.94, 0.27, 0.27, 1.0 },
    accentYellow = { 0.98, 0.80, 0.15, 1.0 },
    accentOrange = { 0.98, 0.57, 0.24, 1.0 },
}

IM.Theme.ActiveKey = "GRIMOIRE"
IM.Theme.ActiveOrnate = true

function IM.Theme.ApplyPreset(themeKey)
    local key = (themeKey and IM.Theme.Presets[themeKey]) and themeKey or "GRIMOIRE"
    local preset = IM.Theme.Presets[key]
    for colorKey, rgba in pairs(preset.colors) do
        local target = IM.Theme.Colors[colorKey]
        if target then
            target[1] = rgba[1]
            target[2] = rgba[2]
            target[3] = rgba[3]
            target[4] = rgba[4]
        else
            IM.Theme.Colors[colorKey] = { rgba[1], rgba[2], rgba[3], rgba[4] }
        end
    end
    IM.Theme.ActiveKey = key
    IM.Theme.ActiveOrnate = preset.ornate and true or false
    return key
end

function IM.Theme.GetLabel(themeKey)
    local lkey = IM.Theme.LabelKeys[themeKey]
    if lkey and IM.L and IM.L[lkey] then
        return IM.L[lkey]
    end
    return tostring(themeKey or "GRIMOIRE")
end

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
    STEAL = {
        color = { 0.13, 0.83, 0.93, 1.0 },
        badgeBg = { 0.06, 0.24, 0.29, 0.95 },
        badgeBorder = { 0.16, 0.68, 0.78, 0.90 },
        labelKey = "ACTION_STEAL",
    },
    PURGE = {
        color = { 0.20, 0.84, 0.62, 1.0 },
        badgeBg = { 0.07, 0.25, 0.19, 0.95 },
        badgeBorder = { 0.18, 0.68, 0.50, 0.90 },
        labelKey = "ACTION_PURGE",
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
