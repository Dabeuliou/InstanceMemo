local _, IM = ...

IM._requestedSpells = IM._requestedSpells or {}

function IM.IsSecret(val)
    if type(issecretvalue) == "function" then
        return issecretvalue(val) and true or false
    end
    return false
end

local function SafeValue(val)
    if IM.IsSecret(val) then
        return nil
    end
    return val
end

function IM.DetectClientFlavor()
    if WOW_PROJECT_ID ~= nil then
        if WOW_PROJECT_FOREVER ~= nil and WOW_PROJECT_ID == WOW_PROJECT_FOREVER then
            return IM.FLAVOR.FOREVER
        end
        if WOW_PROJECT_CAMELOT ~= nil and WOW_PROJECT_ID == WOW_PROJECT_CAMELOT then
            return IM.FLAVOR.FOREVER
        end
    end

    if type(GetBuildInfo) == "function" then
        local _, _, _, tocVersion = GetBuildInfo()
        tocVersion = SafeValue(tocVersion)
        if type(tocVersion) == "number" and tocVersion >= 16000 and tocVersion < 20000 then
            return IM.FLAVOR.FOREVER
        end
    end

    return IM.FLAVOR.RETAIL
end

IM.ClientFlavor = IM.DetectClientFlavor()

function IM.GetFlavorLabel()
    if IM.ClientFlavor == IM.FLAVOR.FOREVER then
        return IM.L.FLAVOR_FOREVER
    end
    return IM.L.FLAVOR_RETAIL
end

function IM.GetSafeInstanceInfo()
    if type(GetInstanceInfo) ~= "function" then
        return {
            inInstance = false,
            name = nil,
            instanceType = "none",
            difficultyName = nil,
            instanceID = nil,
        }
    end

    local name, instanceType, _, difficultyName, _, _, _, instanceID = GetInstanceInfo()
    name = SafeValue(name)
    instanceType = SafeValue(instanceType) or "none"
    difficultyName = SafeValue(difficultyName)
    instanceID = tonumber(SafeValue(instanceID))

    local inInstance = (instanceType == "party" or instanceType == "raid")
    return {
        inInstance = inInstance,
        name = name,
        instanceType = instanceType,
        difficultyName = difficultyName,
        instanceID = instanceID,
    }
end

function IM.RequestSpellData(spellID)
    if type(spellID) ~= "number" or spellID <= 0 then
        return
    end
    if IM._requestedSpells[spellID] then
        return
    end
    IM._requestedSpells[spellID] = true

    if C_Spell and type(C_Spell.RequestLoadSpellData) == "function" then
        pcall(C_Spell.RequestLoadSpellData, spellID)
    end
end

function IM.GetSpellDisplayInfo(spellID, fallbackName, fallbackIcon)
    local resolvedName = nil
    local resolvedIcon = nil
    local isLoaded = false

    if type(spellID) == "number" and spellID > 0 and C_Spell then
        if type(C_Spell.GetSpellInfo) == "function" then
            local ok, info = pcall(C_Spell.GetSpellInfo, spellID)
            if ok and type(info) == "table" and not IM.IsSecret(info) then
                local n = SafeValue(info.name)
                local icon = SafeValue(info.iconID)
                if type(n) == "string" and n ~= "" then
                    resolvedName = n
                    isLoaded = true
                end
                if type(icon) == "number" and icon > 0 then
                    resolvedIcon = icon
                end
            end
        end

        if not resolvedName and type(C_Spell.GetSpellName) == "function" then
            local ok, n = pcall(C_Spell.GetSpellName, spellID)
            if ok then
                n = SafeValue(n)
                if type(n) == "string" and n ~= "" then
                    resolvedName = n
                    isLoaded = true
                end
            end
        end

        if not resolvedIcon and type(C_Spell.GetSpellTexture) == "function" then
            local ok, icon = pcall(C_Spell.GetSpellTexture, spellID)
            if ok then
                icon = SafeValue(icon)
                if type(icon) == "number" and icon > 0 then
                    resolvedIcon = icon
                elseif type(icon) == "string" and icon ~= "" then
                    resolvedIcon = icon
                end
            end
        end

        if not isLoaded then
            IM.RequestSpellData(spellID)
        end
    end

    if not resolvedName then
        local fb = IM.GetLocalized(fallbackName)
        if fb ~= "" then
            resolvedName = fb
        else
            resolvedName = "Spell #" .. tostring(spellID or "?")
        end
    end

    if not resolvedIcon then
        resolvedIcon = fallbackIcon or IM.FALLBACK_ICON_ID
    end

    return resolvedName, resolvedIcon, isLoaded
end

function IM.GetSafePlayerRole()
    if type(UnitGroupRolesAssigned) == "function" then
        local ok, role = pcall(UnitGroupRolesAssigned, "player")
        if ok then
            role = SafeValue(role)
            if role == IM.ROLE.TANK or role == IM.ROLE.HEALER or role == IM.ROLE.DAMAGER then
                return role, "GROUP"
            end
        end
    end

    if type(GetSpecialization) == "function" and type(GetSpecializationRole) == "function" then
        local okSpec, specIndex = pcall(GetSpecialization)
        if okSpec then
            specIndex = SafeValue(specIndex)
            if type(specIndex) == "number" and specIndex > 0 then
                local okRole, specRole = pcall(GetSpecializationRole, specIndex)
                if okRole then
                    specRole = SafeValue(specRole)
                    if specRole == IM.ROLE.TANK or specRole == IM.ROLE.HEALER or specRole == IM.ROLE.DAMAGER then
                        return specRole, "SPEC"
                    end
                end
            end
        end
    end

    return nil, "NONE"
