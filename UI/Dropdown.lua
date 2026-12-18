local _, IM = ...

IM.UI = IM.UI or {}

local ITEM_HEIGHT = 24
local GROUP_HEADER_HEIGHT = 18
local MENU_PADDING = 5
local SEARCH_HEIGHT = 22
local FILTER_HEIGHT = 20
local MAX_SCROLL_HEIGHT = 260

function IM.UI.CreateDropdown(parent, width)
    local Colors = IM.Theme.Colors
    local container = CreateFrame("Button", nil, parent, "BackdropTemplate")
    container:SetSize(width or 260, 24)
    IM.Theme.ApplyBackdrop(container, Colors.dropdownBg, Colors.frameBorder, 1)

    local typeBadge = container:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    typeBadge:SetPoint("LEFT", container, "LEFT", 7, 0)
    typeBadge:SetTextColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 1)

    local arrow = container:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    arrow:SetPoint("RIGHT", container, "RIGHT", -7, 0)
    arrow:SetText("v")
    arrow:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)

    local label = container:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("LEFT", typeBadge, "RIGHT", 5, 0)
    label:SetPoint("RIGHT", arrow, "LEFT", -6, 0)
    label:SetJustifyH("LEFT")
    label:SetWordWrap(false)
    label:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)

    local catcher = CreateFrame("Button", nil, UIParent)
    catcher:SetAllPoints(UIParent)
    catcher:SetFrameStrata("DIALOG")
    catcher:Hide()

    local menu = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
    menu:SetFrameStrata("DIALOG")
    menu:SetFrameLevel(catcher:GetFrameLevel() + 5)
    menu:SetClampedToScreen(true)
    menu:EnableMouse(true)
    IM.Theme.ApplyBackdrop(menu, Colors.dropdownBg, Colors.accentBlue, 1)
    menu:Hide()

    -- Search bar
    local searchBoxBg = CreateFrame("Frame", nil, menu, "BackdropTemplate")
    searchBoxBg:SetHeight(SEARCH_HEIGHT)
    searchBoxBg:SetPoint("TOPLEFT", menu, "TOPLEFT", MENU_PADDING, -MENU_PADDING)
    searchBoxBg:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -MENU_PADDING, -MENU_PADDING)
    IM.Theme.ApplyBackdrop(searchBoxBg, Colors.panelBg, Colors.frameBorder, 1)

    local searchClearBtn = CreateFrame("Button", nil, searchBoxBg)
    searchClearBtn:SetSize(18, 18)
    searchClearBtn:SetPoint("RIGHT", searchBoxBg, "RIGHT", -3, 0)
    searchClearBtn:Hide()

    local searchClearText = searchClearBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    searchClearText:SetPoint("CENTER", 0, 0)
    searchClearText:SetText("x")
    searchClearText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)

    local searchPlaceholder = searchBoxBg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    searchPlaceholder:SetPoint("LEFT", searchBoxBg, "LEFT", 7, 0)
    searchPlaceholder:SetPoint("RIGHT", searchClearBtn, "LEFT", -4, 0)
    searchPlaceholder:SetJustifyH("LEFT")
    searchPlaceholder:SetWordWrap(false)
    searchPlaceholder:SetText(IM.L.DROPDOWN_SEARCH_PLACEHOLDER)
    searchPlaceholder:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 0.85)

    local searchBox = CreateFrame("EditBox", nil, searchBoxBg)
    searchBox:SetPoint("LEFT", searchBoxBg, "LEFT", 7, 0)
    searchBox:SetPoint("RIGHT", searchClearBtn, "LEFT", -4, 0)
    searchBox:SetPoint("TOP", searchBoxBg, "TOP", 0, -2)
    searchBox:SetPoint("BOTTOM", searchBoxBg, "BOTTOM", 0, 2)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject("GameFontHighlightSmall")
    searchBox:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)

    -- Filter bar
    local filterBar = CreateFrame("Frame", nil, menu)
    filterBar:SetHeight(FILTER_HEIGHT)
    filterBar:SetPoint("TOPLEFT", searchBoxBg, "BOTTOMLEFT", 0, -4)
    filterBar:SetPoint("TOPRIGHT", searchBoxBg, "BOTTOMRIGHT", 0, -4)

    local expFilterBtn = CreateFrame("Button", nil, filterBar, "BackdropTemplate")
    expFilterBtn:SetSize(96, FILTER_HEIGHT)
    expFilterBtn:SetPoint("RIGHT", filterBar, "RIGHT", 0, 0)
    IM.Theme.ApplyBackdrop(expFilterBtn, Colors.buttonBg, Colors.frameBorder, 1)

    expFilterBtn.text = expFilterBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    expFilterBtn.text:SetPoint("LEFT", expFilterBtn, "LEFT", 5, 0)
    expFilterBtn.text:SetPoint("RIGHT", expFilterBtn, "RIGHT", -5, 0)
    expFilterBtn.text:SetJustifyH("CENTER")
    expFilterBtn.text:SetWordWrap(false)
    expFilterBtn.text:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
    expFilterBtn:Hide()

    local expPicker = CreateFrame("Frame", nil, menu, "BackdropTemplate")
    expPicker:SetPoint("TOPLEFT", filterBar, "BOTTOMLEFT", 0, -4)
    expPicker:SetPoint("TOPRIGHT", filterBar, "BOTTOMRIGHT", 0, -4)
    expPicker:SetHeight(24)
    IM.Theme.ApplyBackdrop(expPicker, Colors.panelBg, Colors.frameBorder, 1)
    expPicker:Hide()

    local divider = menu:CreateTexture(nil, "ARTWORK")
    divider:SetHeight(1)
    divider:SetPoint("TOPLEFT", filterBar, "BOTTOMLEFT", 0, -4)
    divider:SetPoint("TOPRIGHT", filterBar, "BOTTOMRIGHT", 0, -4)
    divider:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.65)

    local scrollFrame = CreateFrame("ScrollFrame", nil, menu)
    scrollFrame:SetPoint("TOPLEFT", divider, "BOTTOMLEFT", 0, -3)
    scrollFrame:SetPoint("BOTTOMRIGHT", menu, "BOTTOMRIGHT", -MENU_PADDING, MENU_PADDING)
    scrollFrame:EnableMouseWheel(true)

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollFrame:SetScrollChild(scrollChild)

    local emptyLabel = scrollChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    emptyLabel:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 8, -8)
    emptyLabel:SetPoint("TOPRIGHT", scrollChild, "TOPRIGHT", -8, -8)
    emptyLabel:SetJustifyH("CENTER")
    emptyLabel:SetText(IM.L.DROPDOWN_NO_RESULTS)
    emptyLabel:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    emptyLabel:Hide()

    local itemPool = {}
    local headerPool = {}
    local chipPool = {}
    local typeButtons = {}
    local selectedId = nil
    local liveId = nil
    local onSelectCallback = nil
    local activeTypeFilter = "ALL"
    local activeExpansion = "ALL"
    local activeSearch = ""
    local isExpPickerOpen = false

    local function CloseMenu()
        if searchBox and searchBox.ClearFocus then
            searchBox:ClearFocus()
        end
        isExpPickerOpen = false
        expPicker:Hide()
        menu:Hide()
        catcher:Hide()
        arrow:SetText("v")
    end

    catcher:SetScript("OnClick", CloseMenu)
    container:SetScript("OnHide", CloseMenu)

    local function GetOrCreateHeader(index)
        local hdr = headerPool[index]
        if hdr then
            return hdr
        end

        hdr = CreateFrame("Frame", nil, scrollChild)
        hdr:SetHeight(GROUP_HEADER_HEIGHT)

        hdr.text = hdr:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        hdr.text:SetPoint("LEFT", hdr, "LEFT", 6, 0)
        hdr.text:SetPoint("RIGHT", hdr, "RIGHT", -6, 0)
        hdr.text:SetJustifyH("LEFT")
        hdr.text:SetWordWrap(false)
        hdr.text:SetTextColor(Colors.textAmber[1], Colors.textAmber[2], Colors.textAmber[3], 0.95)

        hdr.line = hdr:CreateTexture(nil, "ARTWORK")
        hdr.line:SetHeight(1)
        hdr.line:SetPoint("BOTTOMLEFT", hdr, "BOTTOMLEFT", 4, 1)
        hdr.line:SetPoint("BOTTOMRIGHT", hdr, "BOTTOMRIGHT", -4, 1)
        hdr.line:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.45)

        headerPool[index] = hdr
        return hdr
    end

    local function GetOrCreateItem(index)
        local btn = itemPool[index]
        if btn then
            return btn
        end

        btn = CreateFrame("Button", nil, scrollChild, "BackdropTemplate")
        btn:SetHeight(ITEM_HEIGHT)
        IM.Theme.ApplyBackdrop(btn, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, 0)

        btn.typeText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        btn.typeText:SetPoint("LEFT", btn, "LEFT", 6, 0)
        btn.typeText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)

        btn.liveText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        btn.liveText:SetPoint("RIGHT", btn, "RIGHT", -6, 0)
        btn.liveText:SetTextColor(Colors.textGreen[1], Colors.textGreen[2], Colors.textGreen[3], 1)

        btn.nameText = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        btn.nameText:SetPoint("LEFT", btn.typeText, "RIGHT", 5, 0)
        btn.nameText:SetPoint("RIGHT", btn.liveText, "LEFT", -6, 0)
        btn.nameText:SetJustifyH("LEFT")
        btn.nameText:SetWordWrap(false)

        btn:SetScript("OnEnter", function(self)
            self:SetBackdropColor(Colors.rowHoverBg[1], Colors.rowHoverBg[2], Colors.rowHoverBg[3], Colors.rowHoverBg[4])
        end)

        btn:SetScript("OnLeave", function(self)
            if self.isSelected then
                self:SetBackdropColor(Colors.dropdownSelectedBg[1], Colors.dropdownSelectedBg[2], Colors.dropdownSelectedBg[3], Colors.dropdownSelectedBg[4])
            else
                self:SetBackdropColor(0, 0, 0, 0)
            end
        end)

        btn:SetScript("OnClick", function(self)
            local def = self.instanceDef
            CloseMenu()
            if def and onSelectCallback then
                onSelectCallback(def)
            end
        end)

        itemPool[index] = btn
        return btn
    end

    local function UpdateFilterVisuals(availableExps)
        for _, tbtn in ipairs(typeButtons) do
            local isActive = (tbtn.filterKey == activeTypeFilter)
            if isActive then
                tbtn:SetBackdropColor(Colors.dropdownSelectedBg[1], Colors.dropdownSelectedBg[2], Colors.dropdownSelectedBg[3], Colors.dropdownSelectedBg[4])
                tbtn:SetBackdropBorderColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 0.9)
                tbtn.text:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
            else
                tbtn:SetBackdropColor(Colors.buttonBg[1], Colors.buttonBg[2], Colors.buttonBg[3], Colors.buttonBg[4])
                tbtn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.85)
                tbtn.text:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
            end
        end

        if #availableExps >= 2 then
            expFilterBtn:Show()
            local suffix = isExpPickerOpen and " ^" or " v"
            if activeExpansion == "ALL" then
                expFilterBtn.text:SetText(IM.L.DROPDOWN_FILTER_ALL_EXPANSIONS .. suffix)
                expFilterBtn:SetBackdropColor(Colors.buttonBg[1], Colors.buttonBg[2], Colors.buttonBg[3], Colors.buttonBg[4])
                expFilterBtn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.85)
                expFilterBtn.text:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
            else
                expFilterBtn.text:SetText(IM:GetExpansionShortLabel(activeExpansion) .. suffix)
                expFilterBtn:SetBackdropColor(Colors.dropdownSelectedBg[1], Colors.dropdownSelectedBg[2], Colors.dropdownSelectedBg[3], Colors.dropdownSelectedBg[4])
                expFilterBtn:SetBackdropBorderColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 0.9)
                expFilterBtn.text:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
            end
        else
            isExpPickerOpen = false
            expFilterBtn:Hide()
        end
    end

    local PopulateMenu

    local function GetOrCreateChip(index)
        local chipBtn = chipPool[index]
        if chipBtn then
            return chipBtn
        end

        chipBtn = CreateFrame("Button", nil, expPicker, "BackdropTemplate")
        chipBtn:SetHeight(18)
        IM.Theme.ApplyBackdrop(chipBtn, Colors.buttonBg, Colors.frameBorder, 1)

        chipBtn.text = chipBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        chipBtn.text:SetPoint("LEFT", chipBtn, "LEFT", 4, 0)
        chipBtn.text:SetPoint("RIGHT", chipBtn, "RIGHT", -4, 0)
        chipBtn.text:SetJustifyH("CENTER")
        chipBtn.text:SetWordWrap(false)

        chipBtn:SetScript("OnClick", function(self)
            activeExpansion = self.expKey or "ALL"
            isExpPickerOpen = false
            PopulateMenu()
        end)

        chipPool[index] = chipBtn
        return chipBtn
    end

    local function LayoutExpansionPicker(availableExps, contentWidth)
        for _, chipBtn in ipairs(chipPool) do
            chipBtn:Hide()
        end

        if not isExpPickerOpen or #availableExps < 2 then
            expPicker:Hide()
            divider:ClearAllPoints()
            divider:SetPoint("TOPLEFT", filterBar, "BOTTOMLEFT", 0, -4)
            divider:SetPoint("TOPRIGHT", filterBar, "BOTTOMRIGHT", 0, -4)
            return 0
        end

        local entries = { { key = "ALL", label = IM.L.DROPDOWN_FILTER_ALL_EXPANSIONS } }
        for _, expKey in ipairs(availableExps) do
            table.insert(entries, { key = expKey, label = IM:GetExpansionShortLabel(expKey) })
        end

        local cols = 3
        local pad = 4
        local gap = 4
        local chipW = math.floor((contentWidth - (pad * 2) - (gap * (cols - 1))) / cols)
        local chipH = 18

        for idx, item in ipairs(entries) do
            local rowIdx = math.floor((idx - 1) / cols)
            local colIdx = (idx - 1) % cols
            local chipBtn = GetOrCreateChip(idx)
            chipBtn.expKey = item.key
            chipBtn:SetSize(chipW, chipH)
            chipBtn:ClearAllPoints()
            chipBtn:SetPoint("TOPLEFT", expPicker, "TOPLEFT", pad + colIdx * (chipW + gap), -(pad + rowIdx * (chipH + gap)))
            chipBtn.text:SetText(item.label)

            if item.key == activeExpansion then
                chipBtn:SetBackdropColor(Colors.dropdownSelectedBg[1], Colors.dropdownSelectedBg[2], Colors.dropdownSelectedBg[3], Colors.dropdownSelectedBg[4])
                chipBtn:SetBackdropBorderColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 0.9)
                chipBtn.text:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
            else
                chipBtn:SetBackdropColor(Colors.buttonBg[1], Colors.buttonBg[2], Colors.buttonBg[3], Colors.buttonBg[4])
                chipBtn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.85)
                chipBtn.text:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
            end
            chipBtn:Show()
        end

        local totalRows = math.ceil(#entries / cols)
        local pickerH = (pad * 2) + (totalRows * chipH) + ((totalRows - 1) * gap)
        expPicker:SetHeight(pickerH)
        expPicker:Show()

        divider:ClearAllPoints()
        divider:SetPoint("TOPLEFT", expPicker, "BOTTOMLEFT", 0, -4)
        divider:SetPoint("TOPRIGHT", expPicker, "BOTTOMRIGHT", 0, -4)
        return pickerH + 4
    end

    local function BuildGroupedRows(instances)
        local rows = {}
        local previewDefs = {}
        local groups = {}
        local groupOrder = {}

        for _, def in ipairs(instances) do
            if def.isPreview then
                table.insert(previewDefs, def)
            else
                local expKey = def.expansion or "CLASSIC"
                local typeKey = (def.instanceType == "raid") and "raid" or "party"
                local groupKey = expKey .. ":" .. typeKey
                if not groups[groupKey] then
                    groups[groupKey] = {
                        expansion = expKey,
                        instanceType = typeKey,
                        items = {},
                    }
                    table.insert(groupOrder, groupKey)
                end
                table.insert(groups[groupKey].items, def)
            end
        end

        for _, def in ipairs(previewDefs) do
            table.insert(rows, { kind = "item", def = def })
        end

        for _, groupKey in ipairs(groupOrder) do
            local grp = groups[groupKey]
            local typeLabel = (grp.instanceType == "raid") and IM.L.DROPDOWN_FILTER_RAIDS or IM.L.DROPDOWN_FILTER_DUNGEONS
            local expLabel = IM:GetExpansionLabel(grp.expansion)
            local headerTitle = string.format(IM.L.DROPDOWN_GROUP_HEADER, expLabel, typeLabel, #grp.items)
            table.insert(rows, { kind = "header", text = headerTitle })
            for _, def in ipairs(grp.items) do
                table.insert(rows, { kind = "item", def = def })
            end
        end

        return rows
    end

    PopulateMenu = function()
        local availableExps = IM:GetAvailableExpansions()
        if activeExpansion ~= "ALL" then
            local found = false
            for _, expKey in ipairs(availableExps) do
                if expKey == activeExpansion then
                    found = true
                    break
                end
            end
            if not found then
                activeExpansion = "ALL"
            end
        end

        UpdateFilterVisuals(availableExps)

        local instances = IM:GetActiveClientInstances({
            typeFilter = activeTypeFilter,
            expansion = activeExpansion,
            search = activeSearch,
        })

        local menuWidth = math.max(container:GetWidth(), 280)
        local contentWidth = menuWidth - (MENU_PADDING * 2)
        local extraPickerHeight = LayoutExpansionPicker(availableExps, contentWidth)

        for _, btn in ipairs(itemPool) do
            btn:Hide()
        end
        for _, hdr in ipairs(headerPool) do
            hdr:Hide()
        end

        local rows = BuildGroupedRows(instances)
        local totalHeight = 0
        for _, row in ipairs(rows) do
            totalHeight = totalHeight + ((row.kind == "header") and GROUP_HEADER_HEIGHT or ITEM_HEIGHT)
        end

        local isEmpty = (#rows == 0)
        if isEmpty then
            totalHeight = 32
            emptyLabel:Show()
        else
            emptyLabel:Hide()
        end

        local chromeHeight = MENU_PADDING + SEARCH_HEIGHT + 4 + FILTER_HEIGHT + extraPickerHeight + 4 + 1 + 3 + MENU_PADDING
        local visibleScrollHeight = math.min(MAX_SCROLL_HEIGHT, math.max(28, totalHeight))

        menu:SetSize(menuWidth, chromeHeight + visibleScrollHeight)
        menu:ClearAllPoints()
        menu:SetPoint("TOPLEFT", container, "BOTTOMLEFT", 0, -2)

        scrollChild:SetSize(contentWidth, math.max(visibleScrollHeight, totalHeight))
        scrollFrame:SetVerticalScroll(0)

        local yOffset = 0
        local itemIdx = 0
        local headerIdx = 0

        for _, row in ipairs(rows) do
            if row.kind == "header" then
                headerIdx = headerIdx + 1
                local hdr = GetOrCreateHeader(headerIdx)
                hdr:SetWidth(contentWidth)
                hdr:ClearAllPoints()
                hdr:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, -yOffset)
                hdr.text:SetText(row.text)
                hdr:Show()
                yOffset = yOffset + GROUP_HEADER_HEIGHT
            else
                itemIdx = itemIdx + 1
                local def = row.def
                local btn = GetOrCreateItem(itemIdx)
                btn.instanceDef = def
                btn.isSelected = (def.id == selectedId)
                btn:SetWidth(contentWidth)
                btn:ClearAllPoints()
                btn:SetPoint("TOPLEFT", scrollChild, "TOPLEFT", 0, -yOffset)

                local typeLabel = "[" .. IM:GetInstanceTypeLabel(def) .. "]"
                btn.typeText:SetText(typeLabel)

                if def.isPreview then
                    btn.typeText:SetTextColor(Colors.accentViolet[1], Colors.accentViolet[2], Colors.accentViolet[3], 1)
                elseif def.instanceType == "raid" then
                    btn.typeText:SetTextColor(Colors.accentOrange[1], Colors.accentOrange[2], Colors.accentOrange[3], 1)
                else
                    btn.typeText:SetTextColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 1)
                end

                btn.nameText:SetText(IM.GetLocalized(def.name))
                if btn.isSelected then
                    btn.nameText:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
                    btn:SetBackdropColor(Colors.dropdownSelectedBg[1], Colors.dropdownSelectedBg[2], Colors.dropdownSelectedBg[3], Colors.dropdownSelectedBg[4])
                else
                    btn.nameText:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
                    btn:SetBackdropColor(0, 0, 0, 0)
                end

                if liveId and def.id == liveId then
                    btn.liveText:SetText("[" .. IM.L.TAG_LIVE .. "]")
                    btn.liveText:Show()
                else
                    btn.liveText:SetText("")
                    btn.liveText:Hide()
                end

                btn:Show()
                yOffset = yOffset + ITEM_HEIGHT
            end
        end
    end

    scrollFrame:SetScript("OnMouseWheel", function(self, delta)
        local maxScroll = math.max(0, scrollChild:GetHeight() - self:GetHeight())
        local nextVal = math.max(0, math.min(maxScroll, self:GetVerticalScroll() - delta * ITEM_HEIGHT))
        self:SetVerticalScroll(nextVal)
    end)

    local filterSpecs = {
        { key = "ALL", label = IM.L.DROPDOWN_FILTER_ALL, width = 44 },
        { key = "party", label = IM.L.DROPDOWN_FILTER_DUNGEONS, width = 62 },
        { key = "raid", label = IM.L.DROPDOWN_FILTER_RAIDS, width = 48 },
    }
    local prevBtn = nil
    for _, spec in ipairs(filterSpecs) do
        local filterBtn = CreateFrame("Button", nil, filterBar, "BackdropTemplate")
        filterBtn:SetSize(spec.width, FILTER_HEIGHT)
        if prevBtn then
            filterBtn:SetPoint("LEFT", prevBtn, "RIGHT", 4, 0)
        else
            filterBtn:SetPoint("LEFT", filterBar, "LEFT", 0, 0)
        end
        IM.Theme.ApplyBackdrop(filterBtn, Colors.buttonBg, Colors.frameBorder, 1)

        filterBtn.filterKey = spec.key
        filterBtn.text = filterBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        filterBtn.text:SetPoint("CENTER", 0, 0)
        filterBtn.text:SetText(spec.label)
        filterBtn.text:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)

        filterBtn:SetScript("OnClick", function(self)
            if activeTypeFilter ~= self.filterKey then
                activeTypeFilter = self.filterKey
                PopulateMenu()
            end
        end)

        table.insert(typeButtons, filterBtn)
        prevBtn = filterBtn
    end

    expFilterBtn:SetScript("OnClick", function()
        local exps = IM:GetAvailableExpansions()
        if #exps < 2 then
            return
        end
        isExpPickerOpen = not isExpPickerOpen
        PopulateMenu()
    end)

    searchBox:SetScript("OnTextChanged", function(self)
        local txt = self:GetText() or ""
        activeSearch = txt
        if txt == "" then
            searchPlaceholder:Show()
            searchClearBtn:Hide()
        else
            searchPlaceholder:Hide()
            searchClearBtn:Show()
        end
        if menu:IsShown() then
            PopulateMenu()
        end
    end)

    searchBox:SetScript("OnEscapePressed", function(self)
        if (self:GetText() or "") ~= "" then
            self:SetText("")
        else
            CloseMenu()
        end
    end)

    searchBox:SetScript("OnEnterPressed", function(self)
        self:ClearFocus()
    end)

    searchClearBtn:SetScript("OnClick", function()
        searchBox:SetText("")
        searchBox:ClearFocus()
    end)

    container:SetScript("OnEnter", function(self)
        self:SetBackdropBorderColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 0.9)
    end)

    container:SetScript("OnLeave", function(self)
        self:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
    end)

    container:SetScript("OnClick", function()
        if menu:IsShown() then
            CloseMenu()
        else
            PopulateMenu()
            catcher:Show()
            menu:Show()
            arrow:SetText("^")
        end
    end)

    function container:SetSelected(instanceDef, currentLiveId)
        selectedId = instanceDef and instanceDef.id or nil
        liveId = currentLiveId
        if instanceDef then
            typeBadge:SetText("[" .. IM:GetInstanceTypeLabel(instanceDef) .. "]")
            if instanceDef.isPreview then
                typeBadge:SetTextColor(Colors.accentViolet[1], Colors.accentViolet[2], Colors.accentViolet[3], 1)
            elseif instanceDef.instanceType == "raid" then
                typeBadge:SetTextColor(Colors.accentOrange[1], Colors.accentOrange[2], Colors.accentOrange[3], 1)
            else
                typeBadge:SetTextColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 1)
            end
            label:SetText(IM.GetLocalized(instanceDef.name))
        else
            typeBadge:SetText("")
            label:SetText(string.format(IM.L.DROPDOWN_HEADER, IM.GetFlavorLabel()))
        end
    end

    function container:SetOnSelect(fn)
        onSelectCallback = fn
    end

    function container:Close()
        CloseMenu()
    end

    function container:ApplyTheme()
        container:SetBackdropColor(Colors.dropdownBg[1], Colors.dropdownBg[2], Colors.dropdownBg[3], Colors.dropdownBg[4])
        container:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
        arrow:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
        label:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)

        menu:SetBackdropColor(Colors.dropdownBg[1], Colors.dropdownBg[2], Colors.dropdownBg[3], Colors.dropdownBg[4])
        menu:SetBackdropBorderColor(Colors.accentTheme[1], Colors.accentTheme[2], Colors.accentTheme[3], 0.92)

        searchBoxBg:SetBackdropColor(Colors.panelBg[1], Colors.panelBg[2], Colors.panelBg[3], Colors.panelBg[4])
        searchBoxBg:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
        searchClearText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
        searchPlaceholder:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 0.85)
        searchBox:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)

        expPicker:SetBackdropColor(Colors.panelBg[1], Colors.panelBg[2], Colors.panelBg[3], Colors.panelBg[4])
        expPicker:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
        divider:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.65)
        emptyLabel:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)

        for _, hdr in ipairs(headerPool) do
            hdr.text:SetTextColor(Colors.textAmber[1], Colors.textAmber[2], Colors.textAmber[3], 0.95)
            hdr.line:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.45)
        end

        for _, btn in ipairs(itemPool) do
            btn.typeText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
            btn.liveText:SetTextColor(Colors.textGreen[1], Colors.textGreen[2], Colors.textGreen[3], 1)
            if btn.isSelected then
                btn:SetBackdropColor(Colors.dropdownSelectedBg[1], Colors.dropdownSelectedBg[2], Colors.dropdownSelectedBg[3], Colors.dropdownSelectedBg[4])
                btn.nameText:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
            else
                btn:SetBackdropColor(0, 0, 0, 0)
                btn.nameText:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
            end
        end

        UpdateFilterVisuals(IM:GetAvailableExpansions())
    end

    return container
end
