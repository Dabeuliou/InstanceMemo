local _, IM = ...

IM.UI = IM.UI or {}

local DEFAULT_WIDTH = 360
local DEFAULT_HEIGHT = 420
local MIN_WIDTH = 320
local MAX_WIDTH = 680
local MIN_HEIGHT = 220
local MAX_HEIGHT = 760
local COLLAPSED_HEIGHT = 30
local HEADER_HEIGHT = 30
local ROW_GAP = 4

local COMPACT_DEFAULT_WIDTH = 236
local COMPACT_MIN_WIDTH = 200
local COMPACT_MAX_WIDTH = 440
local COMPACT_MIN_HEIGHT = 90
local COMPACT_MAX_HEIGHT = 500
local COMPACT_AUTO_MAX_HEIGHT = 260
local COMPACT_HEADER_HEIGHT = 24
local COMPACT_ROW_GAP = 2

local mainFrame = nil
local uiRefs = {}
local rowPool = {}
local activeRows = {}

local function SetSimpleTooltip(widget, text)
    widget:SetScript("OnEnter", function(self)
        if not GameTooltip then
            return
        end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(text, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    widget:SetScript("OnLeave", function()
        if GameTooltip then
            GameTooltip:Hide()
        end
    end)
end

local function CreateHeaderButton(parent, labelText)
    local Colors = IM.Theme.Colors
    local btn = CreateFrame("Button", nil, parent, "BackdropTemplate")
    btn:SetSize(20, 20)
    IM.Theme.ApplyBackdrop(btn, Colors.buttonBg, Colors.frameBorder, 1)

    btn.text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    btn.text:SetPoint("CENTER", btn, "CENTER", 0, 0)
    btn.text:SetText(labelText)
    btn.text:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)

    btn:HookScript("OnEnter", function(self)
        self:SetBackdropColor(Colors.buttonHoverBg[1], Colors.buttonHoverBg[2], Colors.buttonHoverBg[3], Colors.buttonHoverBg[4])
    end)
    btn:HookScript("OnLeave", function(self)
        self:SetBackdropColor(Colors.buttonBg[1], Colors.buttonBg[2], Colors.buttonBg[3], Colors.buttonBg[4])
    end)

    return btn
end

local function CreateLegendDot(parent, color, textLabel)
    local dot = parent:CreateTexture(nil, "ARTWORK")
    dot:SetSize(7, 7)
    dot:SetColorTexture(color[1], color[2], color[3], 1)

    local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", dot, "RIGHT", 4, 0)
    fs:SetText(textLabel)
    fs:SetTextColor(IM.Theme.Colors.textMuted[1], IM.Theme.Colors.textMuted[2], IM.Theme.Colors.textMuted[3], 1)

    return dot, fs
end

local function GetOrCreateRow(index, scrollChild)
    local row = rowPool[index]
    if not row then
        row = IM.UI.CreateRow(scrollChild)
        rowPool[index] = row
    end
    return row
end

local function UpdateScrollThumb()
    local scrollFrame = uiRefs.scrollFrame
    local scrollChild = uiRefs.scrollChild
    local track = uiRefs.scrollTrack
    local thumb = uiRefs.scrollThumb
    if not scrollFrame or not scrollChild or not track or not thumb then
        return
    end

    local viewH = scrollFrame:GetHeight()
    local contentH = scrollChild:GetHeight()
    local maxScroll = math.max(0, contentH - viewH)

    if maxScroll <= 1 then
        track:Hide()
        return
    end

    track:Show()
    local trackH = track:GetHeight()
    local thumbH = math.max(20, math.floor((viewH / contentH) * trackH))
    thumb:SetHeight(thumbH)

    local curScroll = scrollFrame:GetVerticalScroll()
    local ratio = curScroll / maxScroll
    local offset = math.floor(ratio * (trackH - thumbH))
    thumb:ClearAllPoints()
    thumb:SetPoint("TOP", track, "TOP", 0, -offset)
end

local function PinTopLeft(frame)
    if not frame then
        return
    end
    local left, top = frame:GetLeft(), frame:GetTop()
    if left and top then
        frame:ClearAllPoints()
        frame:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", math.floor(left + 0.5), math.floor(top + 0.5))
    end
end

local function BuildMainFrame()
    local Colors = IM.Theme.Colors

    local f = CreateFrame("Frame", "InstanceMemoFrame", UIParent, "BackdropTemplate")
    f:SetSize(DEFAULT_WIDTH, DEFAULT_HEIGHT)
    f:SetFrameStrata("MEDIUM")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    IM.Theme.ApplyBackdrop(f, Colors.frameBg, Colors.frameBorder, 1)

    local isResizing = false
    local resizeStartMouseX = 0
    local resizeStartMouseY = 0
    local resizeStartW = DEFAULT_WIDTH
    local resizeStartH = DEFAULT_HEIGHT

    local function FinishResize()
        if not isResizing then
            return
        end
        isResizing = false
        f:SetScript("OnUpdate", nil)
        if IM.db then
            local isCompact = IM.db.compactMode and true or false
            local w = math.floor((f:GetWidth() or (isCompact and COMPACT_DEFAULT_WIDTH or DEFAULT_WIDTH)) + 0.5)
            local h = math.floor((f:GetHeight() or (isCompact and COMPACT_AUTO_MAX_HEIGHT or DEFAULT_HEIGHT)) + 0.5)
            if isCompact then
                IM.db.compactAutoHeight = false
                IM.db.compactWidth = math.max(COMPACT_MIN_WIDTH, math.min(COMPACT_MAX_WIDTH, w))
                IM.db.compactHeight = math.max(COMPACT_MIN_HEIGHT, math.min(COMPACT_MAX_HEIGHT, h))
            else
                IM.db.width = math.max(MIN_WIDTH, math.min(MAX_WIDTH, w))
                IM.db.height = math.max(MIN_HEIGHT, math.min(MAX_HEIGHT, h))
            end
        end
        IM.UI:SavePosition()
        IM.UI:Relayout(false)
    end

    local function OnResizeUpdate()
        if not isResizing then
            f:SetScript("OnUpdate", nil)
            return
        end
        if type(IsMouseButtonDown) == "function" and not IsMouseButtonDown("LeftButton") then
            FinishResize()
            return
        end

        local scale = f:GetEffectiveScale()
        if not scale or scale <= 0 then
            scale = 1
        end
        local cx, cy = GetCursorPosition()
        local dx = (cx / scale) - resizeStartMouseX
        local dy = resizeStartMouseY - (cy / scale)

        local isCompact = IM.db and IM.db.compactMode and true or false
        local minW = isCompact and COMPACT_MIN_WIDTH or MIN_WIDTH
        local maxW = isCompact and COMPACT_MAX_WIDTH or MAX_WIDTH
        local minH = isCompact and COMPACT_MIN_HEIGHT or MIN_HEIGHT
        local maxH = isCompact and COMPACT_MAX_HEIGHT or MAX_HEIGHT

        local newW = math.floor(resizeStartW + dx + 0.5)
        local newH = math.floor(resizeStartH + dy + 0.5)

        local frameScale = f:GetScale() or 1
        if frameScale <= 0 then
            frameScale = 1
        end
        local maxOnScreenW = math.max(minW, math.floor((((UIParent:GetWidth() or maxW) / frameScale) - (f:GetLeft() or 0)) + 0.5))
        local maxOnScreenH = math.max(minH, math.floor((f:GetTop() or maxH) + 0.5))

        newW = math.max(minW, math.min(math.min(maxW, maxOnScreenW), newW))
        newH = math.max(minH, math.min(math.min(maxH, maxOnScreenH), newH))

        local curW = math.floor((f:GetWidth() or 0) + 0.5)
        local curH = math.floor((f:GetHeight() or 0) + 0.5)
        if newW ~= curW or newH ~= curH then
            f:SetSize(newW, newH)
        end
    end

    f:SetScript("OnDragStart", function(self)
        if IM.db and not IM.db.locked then
            self:StartMoving()
        end
    end)

    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        IM.UI:SavePosition()
    end)

    f:SetScript("OnSizeChanged", function()
        if IM.db and not IM.db.collapsed and uiRefs.body and uiRefs.body:IsShown() then
            IM.UI:Relayout(false)
        end
    end)

    f:HookScript("OnHide", function()
        FinishResize()
        if IM.HideSpellTooltip then
            IM.HideSpellTooltip()
        end
    end)

    local corners = {}
    local cornerSpecs = {
        { "TOPLEFT", 1, -1, 10, 2 },
        { "TOPLEFT", 1, -1, 2, 10 },
        { "TOPRIGHT", -1, -1, 10, 2 },
        { "TOPRIGHT", -1, -1, 2, 10 },
        { "BOTTOMLEFT", 1, 1, 10, 2 },
        { "BOTTOMLEFT", 1, 1, 2, 10 },
        { "BOTTOMRIGHT", -1, 1, 10, 2 },
        { "BOTTOMRIGHT", -1, 1, 2, 10 },
    }
    for _, spec in ipairs(cornerSpecs) do
        local tex = f:CreateTexture(nil, "OVERLAY")
        tex:SetPoint(spec[1], f, spec[1], spec[2], spec[3])
        tex:SetSize(spec[4], spec[5])
        tex:SetColorTexture(Colors.cornerAccent[1], Colors.cornerAccent[2], Colors.cornerAccent[3], Colors.cornerAccent[4] or 0.95)
        table.insert(corners, tex)
    end
    uiRefs.corners = corners

    -- Header bar (always visible, acts as compact bar when collapsed)
    local header = CreateFrame("Frame", nil, f, "BackdropTemplate")
    header:SetHeight(HEADER_HEIGHT)
    header:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -1)
    header:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -1)
    IM.Theme.ApplyBackdrop(header, { 0, 0, 0, 0 }, { 0, 0, 0, 0 }, 0)
    uiRefs.header = header

    local headerGrad = header:CreateTexture(nil, "BACKGROUND")
    headerGrad:SetAllPoints(header)
    headerGrad:SetColorTexture(1, 1, 1, 1)
    uiRefs.headerGrad = headerGrad

    local headerDivider = header:CreateTexture(nil, "ARTWORK")
    headerDivider:SetHeight(1)
    headerDivider:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 0, 0)
    headerDivider:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, 0)
    headerDivider:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.9)
    uiRefs.headerDivider = headerDivider

    local closeBtn = CreateHeaderButton(header, "x")
    closeBtn:SetPoint("RIGHT", header, "RIGHT", -6, 0)
    SetSimpleTooltip(closeBtn, IM.L.BTN_CLOSE_TOOLTIP)
    closeBtn:SetScript("OnClick", function()
        IM.UI:SetVisible(false)
    end)
    uiRefs.closeBtn = closeBtn

    local lockBtn = CreateHeaderButton(header, "L")
    lockBtn:SetPoint("RIGHT", closeBtn, "LEFT", -4, 0)
    lockBtn:SetScript("OnClick", function()
        IM.UI:SetLocked(not (IM.db and IM.db.locked))
    end)
    uiRefs.lockBtn = lockBtn

    local collapseBtn = CreateHeaderButton(header, "-")
    collapseBtn:SetPoint("RIGHT", lockBtn, "LEFT", -4, 0)
    collapseBtn:SetScript("OnClick", function()
        IM.UI:SetCollapsed(not (IM.db and IM.db.collapsed))
    end)
    uiRefs.collapseBtn = collapseBtn

    local compactBtn = CreateHeaderButton(header, "C")
    compactBtn:SetPoint("RIGHT", collapseBtn, "LEFT", -4, 0)
    compactBtn:SetScript("OnClick", function()
        IM.UI:SetCompact(not (IM.db and IM.db.compactMode))
    end)
    uiRefs.compactBtn = compactBtn

    local optionsBtn = CreateHeaderButton(header, "")
    optionsBtn:SetPoint("RIGHT", compactBtn, "LEFT", -4, 0)
    optionsBtn.icon = optionsBtn:CreateTexture(nil, "ARTWORK")
    optionsBtn.icon:SetSize(13, 13)
    optionsBtn.icon:SetPoint("CENTER", optionsBtn, "CENTER", 0, 0)
    optionsBtn.icon:SetTexture("Interface\\Buttons\\UI-OptionsButton")
    SetSimpleTooltip(optionsBtn, IM.L.BTN_OPTIONS_TOOLTIP)
    optionsBtn:SetScript("OnClick", function()
        if IM.OpenOptions then
            IM.OpenOptions()
        end
    end)
    uiRefs.optionsBtn = optionsBtn

    local flavorPill = CreateFrame("Frame", nil, header, "BackdropTemplate")
    flavorPill:SetSize(48, 16)
    flavorPill:SetPoint("RIGHT", optionsBtn, "LEFT", -6, 0)
    IM.Theme.ApplyBackdrop(flavorPill, Colors.pillBg, Colors.pillBorder, 1)
    uiRefs.flavorPill = flavorPill

    local flavorText = flavorPill:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    flavorText:SetPoint("CENTER", flavorPill, "CENTER", 0, 0)
    flavorText:SetText(IM.GetFlavorLabel())
    flavorText:SetTextColor(Colors.pillText[1], Colors.pillText[2], Colors.pillText[3], 1)
    uiRefs.flavorText = flavorText

    local medallion = CreateFrame("Frame", nil, header, "BackdropTemplate")
    medallion:SetSize(18, 18)
    medallion:SetPoint("LEFT", header, "LEFT", 7, 0)
    IM.Theme.ApplyBackdrop(medallion, { 0, 0, 0, 1 }, Colors.cornerAccent, 1)
    medallion.icon = medallion:CreateTexture(nil, "ARTWORK")
    medallion.icon:SetPoint("TOPLEFT", medallion, "TOPLEFT", 1, -1)
    medallion.icon:SetPoint("BOTTOMRIGHT", medallion, "BOTTOMRIGHT", -1, 1)
    medallion.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    medallion.icon:SetTexture("Interface\\Icons\\INV_Misc_Note_01")
    uiRefs.medallion = medallion

    local titleText = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    titleText:SetPoint("LEFT", medallion, "RIGHT", 6, 0)
    titleText:SetPoint("RIGHT", flavorPill, "LEFT", -6, 0)
    titleText:SetJustifyH("LEFT")
    titleText:SetWordWrap(false)
    titleText:SetText(IM.L.ADDON_TITLE)
    titleText:SetTextColor(Colors.titleText[1], Colors.titleText[2], Colors.titleText[3], 1)
    uiRefs.titleText = titleText

    -- Body container (hidden when collapsed)
    local body = CreateFrame("Frame", nil, f)
    body:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 0, 0)
    body:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -1, 1)
    uiRefs.body = body

    -- Selector row
    local dropdown = IM.UI.CreateDropdown(body, DEFAULT_WIDTH - 20)
    dropdown:SetPoint("TOPLEFT", body, "TOPLEFT", 9, -8)
    dropdown:SetOnSelect(function(instanceDef)
        IM:SelectInstance(instanceDef.id, true)
    end)
    uiRefs.dropdown = dropdown

    local autoBtn = CreateFrame("Button", nil, body, "BackdropTemplate")
    autoBtn:SetSize(46, 24)
    autoBtn:SetPoint("TOPRIGHT", body, "TOPRIGHT", -9, -8)
    IM.Theme.ApplyBackdrop(autoBtn, { 0.08, 0.24, 0.16, 0.95 }, { 0.22, 0.72, 0.44, 0.9 }, 1)
    autoBtn.text = autoBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    autoBtn.text:SetPoint("CENTER", autoBtn, "CENTER", 0, 0)
    autoBtn.text:SetText(IM.L.TAG_AUTO)
    autoBtn.text:SetTextColor(Colors.textGreen[1], Colors.textGreen[2], Colors.textGreen[3], 1)
    SetSimpleTooltip(autoBtn, IM.L.BTN_AUTO_TOOLTIP)
    autoBtn:SetScript("OnClick", function()
        if IM.state.currentInstanceDef then
            IM:SelectInstance(IM.state.currentInstanceDef.id, false)
        end
    end)
    autoBtn:Hide()
    uiRefs.autoBtn = autoBtn

    -- Status / subtitle line
    local statusText = body:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusText:SetPoint("TOPLEFT", dropdown, "BOTTOMLEFT", 2, -6)
    statusText:SetPoint("TOPRIGHT", body, "TOPRIGHT", -10, -38)
    statusText:SetJustifyH("LEFT")
    statusText:SetWordWrap(false)
    uiRefs.statusText = statusText

    -- Role selector bar (Auto | All | Tank | Heal | DPS)
    local roleBar = CreateFrame("Frame", nil, body)
    roleBar:SetHeight(22)
    roleBar:SetPoint("TOPLEFT", body, "TOPLEFT", 9, -54)
    roleBar:SetPoint("TOPRIGHT", body, "TOPRIGHT", -9, -54)
    uiRefs.roleBar = roleBar

    local ROLE_KEYS = { "AUTO", "ALL", "TANK", "HEALER", "DAMAGER" }
    uiRefs.roleButtons = {}
    for _, roleKey in ipairs(ROLE_KEYS) do
        local roleTheme = IM.Theme.Role[roleKey]
        local btn = CreateFrame("Button", nil, roleBar, "BackdropTemplate")
        btn:SetHeight(20)
        IM.Theme.ApplyBackdrop(btn, Colors.buttonBg, Colors.frameBorder, 1)
        btn.roleKey = roleKey

        btn.text = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        btn.text:SetPoint("CENTER", btn, "CENTER", 0, 0)
        btn.text:SetText(IM.L[roleTheme.labelKey])
        btn.text:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)

        btn:SetScript("OnClick", function(self)
            if self.roleKey == "AUTO" then
                IM:SetRoleMode(IM.ROLE_MODE.AUTO)
            else
                IM:SetRoleMode(IM.ROLE_MODE.MANUAL, self.roleKey)
            end
        end)

        btn:SetScript("OnEnter", function(self)
            local rTheme = IM.Theme.Role[self.roleKey]
            self:SetBackdropBorderColor(rTheme.color[1], rTheme.color[2], rTheme.color[3], 1)
            if GameTooltip then
                GameTooltip:SetOwner(self, "ANCHOR_TOP")
                if self.roleKey == "AUTO" then
                    local detLabel = IM:GetRoleLabel(IM.state.detectedRole or IM.ROLE.ALL, true)
                    GameTooltip:SetText(string.format(IM.L.ROLE_TOOLTIP_AUTO, detLabel), 1, 1, 1, 1, true)
                else
                    GameTooltip:SetText(string.format(IM.L.ROLE_TOOLTIP_MANUAL, IM:GetRoleLabel(self.roleKey, true)), 1, 1, 1, 1, true)
                end
                GameTooltip:Show()
            end
        end)

        btn:SetScript("OnLeave", function()
            if GameTooltip then
                GameTooltip:Hide()
            end
            IM.UI:UpdateRoleButtons()
        end)

        table.insert(uiRefs.roleButtons, btn)
    end

    -- Compact legend bar
    local legendBar = CreateFrame("Frame", nil, body, "BackdropTemplate")
    legendBar:SetHeight(22)
    legendBar:SetPoint("TOPLEFT", body, "TOPLEFT", 9, -80)
    legendBar:SetPoint("TOPRIGHT", body, "TOPRIGHT", -9, -80)
    IM.Theme.ApplyBackdrop(legendBar, Colors.panelBg, { 0.17, 0.20, 0.26, 0.85 }, 1)
    uiRefs.legendBar = legendBar

    local kickTag = legendBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    kickTag:SetPoint("LEFT", legendBar, "LEFT", 5, 0)
    kickTag:SetText("[" .. IM.L.LEGEND_KICK .. "]")
    kickTag:SetTextColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 1)

    local stopTag = legendBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    stopTag:SetPoint("LEFT", kickTag, "RIGHT", 4, 0)
    stopTag:SetText("[" .. IM.L.LEGEND_STOP .. "]")
    stopTag:SetTextColor(Colors.accentViolet[1], Colors.accentViolet[2], Colors.accentViolet[3], 1)

    local stealTag = legendBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    stealTag:SetPoint("LEFT", stopTag, "RIGHT", 4, 0)
    stealTag:SetText("[" .. IM.L.LEGEND_STEAL .. "]")
    stealTag:SetTextColor(Colors.accentCyan[1], Colors.accentCyan[2], Colors.accentCyan[3], 1)

    local purgeTag = legendBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    purgeTag:SetPoint("LEFT", stealTag, "RIGHT", 4, 0)
    purgeTag:SetText("[" .. IM.L.LEGEND_PURGE .. "]")
    purgeTag:SetTextColor(Colors.accentTeal[1], Colors.accentTeal[2], Colors.accentTeal[3], 1)

    local dotCrit, lblCrit = CreateLegendDot(legendBar, Colors.accentRed, IM.L.LEGEND_CRITICAL)
    dotCrit:SetPoint("LEFT", purgeTag, "RIGHT", 8, 0)

    local dotUtil, lblUtil = CreateLegendDot(legendBar, Colors.accentYellow, IM.L.LEGEND_UTILITY)
    dotUtil:SetPoint("LEFT", lblCrit, "RIGHT", 6, 0)

    local dotHigh, lblHigh = CreateLegendDot(legendBar, Colors.accentOrange, IM.L.LEGEND_HIGH)
    dotHigh:SetPoint("LEFT", lblUtil, "RIGHT", 6, 0)
    uiRefs.legendLabels = { lblCrit, lblUtil, lblHigh }

    -- Footer bar
    local footer = CreateFrame("Frame", nil, body)
    footer:SetHeight(20)
    footer:SetPoint("BOTTOMLEFT", body, "BOTTOMLEFT", 9, 5)
    footer:SetPoint("BOTTOMRIGHT", body, "BOTTOMRIGHT", -9, 5)
    uiRefs.footer = footer

    local countText = footer:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    countText:SetPoint("LEFT", footer, "LEFT", 2, 0)
    countText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    uiRefs.countText = countText

    local hintText = footer:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hintText:SetPoint("RIGHT", footer, "RIGHT", -18, 0)
    hintText:SetText(IM.L.FOOTER_HINT)
    hintText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    uiRefs.hintText = hintText

    local resizeGrip = CreateFrame("Button", nil, body)
    resizeGrip:SetSize(16, 16)
    resizeGrip:SetPoint("BOTTOMRIGHT", body, "BOTTOMRIGHT", 0, 0)
    resizeGrip:SetFrameLevel(footer:GetFrameLevel() + 5)
    resizeGrip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    resizeGrip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
    resizeGrip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    resizeGrip:SetAlpha(0.7)
    SetSimpleTooltip(resizeGrip, IM.L.BTN_RESIZE_TOOLTIP)
    resizeGrip:HookScript("OnEnter", function(self)
        self:SetAlpha(1.0)
    end)
    resizeGrip:HookScript("OnLeave", function(self)
        self:SetAlpha(0.7)
    end)
    resizeGrip:SetScript("OnMouseDown", function(_, button)
        if button == "LeftButton" and IM.db and not IM.db.locked and not IM.db.collapsed then
            if uiRefs.dropdown then
                uiRefs.dropdown:Close()
            end
            PinTopLeft(f)
            local scale = f:GetEffectiveScale()
            if not scale or scale <= 0 then
                scale = 1
            end
            local cx, cy = GetCursorPosition()
            resizeStartMouseX = cx / scale
            resizeStartMouseY = cy / scale
            resizeStartW = f:GetWidth() or DEFAULT_WIDTH
            resizeStartH = f:GetHeight() or DEFAULT_HEIGHT
            isResizing = true
            f:SetScript("OnUpdate", OnResizeUpdate)
        end
    end)
    resizeGrip:SetScript("OnMouseUp", function(_, button)
        if button == "LeftButton" then
            FinishResize()
        end
    end)
    uiRefs.resizeGrip = resizeGrip

    -- Scroll container
    local scrollTrack = CreateFrame("Frame", nil, body, "BackdropTemplate")
    scrollTrack:SetWidth(6)
    scrollTrack:SetPoint("TOPRIGHT", legendBar, "BOTTOMRIGHT", 0, -6)
    scrollTrack:SetPoint("BOTTOMRIGHT", footer, "TOPRIGHT", 0, 4)
    IM.Theme.ApplyBackdrop(scrollTrack, { 0.08, 0.09, 0.12, 0.9 }, { 0, 0, 0, 0 }, 0)
    scrollTrack:Hide()
    uiRefs.scrollTrack = scrollTrack

    local scrollThumb = scrollTrack:CreateTexture(nil, "ARTWORK")
    scrollThumb:SetWidth(4)
    scrollThumb:SetPoint("TOP", scrollTrack, "TOP", 0, 0)
    scrollThumb:SetColorTexture(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 0.65)
    uiRefs.scrollThumb = scrollThumb

    local scrollFrame = CreateFrame("ScrollFrame", nil, body)
    scrollFrame:SetPoint("TOPLEFT", legendBar, "BOTTOMLEFT", 0, -6)
    scrollFrame:SetPoint("BOTTOMRIGHT", footer, "TOPRIGHT", -10, 4)
    scrollFrame:EnableMouseWheel(true)
    uiRefs.scrollFrame = scrollFrame

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(DEFAULT_WIDTH - 30, 1)
    scrollFrame:SetScrollChild(scrollChild)
    uiRefs.scrollChild = scrollChild

    scrollFrame:SetScript("OnMouseWheel", function(self, delta)
        local maxScroll = math.max(0, scrollChild:GetHeight() - self:GetHeight())
        local nextVal = math.max(0, math.min(maxScroll, self:GetVerticalScroll() - delta * 36))
        self:SetVerticalScroll(nextVal)
        UpdateScrollThumb()
    end)

    local emptyText = scrollFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    emptyText:SetPoint("CENTER", scrollFrame, "CENTER", 0, 10)
    emptyText:SetWidth(DEFAULT_WIDTH - 60)
    emptyText:SetJustifyH("CENTER")
    emptyText:SetText(IM.L.EMPTY_LIST)
    emptyText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    emptyText:Hide()
    uiRefs.emptyText = emptyText

    return f
