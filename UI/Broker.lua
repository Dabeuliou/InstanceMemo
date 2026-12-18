local _, IM = ...

local brokerObject = nil

local PRIORITY_STYLE = {
    [IM.PRIORITY.CRITICAL] = { color = "fff87171", key = "PRIO_CRITICAL_SHORT" },
    [IM.PRIORITY.UTILITY]  = { color = "fffacc15", key = "PRIO_UTILITY_SHORT" },
    [IM.PRIORITY.HIGH]     = { color = "fffb923c", key = "PRIO_HIGH_SHORT" },
}

local function FormatRoleStatus()
    local role = IM:GetEffectiveRole()
    local roleLabel = IM:GetRoleLabel(role, true)
    if IM.db and IM.db.roleMode == IM.ROLE_MODE.MANUAL then
        return roleLabel
    end
    return string.format(IM.L.BROKER_ROLE_AUTO_FMT, roleLabel)
end

local function BuildBrokerTooltip(tooltip)
    local L = IM.L
    tooltip:AddDoubleLine(L.ADDON_TITLE, IM.GetFlavorLabel(), 0.22, 0.74, 0.97, 0.65, 0.72, 0.80)

    local liveInfo = IM.state and IM.state.currentLiveInfo
    local liveDef = IM.state and IM.state.currentInstanceDef
    local def = liveDef or IM:GetDisplayedInstance()

    if liveDef then
        local title = string.format("[%s] %s", IM:GetInstanceTypeLabel(liveDef), IM.GetLocalized(liveDef.name))
        tooltip:AddDoubleLine(title, L.BROKER_STATUS_LIVE, 1, 1, 1, 0.29, 0.87, 0.50)
    elseif liveInfo and liveInfo.inInstance then
        local liveName = liveInfo.name and liveInfo.name ~= "" and liveInfo.name or "?"
        tooltip:AddLine(liveName, 1, 1, 1)
        tooltip:AddLine(string.format(L.BROKER_STATUS_UNCATALOGUED, tostring(liveInfo.instanceID or "?")), 0.98, 0.75, 0.14)
        if def then
            tooltip:AddLine(string.format(L.BROKER_ACTIVE_SHEET, IM.GetLocalized(def.name)), 0.72, 0.76, 0.82)
        end
    elseif def then
        local title = string.format("[%s] %s", IM:GetInstanceTypeLabel(def), IM.GetLocalized(def.name))
        tooltip:AddDoubleLine(title, L.BROKER_STATUS_OUTSIDE, 1, 1, 1, 0.65, 0.72, 0.80)
    end

    local activeRole = IM:GetEffectiveRole()
    local entries, totalCount = IM:GetSortedInterrupts(def, activeRole)

    tooltip:AddLine(string.format(L.BROKER_ROLE_LINE, FormatRoleStatus()), 0.75, 0.82, 0.90)

    local critCount, utilCount, highCount = 0, 0, 0
    local kickCount, stopCount = 0, 0

    for _, entry in ipairs(entries) do
        if entry.priority == IM.PRIORITY.CRITICAL then
            critCount = critCount + 1
        elseif entry.priority == IM.PRIORITY.UTILITY then
            utilCount = utilCount + 1
        else
            highCount = highCount + 1
        end

        if entry.action == IM.ACTION.STOP then
            stopCount = stopCount + 1
        else
            kickCount = kickCount + 1
        end
    end

    local count = #entries
    if count > 0 then
        local summaryFmt = (count == 1) and L.BROKER_SUMMARY_SINGLE_FMT or L.BROKER_SUMMARY_FMT
        tooltip:AddLine(string.format(summaryFmt, count, critCount, utilCount, highCount, kickCount, stopCount), 0.92, 0.95, 0.98)
    end

    tooltip:AddLine(" ")

    if count == 0 then
        local emptyText = (totalCount > 0) and L.EMPTY_LIST_ROLE or L.EMPTY_LIST
        tooltip:AddLine(emptyText, 0.60, 0.67, 0.75, true)
    else
        tooltip:AddLine(L.BROKER_TOP_SPELLS, 0.98, 0.82, 0.25)
        local maxLines = math.min(count, 8)
        for i = 1, maxLines do
            local entry = entries[i]
            IM.RequestSpellData(entry.spellID)
            local spellName, spellIcon = IM.GetSpellDisplayInfo(entry.spellID, entry.fallbackName, entry.fallbackIcon)
            local iconTag = string.format("|T%s:14:14:0:0:64:64:4:60:4:60|t ", tostring(spellIcon or IM.FALLBACK_ICON_ID))

            local caster = IM.GetLocalized(entry.caster)
            local casterPrefix = entry.isBoss and ("|cfffbbf24[" .. L.TAG_BOSS .. "]|r ") or ""
            local leftText = iconTag .. "|cffffffff" .. spellName .. "|r |cff94a3b8— " .. casterPrefix .. caster .. "|r"

            local actionTag
            if entry.action == IM.ACTION.STOP then
                actionTag = "|cffc084fc[" .. L.ACTION_STOP .. "]|r"
            elseif entry.action == IM.ACTION.STEAL then
                actionTag = "|cff22d3ee[" .. L.ACTION_STEAL .. "]|r"
            elseif entry.action == IM.ACTION.PURGE then
                actionTag = "|cff34d399[" .. L.ACTION_PURGE .. "]|r"
            else
                actionTag = "|cff38bdf8[" .. L.ACTION_KICK .. "]|r"
            end
            local prioStyle = PRIORITY_STYLE[entry.priority] or PRIORITY_STYLE[IM.PRIORITY.HIGH]
            local prioTag = "|c" .. prioStyle.color .. L[prioStyle.key] .. "|r"
            local rightText = actionTag .. " " .. prioTag

            tooltip:AddDoubleLine(leftText, rightText)
        end

        if count > maxLines then
            tooltip:AddLine(string.format(L.BROKER_MORE_SPELLS, count - maxLines), 0.60, 0.67, 0.75)
        end
    end

    tooltip:AddLine(" ")
    tooltip:AddLine(L.BROKER_HINT_LEFT, 0.55, 0.80, 0.95)
    tooltip:AddLine(L.BROKER_HINT_SHIFT_LEFT, 0.55, 0.80, 0.95)
    tooltip:AddLine(L.BROKER_HINT_RIGHT, 0.55, 0.80, 0.95)
end

function IM.InitBroker()
    if brokerObject then
        return brokerObject
    end

    local libStub = _G.LibStub
    local ldb = libStub and libStub("LibDataBroker-1.1", true)
    if not ldb or not ldb.NewDataObject then
        return nil
    end

    brokerObject = ldb:NewDataObject("InstanceMemo", {
        type = "launcher",
        icon = "Interface\\Icons\\INV_Misc_Note_01",
        label = IM.L.ADDON_TITLE,
        tocname = "InstanceMemo",
        category = "Information",
        OnClick = function(_, button)
            if button == "RightButton" then
                if IM.OpenOptions then
                    IM.OpenOptions()
                end
            elseif button == "LeftButton" then
                if type(IsShiftKeyDown) == "function" and IsShiftKeyDown() then
                    if IM.UI and IM.UI.SetCompact and IM.db then
                        IM.UI:SetCompact(not IM.db.compactMode)
                    end
                elseif IM.UI and IM.UI.SetVisible then
                    IM.UI:SetVisible(not (IM.db and IM.db.visible))
                end
            end
        end,
        OnTooltipShow = function(tooltip)
            if tooltip and tooltip.AddLine then
                BuildBrokerTooltip(tooltip)
            end
        end,
    })

    return brokerObject
end
