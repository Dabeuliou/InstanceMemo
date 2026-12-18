local _, IM = ...

IM._instancesById = IM._instancesById or {}
IM._instancesList = IM._instancesList or {}
IM._byFlavorAndMapId = IM._byFlavorAndMapId or {
    [IM.FLAVOR.RETAIL] = {},
    [IM.FLAVOR.FOREVER] = {},
}

function IM:RegisterInstance(def)
    if type(def) ~= "table" or not def.id then
        return
    end

    if not self._instancesById[def.id] then
        table.insert(self._instancesList, def)
    end
    self._instancesById[def.id] = def

    local function indexMapId(mapId)
        if type(mapId) ~= "number" or mapId <= 0 then
            return
        end
        if def.flavor == IM.FLAVOR.ALL then
            self._byFlavorAndMapId[IM.FLAVOR.RETAIL][mapId] = def
            self._byFlavorAndMapId[IM.FLAVOR.FOREVER][mapId] = def
        elseif self._byFlavorAndMapId[def.flavor] then
            self._byFlavorAndMapId[def.flavor][mapId] = def
        end
    end

    indexMapId(def.instanceID)
    if type(def.instanceIDs) == "table" then
        for _, extraId in ipairs(def.instanceIDs) do
            indexMapId(extraId)
        end
    end
end

function IM:GetExpansionLabel(expKey)
    if not expKey then
        return ""
    end
    local key = "EXP_" .. tostring(expKey)
    local label = IM.L[key]
    if label == key then
        return tostring(expKey)
    end
    return label
end

function IM:GetExpansionShortLabel(expKey)
    if not expKey then
        return ""
    end
    local key = "EXP_SHORT_" .. tostring(expKey)
    local label = IM.L[key]
    if label == key then
        return self:GetExpansionLabel(expKey)
    end
    return label
end

function IM:GetAvailableExpansions()
    local seen = {}
    local list = {}
    local activeFlavor = self.ClientFlavor

    for _, def in ipairs(self._instancesList) do
        if not def.isPreview and def.expansion and (def.flavor == activeFlavor or def.flavor == IM.FLAVOR.ALL) then
            if not seen[def.expansion] then
                seen[def.expansion] = true
                table.insert(list, def.expansion)
            end
        end
    end

    table.sort(list, function(a, b)
        local oa = IM.EXPANSION_ORDER[a] or 500
        local ob = IM.EXPANSION_ORDER[b] or 500
        if oa ~= ob then
            return oa < ob
        end
        return IM:GetExpansionLabel(a) < IM:GetExpansionLabel(b)
    end)

    return list
end

local function MatchesSearchQuery(def, lowerQuery)
    if not lowerQuery or lowerQuery == "" then
        return true
    end
    local localizedName = string.lower(IM.GetLocalized(def.name) or "")
    if string.find(localizedName, lowerQuery, 1, true) then
        return true
    end
    if type(def.name) == "table" then
        if def.name.enUS and string.find(string.lower(def.name.enUS), lowerQuery, 1, true) then
            return true
        end
        if def.name.frFR and string.find(string.lower(def.name.frFR), lowerQuery, 1, true) then
            return true
        end
    end
    if def.id and string.find(string.lower(def.id), lowerQuery, 1, true) then
        return true
    end
    if def.instanceID and string.find(tostring(def.instanceID), lowerQuery, 1, true) then
        return true
    end
    if def.expansion then
        local expLabel = string.lower(IM:GetExpansionLabel(def.expansion) or "")
        if string.find(expLabel, lowerQuery, 1, true) then
            return true
        end
    end
    return false
end

local ACCENT_MAP = {
    ["À"] = "a", ["Á"] = "a", ["Â"] = "a", ["Ã"] = "a", ["Ä"] = "a", ["Å"] = "a",
    ["à"] = "a", ["á"] = "a", ["â"] = "a", ["ã"] = "a", ["ä"] = "a", ["å"] = "a",
    ["Æ"] = "ae", ["æ"] = "ae",
    ["Ç"] = "c", ["ç"] = "c",
    ["È"] = "e", ["É"] = "e", ["Ê"] = "e", ["Ë"] = "e",
    ["è"] = "e", ["é"] = "e", ["ê"] = "e", ["ë"] = "e",
    ["Ì"] = "i", ["Í"] = "i", ["Î"] = "i", ["Ï"] = "i",
    ["ì"] = "i", ["í"] = "i", ["î"] = "i", ["ï"] = "i",
    ["Ñ"] = "n", ["ñ"] = "n",
    ["Ò"] = "o", ["Ó"] = "o", ["Ô"] = "o", ["Õ"] = "o", ["Ö"] = "o", ["Ø"] = "o",
    ["ò"] = "o", ["ó"] = "o", ["ô"] = "o", ["õ"] = "o", ["ö"] = "o", ["ø"] = "o",
    ["Œ"] = "oe", ["œ"] = "oe",
    ["Ù"] = "u", ["Ú"] = "u", ["Û"] = "u", ["Ü"] = "u",
    ["ù"] = "u", ["ú"] = "u", ["û"] = "u", ["ü"] = "u",
    ["Ý"] = "y", ["Ÿ"] = "y", ["ý"] = "y", ["ÿ"] = "y",
    ["’"] = "'",
}

