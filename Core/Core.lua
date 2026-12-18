local addonName, IM = ...

IM.state = {
    currentInstanceDef = nil,
    currentLiveInfo = nil,
    displayedInstanceId = nil,
    isAutoMatched = false,
    lastNotifiedInstanceId = nil,
    detectedRole = nil,
    detectedRoleSource = "NONE",
}

local function CopyDefaults(dst, src)
    if type(dst) ~= "table" then
        dst = {}
    end
    for k, v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) ~= "table" then
                dst[k] = {}
            end
            CopyDefaults(dst[k], v)
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
    return dst
end

function IM:Print(msg)
    if DEFAULT_CHAT_FRAME and type(DEFAULT_CHAT_FRAME.AddMessage) == "function" then
        DEFAULT_CHAT_FRAME:AddMessage(IM.L.CHAT_PREFIX .. tostring(msg))
    else
        print(IM.L.CHAT_PREFIX .. tostring(msg))
    end
end

local function IsInstanceAllowedForClient(def)
    if not def then
        return false
    end
    return def.flavor == IM.ClientFlavor or def.flavor == IM.FLAVOR.ALL
end

function IM:GetDisplayedInstance()
    local def = self:GetById(self.state.displayedInstanceId)
    if IsInstanceAllowedForClient(def) then
        return def
    end
    return self:GetPreviewInstance()
end

function IM:SelectInstance(id, isManual)
    local def = self:GetById(id)
    if not IsInstanceAllowedForClient(def) then
        return false
    end

    self.state.displayedInstanceId = def.id
    if isManual and self.db then
        self.db.selectedInstanceId = def.id
    end

    self.state.isAutoMatched = (not isManual)
        and (self.state.currentInstanceDef ~= nil)
        and (self.state.currentInstanceDef.id == def.id)

    if self.UI and self.UI.Refresh then
        self.UI:Refresh()
    end
    return true
end

function IM:EnsureFallbackSelection()
    local current = self:GetById(self.state.displayedInstanceId)
    if IsInstanceAllowedForClient(current) then
        return
    end

    local savedId = self.db and self.db.selectedInstanceId
    local savedDef = self:GetById(savedId)
    if IsInstanceAllowedForClient(savedDef) then
        self.state.displayedInstanceId = savedDef.id
        return
    end

    local preview = self:GetPreviewInstance()
    if preview then
        self.state.displayedInstanceId = preview.id
    end
end

function IM:RefreshPlayerRole(allowAutoReset)
    local role, source = IM.GetSafePlayerRole()
    if role then
        self.state.detectedRole = role
        self.state.detectedRoleSource = source
    elseif source == "NONE" then
        -- Outside group / no role detected: only clear if not in combat lockdown
        if type(InCombatLockdown) ~= "function" or not InCombatLockdown() then
            self.state.detectedRole = nil
            self.state.detectedRoleSource = "NONE"
        end
    end

    if allowAutoReset and self.db and self.state.detectedRole then
        self.db.roleMode = IM.ROLE_MODE.AUTO
    end
end

function IM:GetEffectiveRole()
    if self.db and self.db.roleMode == IM.ROLE_MODE.MANUAL then
        return self.db.roleFilter or IM.ROLE.ALL
    end
    return self.state.detectedRole or IM.ROLE.ALL
end

function IM:SetRoleMode(mode, roleFilter)
    if not self.db then
        return
    end
    if mode == IM.ROLE_MODE.AUTO then
        self.db.roleMode = IM.ROLE_MODE.AUTO
        self:RefreshPlayerRole(false)
    else
        self.db.roleMode = IM.ROLE_MODE.MANUAL
        self.db.roleFilter = roleFilter or IM.ROLE.ALL
    end
    if self.UI and self.UI.Refresh then
        self.UI:Refresh()
    end
end

