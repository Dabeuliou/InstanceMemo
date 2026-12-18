local _, IM = ...

IM.UI = IM.UI or {}

local BASE_ROW_HEIGHT = 44
local ICON_SIZE = 28
local COMPACT_ROW_HEIGHT = 28
local COMPACT_ICON_SIZE = 20

function IM.UI.CreateRow(parent)
    local Colors = IM.Theme.Colors

    local row = CreateFrame("Button", nil, parent, "BackdropTemplate")
    row:SetHeight(BASE_ROW_HEIGHT)
    IM.Theme.ApplyBackdrop(row, Colors.rowBg, Colors.rowBorder, 1)

    local prioBar = row:CreateTexture(nil, "ARTWORK")
    prioBar:SetWidth(3)
    prioBar:SetPoint("TOPLEFT", row, "TOPLEFT", 1, -1)
    prioBar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 1, 1)
    prioBar:SetColorTexture(Colors.accentRed[1], Colors.accentRed[2], Colors.accentRed[3], 1)

    local iconFrame = CreateFrame("Frame", nil, row, "BackdropTemplate")
    iconFrame:SetSize(ICON_SIZE + 2, ICON_SIZE + 2)
    iconFrame:SetPoint("TOPLEFT", prioBar, "TOPRIGHT", 6, -7)
    IM.Theme.ApplyBackdrop(iconFrame, { 0, 0, 0, 1 }, Colors.rowBorder, 1)

    local icon = iconFrame:CreateTexture(nil, "ARTWORK")
    icon:SetPoint("TOPLEFT", iconFrame, "TOPLEFT", 1, -1)
    icon:SetPoint("BOTTOMRIGHT", iconFrame, "BOTTOMRIGHT", -1, 1)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    icon:SetTexture(IM.FALLBACK_ICON_ID)

    local prioBadge = CreateFrame("Frame", nil, row, "BackdropTemplate")
    prioBadge:SetSize(40, 16)
    prioBadge:SetPoint("TOPRIGHT", row, "TOPRIGHT", -6, -6)
    IM.Theme.ApplyBackdrop(prioBadge, Colors.panelBg, Colors.frameBorder, 1)

    local prioText = prioBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    prioText:SetPoint("CENTER", prioBadge, "CENTER", 0, 0)

    local actionBadge = CreateFrame("Frame", nil, row, "BackdropTemplate")
    actionBadge:SetSize(46, 16)
    actionBadge:SetPoint("RIGHT", prioBadge, "LEFT", -4, 0)
    IM.Theme.ApplyBackdrop(actionBadge, Colors.panelBg, Colors.frameBorder, 1)

    local actionText = actionBadge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    actionText:SetPoint("CENTER", actionBadge, "CENTER", 0, 0)

    local spellNameText = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    spellNameText:SetPoint("TOPLEFT", iconFrame, "TOPRIGHT", 8, 1)
    spellNameText:SetPoint("RIGHT", actionBadge, "LEFT", -6, 0)
    spellNameText:SetJustifyH("LEFT")
    spellNameText:SetWordWrap(false)
    spellNameText:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)

    local casterText = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    casterText:SetPoint("TOPLEFT", spellNameText, "BOTTOMLEFT", 0, -3)
    casterText:SetPoint("RIGHT", row, "RIGHT", -8, 0)
    casterText:SetJustifyH("LEFT")
    casterText:SetWordWrap(false)
    casterText:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)

    local noteText = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    noteText:SetPoint("TOPLEFT", casterText, "BOTTOMLEFT", 0, -4)
    noteText:SetPoint("RIGHT", row, "RIGHT", -8, 0)
    noteText:SetJustifyH("LEFT")
    noteText:SetWordWrap(true)
    noteText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)

    row:SetScript("OnEnter", function(self)
        local hoverAlpha = math.min(1.0, math.max(0.32, (Colors.rowHoverBg[4] or 0.95) * (self.bgAlphaRatio or 1)))
        self:SetBackdropColor(Colors.rowHoverBg[1], Colors.rowHoverBg[2], Colors.rowHoverBg[3], hoverAlpha)
        if self.entry then
            IM.ShowSpellTooltip(self, self.entry, self.activeRole)
        end
    end)

    row:SetScript("OnLeave", function(self)
        self:ApplyOpacity(self.bgAlphaRatio)
        IM.HideSpellTooltip()
    end)

    local function ApplyRowLayout(isCompact)
        if isCompact then
            local rb = Colors.rowBorder
            row:SetBackdropBorderColor(rb[1], rb[2], rb[3], (rb[4] or 0.45) * 0.65)
            iconFrame:SetSize(COMPACT_ICON_SIZE + 2, COMPACT_ICON_SIZE + 2)
            iconFrame:ClearAllPoints()
            iconFrame:SetPoint("LEFT", prioBar, "RIGHT", 4, 0)

            prioBadge:Hide()

            actionBadge:SetSize(40, 15)
            actionBadge:ClearAllPoints()
            actionBadge:SetPoint("RIGHT", row, "RIGHT", -4, 0)

            spellNameText:SetFontObject("GameFontHighlightSmall")
            spellNameText:ClearAllPoints()
            spellNameText:SetPoint("TOPLEFT", iconFrame, "TOPRIGHT", 5, 0)
            spellNameText:SetPoint("RIGHT", actionBadge, "LEFT", -4, 0)

            casterText:ClearAllPoints()
            casterText:SetPoint("BOTTOMLEFT", iconFrame, "BOTTOMRIGHT", 5, 0)
            casterText:SetPoint("RIGHT", actionBadge, "LEFT", -4, 0)

            noteText:SetText("")
            noteText:Hide()
        else
            local rb = Colors.rowBorder
            row:SetBackdropBorderColor(rb[1], rb[2], rb[3], rb[4] or 0.7)
            iconFrame:SetSize(ICON_SIZE + 2, ICON_SIZE + 2)
            iconFrame:ClearAllPoints()
            iconFrame:SetPoint("TOPLEFT", prioBar, "TOPRIGHT", 6, -7)

            prioBadge:Show()

            actionBadge:SetSize(46, 16)
            actionBadge:ClearAllPoints()
            actionBadge:SetPoint("RIGHT", prioBadge, "LEFT", -4, 0)

            spellNameText:SetFontObject("GameFontNormal")
            spellNameText:ClearAllPoints()
            spellNameText:SetPoint("TOPLEFT", iconFrame, "TOPRIGHT", 8, 1)
            spellNameText:SetPoint("RIGHT", actionBadge, "LEFT", -6, 0)

            casterText:ClearAllPoints()
            casterText:SetPoint("TOPLEFT", spellNameText, "BOTTOMLEFT", 0, -3)
            casterText:SetPoint("RIGHT", row, "RIGHT", -8, 0)
        end
    end

    function row:RefreshSpellDisplay()
        if not self.entry then
            return
        end
        local spellName, iconID = IM.GetSpellDisplayInfo(self.entry.spellID, self.entry.fallbackName, self.entry.fallbackIcon)
        spellNameText:SetText(spellName)
        icon:SetTexture(iconID)
    end

    function row:UpdateWidth(rowWidth)
        if rowWidth and rowWidth > 0 then
            self:SetWidth(rowWidth)
        end

        if self.isCompact then
            self:SetHeight(COMPACT_ROW_HEIGHT)
            return COMPACT_ROW_HEIGHT
        end

        local finalHeight = BASE_ROW_HEIGHT
        local note = self.entry and ((IM.GetEntryNote and IM:GetEntryNote(self.entry, self.activeRole)) or IM.GetLocalized(self.entry.note)) or ""
        if note ~= "" then
            local availableNoteWidth = math.max(120, (rowWidth or self:GetWidth() or 300) - 52)
            noteText:SetWidth(availableNoteWidth)
            noteText:SetText(note)
            noteText:Show()
            local measured = math.ceil(noteText:GetStringHeight() or 12)
            finalHeight = BASE_ROW_HEIGHT + measured + 5
        else
            noteText:SetText("")
            noteText:Hide()
        end

        self:SetHeight(finalHeight)
        return finalHeight
    end

    function row:ApplyOpacity(bgAlphaRatio)
        self.bgAlphaRatio = math.max(0.0, math.min(1.0, bgAlphaRatio ~= nil and bgAlphaRatio or 1))
        local bg = self.baseBg or Colors.rowBg
        self:SetBackdropColor(bg[1], bg[2], bg[3], (bg[4] or 0.85) * self.bgAlphaRatio)
        local rb = Colors.rowBorder
        local borderScale = self.isCompact and 0.65 or 1.0
        self:SetBackdropBorderColor(rb[1], rb[2], rb[3], (rb[4] or 0.70) * borderScale * self.bgAlphaRatio)
        if self.entry and self.entry.isBoss then
            local gold = Colors.textGold
            iconFrame:SetBackdropBorderColor(gold[1], gold[2], gold[3], math.max(0.35, 0.90 * self.bgAlphaRatio))
        else
            iconFrame:SetBackdropBorderColor(rb[1], rb[2], rb[3], math.max(0.25, 0.85 * self.bgAlphaRatio))
        end
    end

    function row:ApplyTheme()
        self.baseBg = self.isAlternate and Colors.rowAltBg or Colors.rowBg
        spellNameText:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
        casterText:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
        noteText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
        local alpha = (IM.UI and IM.UI.GetCurrentBgAlpha) and IM.UI:GetCurrentBgAlpha() or 1
        self:ApplyOpacity(alpha)
    end

    function row:SetEntry(entry, rowWidth, isAlternate, activeRole, isCompact)
        self.entry = entry
        self.activeRole = activeRole
        self.isAlternate = isAlternate and true or false
        self.isCompact = isCompact and true or false
        ApplyRowLayout(self.isCompact)
        self:ApplyTheme()

        local prioTheme = IM.Theme.Priority[entry.priority] or IM.Theme.Priority.HIGH
        prioBar:SetColorTexture(prioTheme.color[1], prioTheme.color[2], prioTheme.color[3], 1)
        prioBadge:SetBackdropColor(prioTheme.badgeBg[1], prioTheme.badgeBg[2], prioTheme.badgeBg[3], prioTheme.badgeBg[4])
        prioBadge:SetBackdropBorderColor(prioTheme.badgeBorder[1], prioTheme.badgeBorder[2], prioTheme.badgeBorder[3], prioTheme.badgeBorder[4])
        prioText:SetText(IM.L[prioTheme.labelKey])
        prioText:SetTextColor(prioTheme.color[1], prioTheme.color[2], prioTheme.color[3], 1)

        local actionTheme = IM.Theme.Action[entry.action] or IM.Theme.Action.KICK
        actionBadge:SetBackdropColor(actionTheme.badgeBg[1], actionTheme.badgeBg[2], actionTheme.badgeBg[3], actionTheme.badgeBg[4])
        actionBadge:SetBackdropBorderColor(actionTheme.badgeBorder[1], actionTheme.badgeBorder[2], actionTheme.badgeBorder[3], actionTheme.badgeBorder[4])
        actionText:SetText(IM.L[actionTheme.labelKey])
        actionText:SetTextColor(actionTheme.color[1], actionTheme.color[2], actionTheme.color[3], 1)

        self:RefreshSpellDisplay()

        local caster = IM.GetLocalized(entry.caster)
        if entry.isBoss then
            caster = "|cfffac83d[" .. IM.L.TAG_BOSS .. "]|r " .. caster
        end
        casterText:SetText(caster)

        return self:UpdateWidth(rowWidth)
    end

    return row
end