end

function IM.UI:Init()
    if mainFrame then
        return
    end
    if IM.Theme and IM.Theme.ApplyPreset then
        IM.Theme.ApplyPreset((IM.db and IM.db.theme) or IM.DEFAULTS.theme)
    end
    mainFrame = BuildMainFrame()
    self:RestorePosition()
    self:ApplyTheme()
    self:ApplyState()
    self:Refresh()
end

function IM.UI:SavePosition()
    if not mainFrame or not IM.db then
        return
    end
    PinTopLeft(mainFrame)
    local point, _, relativePoint, x, y = mainFrame:GetPoint()
    if point then
        IM.db.point = point
        IM.db.relativePoint = relativePoint or point
        IM.db.x = math.floor((x or 0) + 0.5)
        IM.db.y = math.floor((y or 0) + 0.5)
    end
end

function IM.UI:RestorePosition()
    if not mainFrame or not IM.db then
        return
    end
    mainFrame:ClearAllPoints()
    mainFrame:SetPoint(
        IM.db.point or "CENTER",
        UIParent,
        IM.db.relativePoint or "CENTER",
        IM.db.x or 320,
        IM.db.y or 0
    )
end

function IM.UI:GetCurrentBgAlpha()
    if not IM.db then
        return 0.95
    end
    local pct = IM.db.compactMode and IM.db.compactBgAlpha or IM.db.bgAlpha
    return math.max(0.0, math.min(1.0, (pct ~= nil and pct or 95) / 100))
