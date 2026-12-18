local _, IM = ...

local optionsCategoryID = nil

local function GetVarType(kind)
    if Settings and Settings.VarType and Settings.VarType[kind] then
        return Settings.VarType[kind]
    end
    return string.lower(kind)
end

local function FormatPercent(value)
    return string.format("%d%%", math.floor((value or 100) + 0.5))
end

local function RegisterCheckbox(category, varKey, label, tooltip, defaultValue, onChanged)
    local setting = Settings.RegisterProxySetting(
        category,
        "IM_" .. varKey,
        GetVarType("Boolean"),
        label,
        defaultValue,
        function()
            if IM.db and IM.db[varKey] ~= nil then
                return IM.db[varKey] and true or false
            end
            return defaultValue
        end,
        function(value)
            if IM.db then
                IM.db[varKey] = value and true or false
            end
            if onChanged then
                onChanged(value and true or false)
            end
        end
    )
    local initializer = Settings.CreateCheckbox(category, setting, tooltip)
    return setting, initializer
end

local function AddSectionHeader(layout, title)
    if not layout or not layout.AddInitializer then
        return
    end
    if type(CreateSettingsListSectionHeaderInitializer) == "function" then
        layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(title))
    elseif Settings and Settings.CreateElementInitializer then
        layout:AddInitializer(Settings.CreateElementInitializer("SettingsListSectionHeaderTemplate", { name = title }))
    end
end

local function RegisterSlider(category, varKey, label, tooltip, defaultValue, minVal, maxVal, step, onChanged, formatter)
    local setting = Settings.RegisterProxySetting(
        category,
        "IM_" .. varKey,
        GetVarType("Number"),
        label,
        defaultValue,
        function()
            return (IM.db and IM.db[varKey]) or defaultValue
        end,
        function(value)
            local rounded = math.floor((value or defaultValue) + 0.5)
            if IM.db then
                IM.db[varKey] = rounded
            end
            if onChanged then
                onChanged(rounded)
            end
        end
    )

    local sliderOptions = Settings.CreateSliderOptions(minVal, maxVal, step)
    if MinimalSliderWithSteppersMixin and MinimalSliderWithSteppersMixin.Label then
        sliderOptions:SetLabelFormatter(MinimalSliderWithSteppersMixin.Label.Right, formatter or FormatPercent)
    end

    local initializer = Settings.CreateSlider(category, setting, sliderOptions, tooltip)
    return setting, initializer
end

local function RegisterDropdown(category, varKey, label, tooltip, defaultValue, getOptions, onChanged)
    if not Settings.CreateDropdown then
        return nil, nil
    end
    local setting = Settings.RegisterProxySetting(
        category,
        "IM_" .. varKey,
        GetVarType("String"),
        label,
        defaultValue,
        function()
            return (IM.db and IM.db[varKey]) or defaultValue
        end,
        function(value)
            if IM.db then
                IM.db[varKey] = value
            end
            if onChanged then
                onChanged(value)
            end
        end
    )
    local initializer = Settings.CreateDropdown(category, setting, getOptions, tooltip)
    return setting, initializer
end