function IM:CheckCurrentInstance(forceSelect)
    local info = IM.GetSafeInstanceInfo()
    local prevLiveInfo = self.state.currentLiveInfo
    local wasInInstance = prevLiveInfo and prevLiveInfo.inInstance or false
    local prevInstanceID = prevLiveInfo and prevLiveInfo.instanceID or nil
    local isEnteringInstance = info.inInstance and (not wasInInstance or prevInstanceID ~= info.instanceID)

    self.state.currentLiveInfo = info
    self:RefreshPlayerRole(isEnteringInstance and self.db and self.db.autoRoleInInstance)

    local prevMatchedId = self.state.currentInstanceDef and self.state.currentInstanceDef.id or nil

    if info.inInstance and info.instanceID then
        local matchedDef = self:FindByInstanceID(info.instanceID)
        if not matchedDef and self.TryBuildJournalFallback then
            matchedDef = self:TryBuildJournalFallback(info)
        end
        if matchedDef then
            local isNewTransition = (prevMatchedId ~= matchedDef.id)
            self.state.currentInstanceDef = matchedDef

            if isNewTransition or forceSelect or not self.state.displayedInstanceId then
                self.state.displayedInstanceId = matchedDef.id
                self.state.isAutoMatched = true
                if self.db and self.db.autoShow then
                    self.UI:SetVisible(true)
                end
                if isEnteringInstance and self.db and self.db.autoCompactInInstance and not self.db.compactMode then
                    self.UI:SetCompact(true)
                end
            end

            if isNewTransition and self.state.lastNotifiedInstanceId ~= matchedDef.id then
                self.state.lastNotifiedInstanceId = matchedDef.id
                if not self.db or self.db.chatNotifications ~= false then
                    self:Print(string.format(IM.L.CHAT_AUTO_DETECTED, IM.GetLocalized(matchedDef.name), info.instanceID))
                end
            end
        else
            self.state.currentInstanceDef = nil
            self.state.isAutoMatched = false
            self.state.lastNotifiedInstanceId = nil
            self:EnsureFallbackSelection()
        end
    else
        local wasAutoMatched = self.state.isAutoMatched
        self.state.currentInstanceDef = nil
        self.state.isAutoMatched = false
        self.state.lastNotifiedInstanceId = nil

        if self.db and self.db.autoHideOutside and wasAutoMatched then
            self.UI:SetVisible(false)
        end

        if wasInInstance and self.db and self.db.autoCompactInInstance and self.db.autoFullOutside and self.db.compactMode then
            self.UI:SetCompact(false)
        end

        self:EnsureFallbackSelection()
    end

    if self.UI and self.UI.Refresh then
        self.UI:Refresh()
    end
end

local function FindInstanceByQuery(query)
    if not query or query == "" then
        return nil
    end

    local trimmed = query:match("^%s*(.-)%s*$")
    local lowerQuery = string.lower(trimmed)
    local numericId = tonumber(trimmed)

    local instances = IM:GetActiveClientInstances()
    for _, def in ipairs(instances) do
        if string.lower(def.id) == lowerQuery then
            return def
        end
        if numericId and def.instanceID == numericId then
            return def
        end
    end

    for _, def in ipairs(instances) do
        local localizedName = string.lower(IM.GetLocalized(def.name))
        if string.find(localizedName, lowerQuery, 1, true) then
            return def
        end
        if type(def.name) == "table" then
            if def.name.enUS and string.find(string.lower(def.name.enUS), lowerQuery, 1, true) then
                return def
            end
            if def.name.frFR and string.find(string.lower(def.name.frFR), lowerQuery, 1, true) then
                return def
            end
        end
    end

    return nil
end

local function PrintHelp()
    IM:Print(IM.L.CHAT_HELP_HEADER)
    IM:Print(IM.L.CHAT_HELP_TOGGLE)
    IM:Print(IM.L.CHAT_HELP_SHOW_HIDE)
    IM:Print(IM.L.CHAT_HELP_LOCK)
    IM:Print(IM.L.CHAT_HELP_COMPACT)
    IM:Print(IM.L.CHAT_HELP_COLLAPSE)
    IM:Print(IM.L.CHAT_HELP_PREVIEW)
    IM:Print(IM.L.CHAT_HELP_LIST)
    IM:Print(IM.L.CHAT_HELP_SELECT)
    IM:Print(IM.L.CHAT_HELP_CURRENT)
    IM:Print(IM.L.CHAT_HELP_ROLE)
    IM:Print(IM.L.CHAT_HELP_AUTOCOMPACT)
    IM:Print(IM.L.CHAT_HELP_AUTOSHOW)
    IM:Print(IM.L.CHAT_HELP_AUTOHIDE)
    IM:Print(IM.L.CHAT_HELP_OPTIONS)
    IM:Print(IM.L.CHAT_HELP_THEME)
    IM:Print(IM.L.CHAT_HELP_RESET)
end