end

local function ApplyHeaderGradient(bgAlpha)
    local grad = uiRefs.headerGrad
    if not grad then
        return
    end
    local Colors = IM.Theme.Colors
    local top = Colors.headerGradTop or Colors.headerBg
    local bot = Colors.headerGradBottom or Colors.headerBg
    local alpha = math.max(0.0, math.min(1.0, bgAlpha ~= nil and bgAlpha or 1))
    grad:SetColorTexture(1, 1, 1, 1)
    local ok = false
    if type(CreateColor) == "function" and type(grad.SetGradient) == "function" then
        ok = pcall(grad.SetGradient, grad, "VERTICAL", CreateColor(bot[1], bot[2], bot[3], alpha), CreateColor(top[1], top[2], top[3], alpha))
    end
    if not ok then
        grad:SetColorTexture(top[1], top[2], top[3], alpha)
    end
end

function IM.UI:ApplyTheme()
    if not mainFrame then
        return
    end
    local Colors = IM.Theme.Colors
    local bgAlpha = self:GetCurrentBgAlpha()

    mainFrame:SetBackdropColor(Colors.frameBg[1], Colors.frameBg[2], Colors.frameBg[3], bgAlpha)
    mainFrame:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], (Colors.frameBorder[4] or 0.95) * bgAlpha)

    ApplyHeaderGradient(bgAlpha)
    if uiRefs.headerDivider then
        uiRefs.headerDivider:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.90 * bgAlpha)
    end

    if uiRefs.corners then
        local showCorners = IM.Theme.ActiveOrnate and true or false
        for _, tex in ipairs(uiRefs.corners) do
            if showCorners then
                tex:SetColorTexture(Colors.cornerAccent[1], Colors.cornerAccent[2], Colors.cornerAccent[3], (Colors.cornerAccent[4] or 0.95) * bgAlpha)
                tex:Show()
            else
                tex:Hide()
            end
        end
    end

    if uiRefs.medallion then
        uiRefs.medallion:SetBackdropBorderColor(Colors.cornerAccent[1], Colors.cornerAccent[2], Colors.cornerAccent[3], 0.95)
    end
    if uiRefs.titleText then
        uiRefs.titleText:SetTextColor(Colors.titleText[1], Colors.titleText[2], Colors.titleText[3], 1)
    end
    if uiRefs.flavorPill then
        uiRefs.flavorPill:SetBackdropColor(Colors.pillBg[1], Colors.pillBg[2], Colors.pillBg[3], (Colors.pillBg[4] or 0.80) * math.max(0.25, bgAlpha))
        uiRefs.flavorPill:SetBackdropBorderColor(Colors.pillBorder[1], Colors.pillBorder[2], Colors.pillBorder[3], (Colors.pillBorder[4] or 0.75) * math.max(0.25, bgAlpha))
    end
    if uiRefs.flavorText then
        uiRefs.flavorText:SetTextColor(Colors.pillText[1], Colors.pillText[2], Colors.pillText[3], 1)
    end

    for _, btn in ipairs({ uiRefs.optionsBtn, uiRefs.compactBtn, uiRefs.collapseBtn, uiRefs.lockBtn, uiRefs.closeBtn }) do
        if btn then
            btn:SetBackdropColor(Colors.buttonBg[1], Colors.buttonBg[2], Colors.buttonBg[3], Colors.buttonBg[4])
            btn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
            if btn.text then
                btn.text:SetTextColor(Colors.textPrimary[1], Colors.textPrimary[2], Colors.textPrimary[3], 1)
            end
        end
    end

    if uiRefs.legendBar then
        uiRefs.legendBar:SetBackdropColor(Colors.panelBg[1], Colors.panelBg[2], Colors.panelBg[3], (Colors.panelBg[4] or 0.95) * bgAlpha)
        uiRefs.legendBar:SetBackdropBorderColor(Colors.rowBorder[1], Colors.rowBorder[2], Colors.rowBorder[3], (Colors.rowBorder[4] or 0.70) * bgAlpha)
    end
    if uiRefs.legendLabels then
        for _, lbl in ipairs(uiRefs.legendLabels) do
            lbl:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
        end
    end
    if uiRefs.countText then
        uiRefs.countText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    end
    if uiRefs.hintText then
        uiRefs.hintText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    end
    if uiRefs.scrollTrack then
        uiRefs.scrollTrack:SetBackdropColor(Colors.panelBg[1], Colors.panelBg[2], Colors.panelBg[3], 0.90 * bgAlpha)
    end
    if uiRefs.scrollThumb then
        uiRefs.scrollThumb:SetColorTexture(Colors.accentTheme[1], Colors.accentTheme[2], Colors.accentTheme[3], 0.72)
    end
    if uiRefs.emptyText then
        uiRefs.emptyText:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
    end
    if uiRefs.dropdown and uiRefs.dropdown.ApplyTheme then
        uiRefs.dropdown:ApplyTheme()
    end

    self:UpdateRoleButtons()

    for _, row in ipairs(rowPool) do
        if row.ApplyTheme then
            row:ApplyTheme()
        end
    end