function IM.InitOptions()
    if not Settings or not Settings.RegisterVerticalLayoutCategory or not Settings.RegisterAddOnCategory then
        return
    end

    local L = IM.L
    local D = IM.DEFAULTS
    local category, layout = Settings.RegisterVerticalLayoutCategory("InstanceMemo")

    -- Automatismes
    AddSectionHeader(layout, L.OPT_SECTION_AUTOMATION)
    RegisterCheckbox(category, "autoShow", L.OPT_AUTO_SHOW, L.OPT_AUTO_SHOW_TT, D.autoShow)
    RegisterCheckbox(category, "autoHideOutside", L.OPT_AUTO_HIDE_OUTSIDE, L.OPT_AUTO_HIDE_OUTSIDE_TT, D.autoHideOutside)
    RegisterCheckbox(category, "autoRoleInInstance", L.OPT_AUTO_ROLE, L.OPT_AUTO_ROLE_TT, D.autoRoleInInstance)
    RegisterCheckbox(category, "chatNotifications", L.OPT_CHAT_NOTIFICATIONS, L.OPT_CHAT_NOTIFICATIONS_TT, D.chatNotifications)

    -- Mode compact
    AddSectionHeader(layout, L.OPT_SECTION_COMPACT)
    local compactModeSetting

    local _, autoCompactInit = RegisterCheckbox(
        category,
        "autoCompactInInstance",
        L.OPT_AUTO_COMPACT,
        L.OPT_AUTO_COMPACT_TT,
        D.autoCompactInInstance,
        function(val)
            if val and IM.UI and IM.UI.SetCompact then
                local inInstance = IM.state and IM.state.currentLiveInfo and IM.state.currentLiveInfo.inInstance
                if inInstance then
                    IM.UI:SetCompact(true)
                elseif IM.db and IM.db.autoFullOutside and IM.db.compactMode then
                    IM.UI:SetCompact(false)
                end
            end
            if compactModeSetting and compactModeSetting.SetValue and IM.db then
                pcall(compactModeSetting.SetValue, compactModeSetting, IM.db.compactMode and true or false)
            end
        end
    )

    local _, autoFullInit = RegisterCheckbox(
        category,
        "autoFullOutside",
        L.OPT_AUTO_FULL_OUTSIDE,
        L.OPT_AUTO_FULL_OUTSIDE_TT,
        D.autoFullOutside
    )
    if autoFullInit and autoFullInit.SetParentInitializer and autoCompactInit then
        autoFullInit:SetParentInitializer(autoCompactInit, function()
            return IM.db and IM.db.autoCompactInInstance and true or false
        end)
    end

    local compactModeInit
    compactModeSetting, compactModeInit = RegisterCheckbox(
        category,
        "compactMode",
        L.OPT_COMPACT_MODE,
        L.OPT_COMPACT_MODE_TT,
        D.compactMode,
        function(val)
            if IM.UI and IM.UI.SetCompact then
                IM.UI:SetCompact(val)
            end
        end
    )
    if compactModeInit and compactModeInit.SetParentInitializer and autoCompactInit then
        compactModeInit:SetParentInitializer(autoCompactInit, function()
            return not (IM.db and IM.db.autoCompactInInstance)
        end)
    end

    RegisterCheckbox(
        category,
        "compactAutoHeight",
        L.OPT_COMPACT_AUTO_HEIGHT,
        L.OPT_COMPACT_AUTO_HEIGHT_TT,
        D.compactAutoHeight,
        function(val)
            if val and IM.db then
                IM.db.compactHeight = 0
            end
            if IM.UI then
                IM.UI:ApplyState()
                IM.UI:Refresh()
            end
        end
    )

    -- Fenêtre & Apparence
    AddSectionHeader(layout, L.OPT_SECTION_APPEARANCE)
    RegisterDropdown(
        category,
        "theme",
        L.OPT_THEME,
        L.OPT_THEME_TT,
        D.theme,
        function()
            local container = Settings.CreateControlTextContainer()
            for _, themeKey in ipairs(IM.Theme.Order) do
                container:Add(themeKey, IM.Theme.GetLabel(themeKey))
            end
            return container:GetData()
        end,
        function(val)
            if IM.UI and IM.UI.SetTheme then
                IM.UI:SetTheme(val)
            end
        end
    )
    RegisterCheckbox(
        category,
        "locked",
        L.OPT_LOCKED,
        L.OPT_LOCKED_TT,
        D.locked,
        function(val)
            if IM.UI and IM.UI.SetLocked then
                IM.UI:SetLocked(val)
            end
        end
    )

    RegisterCheckbox(category, "showTooltips", L.OPT_SHOW_TOOLTIPS, L.OPT_SHOW_TOOLTIPS_TT, D.showTooltips)
    RegisterSlider(
        category,
        "bgAlpha",
        L.OPT_BG_ALPHA,
        L.OPT_BG_ALPHA_TT,
        D.bgAlpha,
        0,
        100,
        5,
        function()
            if IM.UI and IM.UI.ApplyState then
                IM.UI:ApplyState()
            end
        end
    )

    RegisterSlider(
        category,
        "compactBgAlpha",
        L.OPT_COMPACT_BG_ALPHA,
        L.OPT_COMPACT_BG_ALPHA_TT,
        D.compactBgAlpha,
        0,
        100,
        5,
        function()
            if IM.UI and IM.UI.ApplyState then
                IM.UI:ApplyState()
            end
        end
    )

    RegisterSlider(
        category,
        "frameAlpha",
        L.OPT_FRAME_ALPHA,
        L.OPT_FRAME_ALPHA_TT,
        D.frameAlpha,
        10,
        100,
        5,
        function()
            if IM.UI and IM.UI.ApplyState then
                IM.UI:ApplyState()
            end
        end
    )

    RegisterSlider(
        category,
        "scale",
        L.OPT_SCALE,
        L.OPT_SCALE_TT,
        D.scale,
        70,
        130,
        5,
        function()
            if IM.UI then
                IM.UI:ApplyState()
                IM.UI:SavePosition()
            end
        end
    )

    Settings.RegisterAddOnCategory(category)
    optionsCategoryID = category:GetID()
end

function IM.OpenOptions()
    if type(InCombatLockdown) == "function" and InCombatLockdown() then
        IM:Print(IM.L.OPT_COMBAT_LOCKED)
        return
    end
    if Settings and Settings.OpenToCategory and optionsCategoryID then
        Settings.OpenToCategory(optionsCategoryID)
    end
end