local function HandleSlashCommand(input)
    local msg = (input or ""):match("^%s*(.-)%s*$")
    local cmd, rest = msg:match("^(%S+)%s*(.-)$")
    cmd = cmd and string.lower(cmd) or ""

    if cmd == "" or cmd == "toggle" then
        IM.UI:SetVisible(not (IM.db and IM.db.visible))
    elseif cmd == "show" then
        IM.UI:SetVisible(true)
    elseif cmd == "hide" then
        IM.UI:SetVisible(false)
    elseif cmd == "lock" then
        local nextLock = not (IM.db and IM.db.locked)
        IM.UI:SetLocked(nextLock)
        IM:Print(nextLock and IM.L.CHAT_LOCKED or IM.L.CHAT_UNLOCKED)
    elseif cmd == "compact" or cmd == "mini" then
        local nextCompact = not (IM.db and IM.db.compactMode)
        IM.UI:SetCompact(nextCompact)
        IM:Print(nextCompact and IM.L.CHAT_COMPACT_ON or IM.L.CHAT_COMPACT_OFF)
    elseif cmd == "collapse" or cmd == "min" then
        IM.UI:SetCollapsed(not (IM.db and IM.db.collapsed))
    elseif cmd == "preview" then
        if IM:SelectInstance("preview", true) then
            IM.UI:SetVisible(true)
            local previewDef = IM:GetPreviewInstance()
            IM:Print(string.format(IM.L.CHAT_SELECTED, IM.GetLocalized(previewDef and previewDef.name or "Preview")))
        end
    elseif cmd == "list" then
        IM:Print(string.format(IM.L.CHAT_LIST_HEADER, IM.GetFlavorLabel()))
        local instances = IM:GetActiveClientInstances()
        for _, def in ipairs(instances) do
            local idTag = def.instanceID and ("ID " .. tostring(def.instanceID)) or IM:GetInstanceTypeLabel(def)
            IM:Print(string.format("  • %s (%s) — [%s]", IM.GetLocalized(def.name), idTag, def.id))
        end
    elseif cmd == "select" then
        local matched = FindInstanceByQuery(rest)
        if matched then
            IM:SelectInstance(matched.id, true)
            IM.UI:SetVisible(true)
            IM:Print(string.format(IM.L.CHAT_SELECTED, IM.GetLocalized(matched.name)))
        else
            IM:Print(string.format(IM.L.CHAT_NOT_FOUND, rest ~= "" and rest or "?"))
        end
    elseif cmd == "current" or cmd == "auto" then
        IM:CheckCurrentInstance(true)
        local info = IM.state.currentLiveInfo
        if info and info.inInstance then
            IM:Print(string.format(IM.L.CHAT_CURRENT_IN, info.name or "?", info.instanceType or "?", tostring(info.instanceID or "?")))
        else
            IM:Print(IM.L.CHAT_CURRENT_OUT)
        end
    elseif cmd == "role" then
        local arg = rest and string.lower(rest:match("^%s*(.-)%s*$")) or ""
        if arg == "" or arg == "auto" then
            IM:SetRoleMode(IM.ROLE_MODE.AUTO)
            IM:Print(string.format(IM.L.CHAT_ROLE_AUTO, IM:GetRoleLabel(IM:GetEffectiveRole(), true)))
        elseif arg == "all" or arg == "tous" then
            IM:SetRoleMode(IM.ROLE_MODE.MANUAL, IM.ROLE.ALL)
            IM:Print(string.format(IM.L.CHAT_ROLE_MANUAL, IM:GetRoleLabel(IM.ROLE.ALL, true)))
        elseif arg == "tank" then
            IM:SetRoleMode(IM.ROLE_MODE.MANUAL, IM.ROLE.TANK)
            IM:Print(string.format(IM.L.CHAT_ROLE_MANUAL, IM:GetRoleLabel(IM.ROLE.TANK, true)))
        elseif arg == "heal" or arg == "healer" or arg == "soin" or arg == "soins" or arg == "soigneur" then
            IM:SetRoleMode(IM.ROLE_MODE.MANUAL, IM.ROLE.HEALER)
            IM:Print(string.format(IM.L.CHAT_ROLE_MANUAL, IM:GetRoleLabel(IM.ROLE.HEALER, true)))
        elseif arg == "dps" or arg == "damager" then
            IM:SetRoleMode(IM.ROLE_MODE.MANUAL, IM.ROLE.DAMAGER)
            IM:Print(string.format(IM.L.CHAT_ROLE_MANUAL, IM:GetRoleLabel(IM.ROLE.DAMAGER, true)))
        else
            IM:Print(IM.L.CHAT_HELP_ROLE)
        end
    elseif cmd == "autocompact" then
        IM.db.autoCompactInInstance = not IM.db.autoCompactInInstance
        IM:Print(IM.db.autoCompactInInstance and IM.L.CHAT_AUTOCOMPACT_ON or IM.L.CHAT_AUTOCOMPACT_OFF)
    elseif cmd == "autoshow" then
        IM.db.autoShow = not IM.db.autoShow
        IM:Print(IM.db.autoShow and IM.L.CHAT_AUTOSHOW_ON or IM.L.CHAT_AUTOSHOW_OFF)
    elseif cmd == "autohide" then
        IM.db.autoHideOutside = not IM.db.autoHideOutside
        IM:Print(IM.db.autoHideOutside and IM.L.CHAT_AUTOHIDE_ON or IM.L.CHAT_AUTOHIDE_OFF)
    elseif cmd == "options" or cmd == "opt" or cmd == "config" or cmd == "settings" then
        if IM.OpenOptions then
            IM.OpenOptions()
        end
    elseif cmd == "theme" then
        local arg = rest and string.lower(rest:match("^%s*(.-)%s*$")) or ""
        local THEME_ALIASES = {
            grimoire = "GRIMOIRE",
            gold = "GRIMOIRE",
            ["or"] = "GRIMOIRE",
            midnight = "MIDNIGHT",
            void = "MIDNIGHT",
            codex = "CODEX",
            blizzard = "CODEX",
            stone = "STONE",
            pierre = "STONE",
            slate = "CLASSIC_SLATE",
            ardoise = "CLASSIC_SLATE",
            classic = "CLASSIC_SLATE",
            default = "GRIMOIRE",
        }
        local targetKey = THEME_ALIASES[arg]
        if not targetKey and IM.Theme and IM.Theme.Order then
            local curKey = (IM.db and IM.db.theme) or IM.DEFAULTS.theme
            local nextIdx = 1
            for idx, k in ipairs(IM.Theme.Order) do
                if k == curKey then
                    nextIdx = (idx % #IM.Theme.Order) + 1
                    break
                end
            end
            targetKey = IM.Theme.Order[nextIdx]
        end
        if targetKey and IM.UI and IM.UI.SetTheme then
            local applied = IM.UI:SetTheme(targetKey)
            IM:Print(string.format(IM.L.CHAT_THEME_SET, IM.Theme.GetLabel(applied)))
        end
    elseif cmd == "reset" then
        IM.UI:ResetPosition()
        IM:CheckCurrentInstance(false)
        IM:Print(IM.L.CHAT_RESET)
    elseif cmd == "help" or cmd == "?" then
        PrintHelp()
    else
        PrintHelp()
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
eventFrame:RegisterEvent("SPELL_DATA_LOAD_RESULT")
pcall(eventFrame.RegisterEvent, eventFrame, "GROUP_ROSTER_UPDATE")
pcall(eventFrame.RegisterEvent, eventFrame, "PLAYER_ROLES_ASSIGNED")
pcall(eventFrame.RegisterEvent, eventFrame, "PLAYER_SPECIALIZATION_CHANGED")
pcall(eventFrame.RegisterEvent, eventFrame, "ACTIVE_TALENT_GROUP_CHANGED")

eventFrame:SetScript("OnEvent", function(_, event, arg1, arg2)
    if event == "ADDON_LOADED" then
        if arg1 ~= addonName then
            return
        end
        InstanceMemoDB = CopyDefaults(InstanceMemoDB, IM.DEFAULTS)
        IM.db = InstanceMemoDB

        SLASH_INSTANCEMEMO1 = "/im"
        SLASH_INSTANCEMEMO2 = "/instancememo"
        SlashCmdList["INSTANCEMEMO"] = HandleSlashCommand

        if IM.Theme and IM.Theme.ApplyPreset then
            IM.Theme.ApplyPreset(IM.db.theme or IM.DEFAULTS.theme)
        end
        IM.UI:Init()
        if IM.InitOptions then
            IM.InitOptions()
        end
        if IM.InitBroker then
            IM.InitBroker()
        end
        IM:RefreshPlayerRole(false)
        IM:CheckCurrentInstance(false)
        if not IM.db or IM.db.chatNotifications ~= false then
            IM:Print(string.format(IM.L.CHAT_LOADED, IM.GetFlavorLabel()))
        end
    elseif event == "PLAYER_LOGIN" then
        if IM.InitBroker then
            IM.InitBroker()
        end
    elseif event == "PLAYER_ENTERING_WORLD" then
        IM:CheckCurrentInstance(false)
        if C_Timer and type(C_Timer.After) == "function" then
            C_Timer.After(0.5, function()
                IM:CheckCurrentInstance(false)
            end)
        end
    elseif event == "ZONE_CHANGED_NEW_AREA" then
        IM:CheckCurrentInstance(false)
    elseif event == "GROUP_ROSTER_UPDATE" or event == "PLAYER_ROLES_ASSIGNED" or event == "PLAYER_SPECIALIZATION_CHANGED" or event == "ACTIVE_TALENT_GROUP_CHANGED" then
        IM:RefreshPlayerRole(false)
        if IM.UI and IM.UI.Refresh then
            IM.UI:Refresh()
        end
    elseif event == "SPELL_DATA_LOAD_RESULT" then
        local spellID = arg1
        local success = arg2
        if success and spellID and IM.UI and IM.UI.RefreshSpellByID then
            IM.UI:RefreshSpellByID(spellID)
        end
    end
end)