end

function IM.UI:SetTheme(themeKey)
    local applied = IM.Theme.ApplyPreset(themeKey)
    if IM.db then
        IM.db.theme = applied
    end
    self:ApplyTheme()
    self:ApplyState()
    self:Refresh()
    return applied
end

function IM.UI:ResetPosition()
    if not IM.db then
        return
    end
    IM.db.point = IM.DEFAULTS.point
    IM.db.relativePoint = IM.DEFAULTS.relativePoint
    IM.db.x = IM.DEFAULTS.x
    IM.db.y = IM.DEFAULTS.y
    IM.db.width = IM.DEFAULTS.width
    IM.db.height = IM.DEFAULTS.height
    IM.db.compactMode = IM.DEFAULTS.compactMode
    IM.db.compactWidth = IM.DEFAULTS.compactWidth
    IM.db.compactHeight = IM.DEFAULTS.compactHeight
    IM.db.compactAutoHeight = IM.DEFAULTS.compactAutoHeight
    IM.db.bgAlpha = IM.DEFAULTS.bgAlpha
    IM.db.compactBgAlpha = IM.DEFAULTS.compactBgAlpha
    IM.db.frameAlpha = IM.DEFAULTS.frameAlpha
    IM.db.scale = IM.DEFAULTS.scale
    IM.db.theme = IM.DEFAULTS.theme
    IM.db.showTooltips = IM.DEFAULTS.showTooltips
    IM.db.autoFullOutside = IM.DEFAULTS.autoFullOutside
    IM.db.autoRoleInInstance = IM.DEFAULTS.autoRoleInInstance
    IM.db.chatNotifications = IM.DEFAULTS.chatNotifications
    IM.db.roleMode = IM.DEFAULTS.roleMode
    IM.db.roleFilter = IM.DEFAULTS.roleFilter
    IM.db.locked = false
    IM.db.collapsed = false
    IM.db.visible = true
    if IM.Theme and IM.Theme.ApplyPreset then
        IM.Theme.ApplyPreset(IM.db.theme)
    end
    self:RestorePosition()
    self:ApplyTheme()
    self:ApplyState()
    self:Refresh()