end

local spellTooltip = nil

function IM.GetSpellTooltip()
    if spellTooltip then
        return spellTooltip
    end
    if type(CreateFrame) == "function" and UIParent then
        local ok, tip = pcall(CreateFrame, "GameTooltip", "InstanceMemoSpellTooltip", UIParent, "GameTooltipTemplate")
        if ok and tip then
            if tip.SetFrameStrata then
                tip:SetFrameStrata("TOOLTIP")
            end
            if tip.SetClampedToScreen then
                tip:SetClampedToScreen(true)
            end
            spellTooltip = tip
            return spellTooltip
        end
    end
    return GameTooltip
end

function IM.IsSpellTooltipOwnedBy(owner)
    local tip = spellTooltip or GameTooltip
    if not tip or not owner then
        return false
    end
    return tip:IsShown() and tip:GetOwner() == owner
end

function IM.ShowSpellTooltip(owner, entry, activeRole)
    if IM.db and IM.db.showTooltips == false then
        return
    end
    local tip = IM.GetSpellTooltip()
    if not tip or not owner or not entry then
        return
    end

    if tip ~= GameTooltip and GameTooltip and GameTooltip:IsShown() then
        GameTooltip:Hide()
    end

    tip:SetOwner(owner, "ANCHOR_RIGHT")
    tip:ClearLines()

    if type(entry.spellID) == "number" and entry.spellID > 0 then
        pcall(tip.SetSpellByID, tip, entry.spellID)
    end

    if tip:NumLines() == 0 then
        local spellName = IM.GetSpellDisplayInfo(entry.spellID, entry.fallbackName, entry.fallbackIcon)
        tip:SetText(spellName, 1, 1, 1)
    end

    tip:AddLine(" ")
    tip:AddLine(IM.L.TOOLTIP_HEADER, 0.22, 0.74, 0.97)

    local casterText = IM.GetLocalized(entry.caster)
    if entry.isBoss then
        casterText = casterText .. " (" .. IM.L.TAG_BOSS .. ")"
    end
    tip:AddLine(string.format(IM.L.TOOLTIP_CASTER, casterText), 0.90, 0.90, 0.92, true)

    local actionDesc = IM.L.ACTION_KICK_DESC
    local ar, ag, ab = 0.22, 0.74, 0.97
    if entry.action == IM.ACTION.STOP then
        actionDesc = IM.L.ACTION_STOP_DESC
        ar, ag, ab = 0.75, 0.52, 0.99
    elseif entry.action == IM.ACTION.STEAL then
        actionDesc = IM.L.ACTION_STEAL_DESC
        ar, ag, ab = 0.13, 0.83, 0.93
    elseif entry.action == IM.ACTION.PURGE then
        actionDesc = IM.L.ACTION_PURGE_DESC
        ar, ag, ab = 0.20, 0.84, 0.62
    end
    tip:AddLine(string.format(IM.L.TOOLTIP_ACTION, actionDesc), ar, ag, ab, true)

    local prioLabel = IM.L.PRIO_HIGH_FULL
    local pr, pg, pb = 0.98, 0.57, 0.24
    if entry.priority == IM.PRIORITY.CRITICAL then
        prioLabel = IM.L.PRIO_CRITICAL_FULL
        pr, pg, pb = 0.94, 0.27, 0.27
    elseif entry.priority == IM.PRIORITY.UTILITY then
        prioLabel = IM.L.PRIO_UTILITY_FULL
        pr, pg, pb = 0.98, 0.80, 0.15
    end
    tip:AddLine(string.format(IM.L.TOOLTIP_PRIORITY, prioLabel), pr, pg, pb, true)

    local noteText = (IM.GetEntryNote and IM:GetEntryNote(entry, activeRole)) or IM.GetLocalized(entry.note)
    if noteText ~= "" then
        tip:AddLine(string.format(IM.L.TOOLTIP_NOTE, noteText), 0.75, 0.78, 0.84, true)
    end

    if type(entry.roles) == "table" and #entry.roles > 0 and IM.GetRoleLabel then
        local roleNames = {}
        for _, r in ipairs(entry.roles) do
            table.insert(roleNames, IM:GetRoleLabel(r, true))
        end
        tip:AddLine(string.format(IM.L.TOOLTIP_ROLES, table.concat(roleNames, ", ")), 0.72, 0.76, 0.83, true)
    end

    if type(entry.spellID) == "number" and entry.spellID > 0 then
        tip:AddLine(string.format(IM.L.TOOLTIP_SPELL_ID, entry.spellID), 0.52, 0.56, 0.63)
    end

    tip:Show()
end

function IM.HideSpellTooltip()
    if spellTooltip then
        spellTooltip:Hide()
    elseif GameTooltip then
        GameTooltip:Hide()
    end
end