local function NormalizeSortKey(str)
    if type(str) ~= "string" or str == "" then
        return ""
    end
    local normalized = str:gsub("[\192-\255][\128-\191]*", function(ch)
        return ACCENT_MAP[ch] or ch
    end)
    return string.lower(normalized)
end

function IM:GetActiveClientInstances(opts)
    local result = {}
    local activeFlavor = self.ClientFlavor
    local typeFilter = opts and opts.typeFilter or "ALL"
    local expFilter = opts and opts.expansion or "ALL"
    local rawSearch = opts and opts.search or nil
    local lowerSearch = rawSearch and string.lower((rawSearch:match("^%s*(.-)%s*$") or "")) or ""

    for _, def in ipairs(self._instancesList) do
        if def.flavor == activeFlavor or def.flavor == IM.FLAVOR.ALL then
            local keep = true

            if typeFilter == "party" then
                keep = (not def.isPreview) and (def.instanceType == "party")
            elseif typeFilter == "raid" then
                keep = (not def.isPreview) and (def.instanceType == "raid")
            end

            if keep and expFilter and expFilter ~= "ALL" then
                keep = (not def.isPreview) and (def.expansion == expFilter)
            end

            if keep and lowerSearch ~= "" then
                keep = MatchesSearchQuery(def, lowerSearch)
            end

            if keep then
                table.insert(result, def)
            end
        end
    end

    table.sort(result, function(a, b)
        local prevA = a.isPreview and 0 or 1
        local prevB = b.isPreview and 0 or 1
        if prevA ~= prevB then
            return prevA < prevB
        end

        local expA = IM.EXPANSION_ORDER[a.expansion] or 500
        local expB = IM.EXPANSION_ORDER[b.expansion] or 500
        if expA ~= expB then
            return expA < expB
        end

        local typeA = (a.instanceType == "raid") and 2 or 1
        local typeB = (b.instanceType == "raid") and 2 or 1
        if typeA ~= typeB then
            return typeA < typeB
        end

        if typeA == 2 then
            local orderA = a.order or 500
            local orderB = b.order or 500
            if orderA ~= orderB then
                return orderA < orderB
            end
        end

        local nameA = NormalizeSortKey(IM.GetLocalized(a.name))
        local nameB = NormalizeSortKey(IM.GetLocalized(b.name))
        if nameA ~= nameB then
            return nameA < nameB
        end

        return tostring(a.id or "") < tostring(b.id or "")
    end)

    return result
end

function IM:FindByInstanceID(instanceID)
    if type(instanceID) ~= "number" then
        return nil
    end
    local flavorMap = self._byFlavorAndMapId[self.ClientFlavor]
    return flavorMap and flavorMap[instanceID] or nil
end

function IM:GetById(id)
    if not id then
        return nil
    end
    return self._instancesById[id]
end

function IM:GetPreviewInstance()
    return self._instancesById["preview"]
end

function IM:GetInstanceTypeLabel(instanceDef)
    if not instanceDef then
        return ""
    end
    if instanceDef.isPreview or instanceDef.instanceType == "preview" then
        return IM.L.TYPE_PREVIEW
    elseif instanceDef.instanceType == "raid" then
        return IM.L.TYPE_RAID
    end
    return IM.L.TYPE_PARTY
end

function IM:GetRoleLabel(role, full)
    if role == IM.ROLE.TANK then
        return IM.L.ROLE_TANK
    elseif role == IM.ROLE.HEALER then
        return full and IM.L.ROLE_HEALER_FULL or IM.L.ROLE_HEALER
    elseif role == IM.ROLE.DAMAGER then
        return IM.L.ROLE_DAMAGER
    end
    return IM.L.ROLE_ALL
end

function IM:EntryMatchesRole(entry, activeRole)
    if not activeRole or activeRole == IM.ROLE.ALL then
        return true
    end
    if type(entry.roles) ~= "table" or #entry.roles == 0 then
        return true
    end
    for _, role in ipairs(entry.roles) do
        if role == activeRole then
            return true
        end
    end
    return false
end

function IM:GetEntryNote(entry, activeRole)
    if not entry then
        return ""
    end
    if activeRole and activeRole ~= IM.ROLE.ALL and type(entry.roleNotes) == "table" and entry.roleNotes[activeRole] then
        return IM.GetLocalized(entry.roleNotes[activeRole])
    end
    return IM.GetLocalized(entry.note)
end

function IM:GetSortedInterrupts(instanceDef, activeRole)
    local out = {}
    if not instanceDef or type(instanceDef.interrupts) ~= "table" then
        return out, 0
    end

    local totalCount = #instanceDef.interrupts
    for idx, entry in ipairs(instanceDef.interrupts) do
        if self:EntryMatchesRole(entry, activeRole) then
            table.insert(out, { entry = entry, index = idx })
        end
    end

    table.sort(out, function(a, b)
        local prioA = IM.PRIORITY_ORDER[a.entry.priority] or 99
        local prioB = IM.PRIORITY_ORDER[b.entry.priority] or 99
        if prioA ~= prioB then
            return prioA < prioB
        end

        local bossA = a.entry.isBoss and 0 or 1
        local bossB = b.entry.isBoss and 0 or 1
        if bossA ~= bossB then
            return bossA < bossB
        end

        return a.index < b.index
    end)

    local sorted = {}
    for _, item in ipairs(out) do
        table.insert(sorted, item.entry)
    end
    return sorted, totalCount
end