end

function IM.UI:SetVisible(isVisible)
    if IM.db then
        IM.db.visible = isVisible and true or false
    end
    self:ApplyState()
end

function IM.UI:SetLocked(isLocked)
    if IM.db then
        IM.db.locked = isLocked and true or false
    end
    self:ApplyState()
end

function IM.UI:SetCollapsed(isCollapsed)
    if IM.db then
        IM.db.collapsed = isCollapsed and true or false
    end
    if uiRefs.dropdown then
        uiRefs.dropdown:Close()
    end
    if mainFrame and mainFrame:IsShown() then
        PinTopLeft(mainFrame)
    end
    self:ApplyState()
    if mainFrame and mainFrame:IsShown() then
        self:SavePosition()
    end
    self:UpdateHeaderTitle()
end

function IM.UI:SetCompact(isCompact)
    if IM.db then
        IM.db.compactMode = isCompact and true or false
    end
    if uiRefs.dropdown then
        uiRefs.dropdown:Close()
    end
    if mainFrame and mainFrame:IsShown() then
        PinTopLeft(mainFrame)
    end
    self:ApplyState()
    self:Refresh()
    if mainFrame and mainFrame:IsShown() then
        self:SavePosition()
    end
end

function IM.UI:UpdateHeaderTitle()
    if not uiRefs.titleText then
        return
    end
    local collapsed = IM.db and IM.db.collapsed
    local isCompact = IM.db and IM.db.compactMode
    local def = IM:GetDisplayedInstance()
    if collapsed and def then
        uiRefs.titleText:SetText(IM.L.ADDON_TITLE .. " — " .. IM.GetLocalized(def.name))
        uiRefs.flavorPill:Hide()
        if uiRefs.medallion then
            uiRefs.medallion:Hide()
        end
        if uiRefs.optionsBtn then
            uiRefs.optionsBtn:Hide()
        end
        uiRefs.titleText:ClearAllPoints()
        uiRefs.titleText:SetPoint("LEFT", uiRefs.titleText:GetParent(), "LEFT", 9, 0)
        uiRefs.titleText:SetPoint("RIGHT", uiRefs.compactBtn, "LEFT", -5, 0)
    elseif isCompact and def then
        local activeRole = IM:GetEffectiveRole()
        local label = IM.GetLocalized(def.name)
        if activeRole ~= IM.ROLE.ALL then
            label = label .. " (" .. IM:GetRoleLabel(activeRole, false) .. ")"
        end
        uiRefs.titleText:SetText(label)
        uiRefs.flavorPill:Hide()
        if uiRefs.medallion then
            uiRefs.medallion:Hide()
        end
        if uiRefs.optionsBtn then
            uiRefs.optionsBtn:Hide()
        end
        uiRefs.titleText:ClearAllPoints()
        uiRefs.titleText:SetPoint("LEFT", uiRefs.titleText:GetParent(), "LEFT", 8, 0)
        uiRefs.titleText:SetPoint("RIGHT", uiRefs.compactBtn, "LEFT", -5, 0)
    else
        uiRefs.titleText:SetText(IM.L.ADDON_TITLE)
        uiRefs.flavorPill:Show()
        if uiRefs.medallion then
            uiRefs.medallion:Show()
        end
        if uiRefs.optionsBtn then
            uiRefs.optionsBtn:Show()
        end
        uiRefs.titleText:ClearAllPoints()
        if uiRefs.medallion then
            uiRefs.titleText:SetPoint("LEFT", uiRefs.medallion, "RIGHT", 6, 0)
        else
            uiRefs.titleText:SetPoint("LEFT", uiRefs.titleText:GetParent(), "LEFT", 9, 0)
        end
        uiRefs.titleText:SetPoint("RIGHT", uiRefs.flavorPill, "LEFT", -6, 0)
    end
