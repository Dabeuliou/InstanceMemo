local _, IM = ...

local fallbackCache = {}

local function IsSafeNumber(val)
    return type(val) == "number" and (not IM.IsSecret or not IM.IsSecret(val)) and val > 0
end

local function IsSafeText(val)
    return type(val) == "string" and (not IM.IsSecret or not IM.IsSecret(val)) and val ~= ""
end

local function CollectEncounterAbilities(journalInstanceID)
    local collected = {}
    local seenSpells = {}

    if type(EJ_SelectInstance) ~= "function" or type(EJ_GetEncounterInfoByIndex) ~= "function" then
        return collected
    end
    if not C_EncounterJournal or type(C_EncounterJournal.GetSectionInfo) ~= "function" then
        return collected
    end

    local okSelect = pcall(EJ_SelectInstance, journalInstanceID)
    if not okSelect then
        return collected
    end

    for encIdx = 1, 15 do
        if #collected >= 12 then
            break
        end

        local okEnc, encName, _, _, rootSectionID = pcall(EJ_GetEncounterInfoByIndex, encIdx, journalInstanceID)
        if not okEnc or not encName then
            break
        end

        local safeBossName = IsSafeText(encName) and encName or "Boss"
        if IsSafeNumber(rootSectionID) then
            local stack = { rootSectionID }
            local visited = {}
            local steps = 0

            while #stack > 0 and steps < 120 and #collected < 12 do
                steps = steps + 1
                local secID = table.remove(stack)
                if IsSafeNumber(secID) and not visited[secID] then
                    visited[secID] = true

                    local okSec, secInfo = pcall(C_EncounterJournal.GetSectionInfo, secID)
                    if okSec and type(secInfo) == "table" then
                        if IsSafeNumber(secInfo.siblingSectionID) then
                            table.insert(stack, secInfo.siblingSectionID)
                        end
                        if IsSafeNumber(secInfo.firstChildSectionID) then
                            table.insert(stack, secInfo.firstChildSectionID)
                        end

                        local spellID = secInfo.spellID
                        if IsSafeNumber(spellID) and not seenSpells[spellID] then
                            local isInterrupt = false
                            local isDeadly = false

                            if type(C_EncounterJournal.GetSectionIconFlags) == "function" then
                                local okFlags, flags = pcall(C_EncounterJournal.GetSectionIconFlags, secID)
                                if okFlags and type(flags) == "table" then
                                    for _, flag in ipairs(flags) do
                                        if flag == 6 then
                                            isInterrupt = true
                                        elseif flag == 3 then
                                            isDeadly = true
                                        end
                                    end
                                end
                            end

                            if isInterrupt or isDeadly then
                                seenSpells[spellID] = true
                                local title = IsSafeText(secInfo.title) and secInfo.title or ("Spell #" .. tostring(spellID))
                                local icon = IsSafeNumber(secInfo.abilityIcon) and secInfo.abilityIcon or IM.FALLBACK_ICON_ID
                                table.insert(collected, {
                                    spellID = spellID,
                                    fallbackIcon = icon,
                                    fallbackName = title,
                                    caster = safeBossName,
                                    isBoss = true,
                                    action = isInterrupt and IM.ACTION.KICK or IM.ACTION.STOP,
                                    priority = isInterrupt and IM.PRIORITY.CRITICAL or IM.PRIORITY.HIGH,
                                    note = isInterrupt and IM.L.JOURNAL_FALLBACK_NOTE_INTERRUPT or IM.L.JOURNAL_FALLBACK_NOTE_DEADLY,
                                    roles = { IM.ROLE.TANK, IM.ROLE.HEALER, IM.ROLE.DAMAGER },
                                })
                            end
                        end
                    end
                end
            end
        end
    end

    return collected
end

function IM:TryBuildJournalFallback(liveInfo)
    if self.ClientFlavor ~= IM.FLAVOR.RETAIL then
        return nil
    end
    if type(liveInfo) ~= "table" or not liveInfo.inInstance or not IsSafeNumber(liveInfo.instanceID) then
        return nil
    end
    if fallbackCache[liveInfo.instanceID] then
        return fallbackCache[liveInfo.instanceID]
    end
    if type(InCombatLockdown) == "function" and InCombatLockdown() then
        return nil
    end
    if EncounterJournal and type(EncounterJournal.IsShown) == "function" and EncounterJournal:IsShown() then
        return nil
    end
    if not C_Map or type(C_Map.GetBestMapForUnit) ~= "function" or type(EJ_GetInstanceForMap) ~= "function" then
        return nil
    end

    local okMap, mapID = pcall(C_Map.GetBestMapForUnit, "player")
    if not okMap or not IsSafeNumber(mapID) then
        return nil
    end

    local okInst, journalInstanceID = pcall(EJ_GetInstanceForMap, mapID)
    if not okInst or not IsSafeNumber(journalInstanceID) then
        return nil
    end

    local okBuild, abilities = pcall(CollectEncounterAbilities, journalInstanceID)
    if not okBuild or type(abilities) ~= "table" or #abilities == 0 then
        return nil
    end

    local ejName = nil
    if type(EJ_GetInstanceInfo) == "function" then
        local okName, resolvedName = pcall(EJ_GetInstanceInfo, journalInstanceID)
        if okName and IsSafeText(resolvedName) then
            ejName = resolvedName
        end
    end

    local def = {
        id = "ej_fallback_" .. tostring(liveInfo.instanceID),
        flavor = IM.FLAVOR.RETAIL,
        expansion = IM.EXPANSION.MIDNIGHT,
        instanceID = liveInfo.instanceID,
        instanceType = (liveInfo.instanceType == "raid") and "raid" or "party",
        order = 900,
        isDynamicFallback = true,
        name = ejName or (IsSafeText(liveInfo.name) and liveInfo.name) or ("Instance " .. tostring(liveInfo.instanceID)),
        subtitle = IM.L.JOURNAL_FALLBACK_SUBTITLE,
        interrupts = abilities,
    }

    fallbackCache[liveInfo.instanceID] = def
    self:RegisterInstance(def)
    return def
end
