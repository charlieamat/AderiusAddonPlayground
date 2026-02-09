-- AderiusAddonPlayground.lua

local ADDON = "AderiusAddonPlayground"
local AAP = {}

------------------------------------------------
-- Defaults
------------------------------------------------
local defaults = {
    hideWindow = false
}

------------------------------------------------
-- Helper
------------------------------------------------
local function debug(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99AAP:|r " .. tostring(msg))
end

------------------------------------------------
-- SavedVariables init
------------------------------------------------
local function InitDB()
    if not AAP_DB then
        AAP_DB = {}
    end

    for k, v in pairs(defaults) do
        if AAP_DB[k] == nil then
            AAP_DB[k] = v
        end
    end
end

------------------------------------------------
-- UI
------------------------------------------------
local frame = CreateFrame("Frame", "AAP_MainFrame", UIParent)
frame:SetWidth(300)
frame:SetHeight(150)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
frame:SetBackdrop({
    bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
    tile = true, tileSize = 32, edgeSize = 32,
    insets = { left = 11, right = 12, top = 12, bottom = 11 }
})
frame:Hide()

-- Title text
local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", 0, -20)
title:SetText("Aderius Playground")

-- Description text
local hint = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
hint:SetPoint("TOP", title, "BOTTOM", 0, -10)
hint:SetTextColor(0.7, 0.7, 0.7)
hint:SetText("Hint: use |cff33ff99/aap|r for commands")

-- Checkbox
local checkbox = CreateFrame("CheckButton", "AAP_Checkbox", frame, "UICheckButtonTemplate")
checkbox:SetPoint("BOTTOMLEFT", 20, 20)

_G[checkbox:GetName() .. "Text"]:SetText("Don't show this again")

-- Close button
local button = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
button:SetWidth(120)
button:SetHeight(25)
button:SetPoint("BOTTOMRIGHT", -20, 20)
button:SetText("Close")

button:SetScript("OnClick", function()
    if checkbox:GetChecked() then
        AAP_DB.hideWindow = true
        debug("Window will stay hidden.")
    end

    frame:Hide()
end)

------------------------------------------------
-- Slash Commands
------------------------------------------------
SLASH_AAP1 = "/aap"

SlashCmdList["AAP"] = function(msg)
    msg = string.lower(msg or "")

    if msg == "reset" then
        AAP_DB.hideWindow = false
        debug("Window reset. It will show on next login.")
    elseif msg == "show" then
        frame:Show()
    else
        debug("Commands:")
        debug("/aap show - show window")
        debug("/aap reset - enable window on login")
    end
end

------------------------------------------------
-- Events
------------------------------------------------
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")

eventFrame:SetScript("OnEvent", function()
    if event == "ADDON_LOADED" and arg1 == ADDON then
        InitDB()
    end

    if event == "PLAYER_LOGIN" then
        if not AAP_DB.hideWindow then
            frame:Show()
        else
            debug("Window suppressed.")
        end
    end
end)