end

local ROLE_INLINE_ICONS = {
    TANK = "|TInterface\\Icons\\INV_Shield_06:11:11:0:0:64:64:6:58:6:58|t ",
    HEALER = "|TInterface\\Icons\\Spell_Holy_FlashHeal:11:11:0:0:64:64:6:58:6:58|t ",
    DAMAGER = "|TInterface\\Icons\\INV_Sword_04:11:11:0:0:64:64:6:58:6:58|t ",
}

function IM.UI:UpdateRoleButtons()
    if not uiRefs.roleButtons then
        return
    end
    local Colors = IM.Theme.Colors
    local roleMode = (IM.db and IM.db.roleMode) or IM.ROLE_MODE.AUTO
    local manualRole = (IM.db and IM.db.roleFilter) or IM.ROLE.ALL
    local detectedRole = IM.state and IM.state.detectedRole or nil
    local showIcons = ((mainFrame and mainFrame:GetWidth()) or DEFAULT_WIDTH) >= 345

    for _, btn in ipairs(uiRefs.roleButtons) do
        local key = btn.roleKey
        local rTheme = IM.Theme.Role[key]
        local isSelected = (roleMode == IM.ROLE_MODE.AUTO and key == "AUTO")
            or (roleMode == IM.ROLE_MODE.MANUAL and key == manualRole)

        if key == "AUTO" then
            if detectedRole and IM.GetRoleLabel then
                btn.text:SetText(IM.L.ROLE_AUTO .. " (" .. IM:GetRoleLabel(detectedRole, false) .. ")")
            else
                btn.text:SetText(IM.L.ROLE_AUTO)
            end
        else
            local iconPrefix = (showIcons and ROLE_INLINE_ICONS[key]) or ""
            btn.text:SetText(iconPrefix .. IM.L[rTheme.labelKey])
        end

        if isSelected then
            btn:SetBackdropColor(rTheme.activeBg[1], rTheme.activeBg[2], rTheme.activeBg[3], rTheme.activeBg[4])
            btn:SetBackdropBorderColor(rTheme.activeBorder[1], rTheme.activeBorder[2], rTheme.activeBorder[3], rTheme.activeBorder[4])
            btn.text:SetTextColor(rTheme.color[1], rTheme.color[2], rTheme.color[3], 1)
        else
            btn:SetBackdropColor(Colors.buttonBg[1], Colors.buttonBg[2], Colors.buttonBg[3], Colors.buttonBg[4])
            btn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
            btn.text:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
        end
    end
end

function IM.UI:Relayout(resetScroll)
    if not mainFrame or not uiRefs.scrollChild or not uiRefs.scrollFrame then
        return
    end

    local isCompact = IM.db and IM.db.compactMode and true or false
    local minW = isCompact and COMPACT_MIN_WIDTH or MIN_WIDTH
    local defaultW = isCompact and COMPACT_DEFAULT_WIDTH or DEFAULT_WIDTH
    local currentWidth = math.max(minW, math.floor((mainFrame:GetWidth() or defaultW) + 0.5))

    if not isCompact then
        if uiRefs.dropdown then
            if uiRefs.autoBtn and uiRefs.autoBtn:IsShown() then
                uiRefs.dropdown:SetWidth(currentWidth - 70)
            else
                uiRefs.dropdown:SetWidth(currentWidth - 20)
            end
        end

        if uiRefs.roleBar and uiRefs.roleButtons and #uiRefs.roleButtons > 0 then
            local count = #uiRefs.roleButtons
            local gap = 4
            local autoBonus = 18
            local totalW = math.max(200, currentWidth - 18)
            local baseW = math.floor((totalW - gap * (count - 1) - autoBonus) / count)
            local extra = totalW - (baseW * count + autoBonus + gap * (count - 1))
            local xOffset = 0
            for idx, btn in ipairs(uiRefs.roleButtons) do
                local w = baseW + (idx == 1 and autoBonus or 0) + (idx <= extra and 1 or 0)
                btn:SetWidth(w)
                btn:ClearAllPoints()
                btn:SetPoint("TOPLEFT", uiRefs.roleBar, "TOPLEFT", xOffset, 0)
                xOffset = xOffset + w + gap
            end
            self:UpdateRoleButtons()
        end
    end

    if uiRefs.emptyText then
        uiRefs.emptyText:SetWidth(math.max(120, currentWidth - (isCompact and 28 or 60)))
    end

    local rowGap = isCompact and COMPACT_ROW_GAP or ROW_GAP
    local rowWidth = isCompact and math.max(150, currentWidth - 18) or math.max(200, currentWidth - 30)
    uiRefs.scrollChild:SetWidth(rowWidth)

    local yOffset = 0
    for _, row in ipairs(activeRows) do
        local rowHeight = row:UpdateWidth(rowWidth)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", uiRefs.scrollChild, "TOPLEFT", 0, -yOffset)
        yOffset = yOffset + rowHeight + rowGap
    end

    if #activeRows == 0 then
        uiRefs.scrollChild:SetHeight(1)
    else
        uiRefs.scrollChild:SetHeight(math.max(1, yOffset - rowGap))
    end

    if resetScroll then
        uiRefs.scrollFrame:SetVerticalScroll(0)
    else
        local maxScroll = math.max(0, uiRefs.scrollChild:GetHeight() - uiRefs.scrollFrame:GetHeight())
        local curScroll = uiRefs.scrollFrame:GetVerticalScroll()
        if curScroll > maxScroll then
            uiRefs.scrollFrame:SetVerticalScroll(maxScroll)
        end
    end

    UpdateScrollThumb()
end

function IM.UI:ApplyState()
    if not mainFrame or not IM.db then
        return
    end

    local Colors = IM.Theme.Colors
    local isCompact = IM.db.compactMode and true or false

    if IM.db.visible then
        mainFrame:Show()
    else
        if uiRefs.dropdown then
            uiRefs.dropdown:Close()
        end
        mainFrame:Hide()
    end

    local targetScale = math.max(0.7, math.min(1.3, (IM.db.scale or 100) / 100))
    local oldScale = mainFrame:GetScale() or 1
    if math.abs(oldScale - targetScale) > 0.001 then
        local left, top = mainFrame:GetLeft(), mainFrame:GetTop()
        mainFrame:SetScale(targetScale)
        if left and top then
            mainFrame:ClearAllPoints()
            mainFrame:SetPoint(
                "TOPLEFT",
                UIParent,
                "BOTTOMLEFT",
                math.floor((left * oldScale / targetScale) + 0.5),
                math.floor((top * oldScale / targetScale) + 0.5)
            )
        end
    end

    local frameAlpha = math.max(0.10, math.min(1.0, (IM.db.frameAlpha ~= nil and IM.db.frameAlpha or 100) / 100))
    mainFrame:SetAlpha(frameAlpha)

    local bgAlpha = self:GetCurrentBgAlpha()
    mainFrame:SetBackdropColor(Colors.frameBg[1], Colors.frameBg[2], Colors.frameBg[3], bgAlpha)
    mainFrame:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], (Colors.frameBorder[4] or 0.95) * bgAlpha)
    ApplyHeaderGradient(bgAlpha)
    if uiRefs.headerDivider then
        uiRefs.headerDivider:SetColorTexture(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], 0.90 * bgAlpha)
    end
    if uiRefs.corners then
        local showCorners = IM.Theme.ActiveOrnate and true or false
        for _, tex in ipairs(uiRefs.corners) do
            if showCorners then
                tex:SetColorTexture(Colors.cornerAccent[1], Colors.cornerAccent[2], Colors.cornerAccent[3], (Colors.cornerAccent[4] or 0.95) * bgAlpha)
                tex:Show()
            else
                tex:Hide()
            end
        end
    end
    if uiRefs.legendBar then
        uiRefs.legendBar:SetBackdropColor(Colors.panelBg[1], Colors.panelBg[2], Colors.panelBg[3], (Colors.panelBg[4] or 0.95) * bgAlpha)
        uiRefs.legendBar:SetBackdropBorderColor(Colors.rowBorder[1], Colors.rowBorder[2], Colors.rowBorder[3], (Colors.rowBorder[4] or 0.70) * bgAlpha)
    end
    if uiRefs.scrollTrack then
        uiRefs.scrollTrack:SetBackdropColor(Colors.panelBg[1], Colors.panelBg[2], Colors.panelBg[3], 0.90 * bgAlpha)
    end
    for _, row in ipairs(activeRows) do
        if row.ApplyOpacity then
            row:ApplyOpacity(bgAlpha)
        end
    end

    local headerH = isCompact and COMPACT_HEADER_HEIGHT or HEADER_HEIGHT
    if uiRefs.header then
        uiRefs.header:SetHeight(headerH)
    end
    local btnSize = isCompact and 18 or 20
    for _, btn in ipairs({ uiRefs.optionsBtn, uiRefs.compactBtn, uiRefs.collapseBtn, uiRefs.lockBtn, uiRefs.closeBtn }) do
        if btn then
            btn:SetSize(btnSize, btnSize)
        end
    end

    if isCompact then
        local savedW = math.max(COMPACT_MIN_WIDTH, math.min(COMPACT_MAX_WIDTH, IM.db.compactWidth or COMPACT_DEFAULT_WIDTH))
        mainFrame:SetWidth(savedW)
    else
        local savedW = math.max(MIN_WIDTH, math.min(MAX_WIDTH, IM.db.width or DEFAULT_WIDTH))
        mainFrame:SetWidth(savedW)
    end

    if IM.db.collapsed then
        mainFrame:SetHeight(isCompact and COMPACT_HEADER_HEIGHT or COLLAPSED_HEIGHT)
        uiRefs.body:Hide()
        if uiRefs.resizeGrip then
            uiRefs.resizeGrip:Hide()
        end
        uiRefs.headerDivider:Hide()
        uiRefs.collapseBtn.text:SetText("+")
        SetSimpleTooltip(uiRefs.collapseBtn, IM.L.BTN_EXPAND_TOOLTIP)
    else
        if isCompact then
            uiRefs.dropdown:Close()
            uiRefs.dropdown:Hide()
            uiRefs.autoBtn:Hide()
            uiRefs.statusText:Hide()
            uiRefs.roleBar:Hide()
            uiRefs.legendBar:Hide()
            uiRefs.footer:Hide()

            uiRefs.scrollTrack:ClearAllPoints()
            uiRefs.scrollTrack:SetPoint("TOPRIGHT", uiRefs.body, "TOPRIGHT", -4, -4)
            uiRefs.scrollTrack:SetPoint("BOTTOMRIGHT", uiRefs.body, "BOTTOMRIGHT", -4, 4)

            uiRefs.scrollFrame:ClearAllPoints()
            uiRefs.scrollFrame:SetPoint("TOPLEFT", uiRefs.body, "TOPLEFT", 5, -4)
            uiRefs.scrollFrame:SetPoint("BOTTOMRIGHT", uiRefs.body, "BOTTOMRIGHT", -11, 4)

            local useAutoH = IM.db.compactAutoHeight or not IM.db.compactHeight or IM.db.compactHeight <= 0
            local savedH
            if not useAutoH then
                savedH = math.max(COMPACT_MIN_HEIGHT, math.min(COMPACT_MAX_HEIGHT, IM.db.compactHeight))
            else
                savedH = COMPACT_AUTO_MAX_HEIGHT
            end
            mainFrame:SetHeight(savedH)
        else
            uiRefs.dropdown:Show()
            uiRefs.statusText:Show()
            uiRefs.roleBar:Show()
            uiRefs.legendBar:Show()
            uiRefs.footer:Show()

            uiRefs.scrollTrack:ClearAllPoints()
            uiRefs.scrollTrack:SetPoint("TOPRIGHT", uiRefs.legendBar, "BOTTOMRIGHT", 0, -6)
            uiRefs.scrollTrack:SetPoint("BOTTOMRIGHT", uiRefs.footer, "TOPRIGHT", 0, 4)

            uiRefs.scrollFrame:ClearAllPoints()
            uiRefs.scrollFrame:SetPoint("TOPLEFT", uiRefs.legendBar, "BOTTOMLEFT", 0, -6)
            uiRefs.scrollFrame:SetPoint("BOTTOMRIGHT", uiRefs.footer, "TOPRIGHT", -10, 4)

            local savedH = math.max(MIN_HEIGHT, math.min(MAX_HEIGHT, IM.db.height or DEFAULT_HEIGHT))
            mainFrame:SetHeight(savedH)
        end

        uiRefs.body:Show()
        if uiRefs.resizeGrip then
            if IM.db.locked then
                uiRefs.resizeGrip:Hide()
            else
                uiRefs.resizeGrip:Show()
            end
        end
        uiRefs.headerDivider:Show()
        uiRefs.collapseBtn.text:SetText("-")
        SetSimpleTooltip(uiRefs.collapseBtn, IM.L.BTN_COLLAPSE_TOOLTIP)
    end

    if uiRefs.compactBtn then
        if isCompact then
            uiRefs.compactBtn.text:SetTextColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 1)
            uiRefs.compactBtn:SetBackdropBorderColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 0.9)
            SetSimpleTooltip(uiRefs.compactBtn, IM.L.BTN_COMPACT_OFF_TOOLTIP)
        else
            uiRefs.compactBtn.text:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
            uiRefs.compactBtn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
            SetSimpleTooltip(uiRefs.compactBtn, IM.L.BTN_COMPACT_ON_TOOLTIP)
        end
    end

    if IM.db.locked then
        uiRefs.lockBtn.text:SetText("V")
        uiRefs.lockBtn.text:SetTextColor(Colors.textAmber[1], Colors.textAmber[2], Colors.textAmber[3], 1)
        uiRefs.lockBtn:SetBackdropBorderColor(Colors.textAmber[1], Colors.textAmber[2], Colors.textAmber[3], 0.8)
        SetSimpleTooltip(uiRefs.lockBtn, IM.L.BTN_UNLOCK_TOOLTIP)
    else
        uiRefs.lockBtn.text:SetText("D")
        uiRefs.lockBtn.text:SetTextColor(Colors.textMuted[1], Colors.textMuted[2], Colors.textMuted[3], 1)
        uiRefs.lockBtn:SetBackdropBorderColor(Colors.frameBorder[1], Colors.frameBorder[2], Colors.frameBorder[3], Colors.frameBorder[4])
        SetSimpleTooltip(uiRefs.lockBtn, IM.L.BTN_LOCK_TOOLTIP)
    end

    if not IM.db.collapsed then
        self:Relayout(false)
    end

    self:UpdateHeaderTitle()
end

function IM.UI:RefreshSpellByID(spellID)
    if not spellID then
        return
    end
    for _, row in ipairs(activeRows) do
        if row:IsShown() and row.entry and row.entry.spellID == spellID then
            row:RefreshSpellDisplay()
            if IM.IsSpellTooltipOwnedBy and IM.IsSpellTooltipOwnedBy(row) then
                IM.ShowSpellTooltip(row, row.entry, row.activeRole)
            end
        end
    end
end

function IM.UI:Refresh()
    if not mainFrame then
        return
    end

    local Colors = IM.Theme.Colors
    local def = IM:GetDisplayedInstance()
    local liveDef = IM.state.currentInstanceDef
    local liveInfo = IM.state.currentLiveInfo
    local liveId = liveDef and liveDef.id or nil

    uiRefs.dropdown:SetSelected(def, liveId)
    self:UpdateHeaderTitle()

    local isCompact = IM.db and IM.db.compactMode and true or false
    local minW = isCompact and COMPACT_MIN_WIDTH or MIN_WIDTH
    local defaultW = isCompact and COMPACT_DEFAULT_WIDTH or DEFAULT_WIDTH
    local currentWidth = math.max(minW, math.floor((mainFrame:GetWidth() or (IM.db and (isCompact and IM.db.compactWidth or IM.db.width)) or defaultW) + 0.5))

    -- Show contextual "Auto" snap-back button if inside a known instance while viewing another sheet (full mode only)
    if not isCompact and liveDef and def and liveDef.id ~= def.id then
        uiRefs.autoBtn:Show()
        uiRefs.dropdown:SetWidth(currentWidth - 70)
    else
        uiRefs.autoBtn:Hide()
        if not isCompact then
            uiRefs.dropdown:SetWidth(currentWidth - 20)
        end
    end

    -- Status line
    if liveDef and def and liveDef.id == def.id then
        uiRefs.statusText:SetText(string.format(IM.L.STATUS_AUTO_MATCHED, IM.GetLocalized(liveDef.name)))
        uiRefs.statusText:SetTextColor(Colors.textGreen[1], Colors.textGreen[2], Colors.textGreen[3], 1)
    elseif liveDef then
        uiRefs.statusText:SetText(string.format(IM.L.STATUS_MANUAL_IN_INSTANCE, IM.GetLocalized(liveDef.name)))
        uiRefs.statusText:SetTextColor(Colors.accentBlue[1], Colors.accentBlue[2], Colors.accentBlue[3], 1)
    elseif liveInfo and liveInfo.inInstance then
        local zoneName = liveInfo.name or "?"
        local idText = tostring(liveInfo.instanceID or "?")
        uiRefs.statusText:SetText(string.format(IM.L.STATUS_UNCATALOGUED_INSTANCE, zoneName, idText))
        uiRefs.statusText:SetTextColor(Colors.textAmber[1], Colors.textAmber[2], Colors.textAmber[3], 1)
    elseif def and def.subtitle then
        uiRefs.statusText:SetText(IM.GetLocalized(def.subtitle))
        uiRefs.statusText:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
    else
        uiRefs.statusText:SetText(IM.L.STATUS_OUTSIDE)
        uiRefs.statusText:SetTextColor(Colors.textSecondary[1], Colors.textSecondary[2], Colors.textSecondary[3], 1)
    end

    -- Populate interrupt rows
    for _, row in ipairs(rowPool) do
        row:Hide()
    end
    wipe(activeRows)

    self:UpdateRoleButtons()

    local activeRole = IM:GetEffectiveRole()
    local sorted, totalCount = IM:GetSortedInterrupts(def, activeRole)
    local rowGap = isCompact and COMPACT_ROW_GAP or ROW_GAP
    local rowWidth = isCompact and math.max(150, currentWidth - 18) or math.max(200, currentWidth - 30)
    uiRefs.scrollChild:SetWidth(rowWidth)

    local yOffset = 0
    for i, entry in ipairs(sorted) do
        local row = GetOrCreateRow(i, uiRefs.scrollChild)
        local rowHeight = row:SetEntry(entry, rowWidth, (i % 2 == 0), activeRole, isCompact)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", uiRefs.scrollChild, "TOPLEFT", 0, -yOffset)
        row:Show()
        table.insert(activeRows, row)
        yOffset = yOffset + rowHeight + rowGap
    end

    local contentHeight = 1
    if #sorted == 0 then
        if totalCount > 0 and activeRole ~= IM.ROLE.ALL then
            uiRefs.emptyText:SetText(IM.L.EMPTY_LIST_ROLE)
        else
            uiRefs.emptyText:SetText(IM.L.EMPTY_LIST)
        end
        uiRefs.emptyText:Show()
        uiRefs.scrollChild:SetHeight(1)
    else
        contentHeight = math.max(1, yOffset - rowGap)
        uiRefs.emptyText:Hide()
        uiRefs.scrollChild:SetHeight(contentHeight)
    end

    if isCompact and not (IM.db and IM.db.collapsed) and (not IM.db or IM.db.compactAutoHeight or not IM.db.compactHeight or IM.db.compactHeight <= 0) then
        local bodyContentH = (#sorted == 0) and 42 or contentHeight
        local fitH = math.min(COMPACT_AUTO_MAX_HEIGHT, math.max(70, COMPACT_HEADER_HEIGHT + 8 + bodyContentH))
        mainFrame:SetHeight(fitH)
    end

    uiRefs.scrollFrame:SetVerticalScroll(0)
    UpdateScrollThumb()

    if activeRole ~= IM.ROLE.ALL then
        uiRefs.countText:SetText(string.format(IM.L.FOOTER_COUNT_FILTERED, #sorted, totalCount, IM:GetRoleLabel(activeRole, false)))
    elseif #sorted == 1 then
        uiRefs.countText:SetText(string.format(IM.L.FOOTER_COUNT_SINGULAR, 1))
    else
        uiRefs.countText:SetText(string.format(IM.L.FOOTER_COUNT_PLURAL, #sorted))
    end
end
