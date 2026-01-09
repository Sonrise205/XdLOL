local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TextService_0 = game:GetService("TextService");
local l_MarketplaceService_0 = game:GetService("MarketplaceService");
local l_SoundService_0 = game:GetService("SoundService");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local v7 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v8 = require(l_ReplicatedStorage_0.Modules.Configs.ShopOffers);
local v9 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v10 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v11 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v13 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v15 = {
    [1] = "Christmas2025", 
    [2] = "SkinCase1", 
    [3] = "Release"
};
local v16 = {};
local v17 = nil;
local function v23(v18) --[[ Line: 61 ]] --[[ Name: comma_value ]]
    local v19 = tostring(v18);
    local _ = nil;
    repeat
        local v21, v22 = string.gsub(v19, "^(-?%d+)(%d%d%d)", "%1,%2");
        v19 = v21;
    until v22 == 0;
    return v19;
end;
local function _(v24) --[[ Line: 73 ]] --[[ Name: format_seconds ]]
    if v24 < 60 then
        return tostring(v24) .. " second" .. (v24 > 1 and "s" or "");
    else
        local v25 = math.floor(v24 / 60);
        if v25 > 59 then
            local v26 = math.floor(v25 / 60);
            return v26 .. " hour" .. (v26 > 1 and "s" or "");
        else
            return v25 .. " minute" .. (v25 > 1 and "s" or "");
        end;
    end;
end;
local function _() --[[ Line: 87 ]] --[[ Name: Purchase_DisabledNotif ]]
    -- upvalues: v7 (copy)
    v7:CloseAllTabs();
    v7:ErrorText("Purchases are disabled.");
end;
local v29 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(234, 109, 111)), 
    ColorSequenceKeypoint.new(0.27, Color3.fromRGB(234, 31, 49)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(138, 21, 37))
});
local v30 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 198, 234)), 
    ColorSequenceKeypoint.new(0.27, Color3.fromRGB(86, 153, 234)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 83, 138))
});
v0.CreateRobuxButton = function(_, v32) --[[ Line: 103 ]] --[[ Name: CreateRobuxButton ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v13 (copy), v23 (copy), l_TextService_0 (copy), v7 (copy), l_SoundService_0 (copy), l_MarketplaceService_0 (copy), l_LocalPlayer_0 (copy)
    local v33 = l_ReplicatedStorage_0.Assets.UI._Templates.Store.RobuxButton:Clone();
    v13(v33.Contents.mName.mText, v32.Name);
    v13(v33.Contents.Price.Robux.Amount.mText, (v23(v32.RobuxPrice)));
    v33.Contents.ImageLabel.Image = v32.ImageID;
    v33.UIGradient.Color = v32.BackgroundColorGradient;
    if v32.RedText then
        v33.Contents.Bonus.Text = v32.RedText;
        v33.Contents.Bonus.Size = UDim2.fromOffset(5 + l_TextService_0:GetTextSize(v32.RedText, v33.Contents.Bonus.TextSize, v33.Contents.Bonus.Font, Vector2.new(1000, v33.Contents.Bonus.Size.Y.Offset)).X, v33.Contents.Bonus.Size.Y.Offset);
        v33.Contents.Bonus.Visible = true;
    end;
    v7:InitializeButton(v33.Gift, function() --[[ Line: 117 ]]
        -- upvalues: l_SoundService_0 (ref), v7 (ref), v32 (copy), l_ReplicatedStorage_0 (ref), l_MarketplaceService_0 (ref), l_LocalPlayer_0 (ref)
        l_SoundService_0.Game.Local.Menu.UI.ButtonClickIn:Play();
        v7:CloseAllTabs();
        v7:Modal("GIFTPLAYER", {
            Title = "SEND A GIFT", 
            ModalSpecific = {
                Icon = v32.ImageID, 
                Price = v32.RobuxPrice, 
                Name = v32.Name
            }
        }, function(v34) --[[ Line: 133 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), v7 (ref), l_MarketplaceService_0 (ref), l_LocalPlayer_0 (ref), v32 (ref)
            if v34 then
                if not l_ReplicatedStorage_0.Remotes.Other.SetPlayerToGift:InvokeServer(v34) then
                    v7:ErrorText("Unknown error.");
                    return;
                else
                    l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, v32.ProductID);
                    return;
                end;
            else
                v7:ChangeTab("Store", true);
                return;
            end;
        end);
    end, true, 1.025);
    v7:InitializeButton(v33, function() --[[ Line: 151 ]]
        -- upvalues: l_SoundService_0 (ref), l_ReplicatedStorage_0 (ref), v7 (ref), l_MarketplaceService_0 (ref), l_LocalPlayer_0 (ref), v32 (copy)
        l_SoundService_0.Game.Local.Menu.UI.ButtonClickIn:Play();
        if not l_ReplicatedStorage_0.Remotes.Other.SetPlayerToGift:InvokeServer("Nobody") then
            v7:ErrorText("Unknown error.");
            return;
        else
            l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, v32.ProductID);
            return;
        end;
    end, true, 1.1, nil, v33.Contents.ImageLabel);
    return v33;
end;
local v39 = {
    Color = function(v35, v36) --[[ Line: 174 ]]
        v35.UIStroke.Color = v36 and Color3.fromRGB(235, 237, 244) or Color3.fromRGB(36, 36, 36);
        v35.UIStroke.Thickness = v36 and 3 or 2;
    end, 
    Default = function(v37, v38) --[[ Line: 178 ]]
        v37.SelectedStroke.Enabled = v38;
    end
};
local v51 = {
    None = function() --[[ Line: 183 ]]

    end, 
    ColorTween = function(v40, v41) --[[ Line: 184 ]]
        -- upvalues: v7 (copy), l_TweenService_0 (copy)
        local v42 = v7.MenuUI.Store.Bottom.Premium[v40];
        local v43 = v42.Variants[v41];
        l_TweenService_0:Create(v42, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            ImageColor3 = v43:GetAttribute("BG_Color") or Color3.new(1, 1, 1)
        }):Play();
    end, 
    FadeImages = function(v44, v45) --[[ Line: 190 ]]
        -- upvalues: v7 (copy), l_TweenService_0 (copy)
        local v46 = v7.MenuUI.Store.Bottom.Premium[v44];
        local v47 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        for _, v49 in pairs(v46:GetChildren()) do
            if v49:IsA("ImageLabel") and string.sub(v49.Name, 1, 3) == "BG_" then
                local v50 = string.sub(v49.Name, 4, -1) == v45;
                l_TweenService_0:Create(v49, v47, {
                    ImageTransparency = if v50 then v49:GetAttribute("ImageTransparency") or 0 else 1, 
                    BackgroundTransparency = v50 and 0 or 1
                }):Play();
            end;
        end;
    end
};
v0.Init = function() --[[ Line: 207 ]] --[[ Name: Init ]]
    -- upvalues: v7 (copy), v17 (ref), v8 (copy), v9 (copy), l_ReplicatedStorage_0 (copy), v16 (ref), v13 (copy), v23 (copy), v10 (copy), v15 (copy), v0 (copy), v29 (copy), v30 (copy), l_SoundService_0 (copy), v39 (copy), v51 (copy), l_MarketplaceService_0 (copy), l_LocalPlayer_0 (copy), v11 (copy), l_RunService_0 (copy)
    local v52 = nil;
    local l_Bottom_0 = v7.MenuUI.Store.Bottom;
    local l_Premium_0 = l_Bottom_0.Premium;
    local l_Store_0 = l_Bottom_0.Store;
    local l_ViewCase_0 = l_Bottom_0.ViewCase;
    v17 = v7:BindCategories({
        v7.MenuUI.Store.Top.Buttons.Store, 
        v7.MenuUI.Store.Top.Buttons.Premium
    }, {
        l_Store_0, 
        l_Premium_0
    }, function(v57) --[[ Line: 220 ]]
        -- upvalues: l_ViewCase_0 (copy), v52 (ref)
        l_ViewCase_0.Visible = false;
        if v52 then
            task.cancel(v52);
            v52 = nil;
        end;
        if v57 == "Premium" then

        end;
    end);
    for _, v59 in pairs(v8.CaseOffers) do
        local v60 = v9[v59];
        if not v60 then
            warn("CRITICAL: StoreController::Couldn't find case config for case " .. v59);
        else
            local v61 = false;
            if v60.IsLimitedTimeUntil and v60.IsLimitedTimeUntil ~= -1 then
                if v60.IsLimitedTimeUntil - os.time() >= 0 then
                    v61 = true;
                else
                    continue;
                end;
            end;
            local v62 = l_ReplicatedStorage_0.Assets.UI._Templates.Store.Case:Clone();
            if v61 then
                v62.CaseContents.Limited.Visible = true;
                table.insert(v16, v62);
            end;
            v62.CaseContents.New.Visible = v60.IsNew;
            v13(v62.CaseContents.mName.mText, v60.NiceName);
            v62.CaseContents.Icon.Image = v60.ImageID;
            if v60.BGColor then
                v62.BackgroundColor3 = v60.BGColor;
            end;
            if v60.CanBeBoughtWithFreeCurrency then
                v62.CaseContents.Price.Coins.Visible = true;
                v62.CaseContents.Price.Coins.Amount.Text = v23(v60.FreeCurrencyPrice);
            else
                v62.CaseContents.Price.Coins.Visible = false;
            end;
            if v60.CanBeBoughtWithPremiumCurrency and not v10.PolicyInfo.ArePaidRandomItemsRestricted and v10.PolicyInfo.IsPaidItemTradingAllowed then
                v62.CaseContents.Price.Premium.Visible = true;
                v62.CaseContents.Price.Premium.Amount.Text = v23(v60.PremiumCurrencyPrice);
            else
                v62.CaseContents.Price.Premium.Visible = false;
            end;
            v62.LayoutOrder = table.find(v15, v59) or 0;
            v7:InitializeButton(v62, function() --[[ Line: 295 ]]
                -- upvalues: v0 (ref), v59 (copy), v7 (ref)
                v0.SelectedCaseName = v59;
                v7:ViewCase(v7.MenuUI.Store.Bottom.ViewCase, v59);
                v7.MenuUI.Store.Bottom.Store.Visible = false;
            end, true, 1.1, nil, v62.CaseContents.Icon);
            v62.Name = v59;
            v62.Parent = l_Store_0.ContentsHolder.Contents;
        end;
    end;
    if v10.PolicyInfo.ArePaidRandomItemsRestricted or not v10.PolicyInfo.IsPaidItemTradingAllowed then
        l_Premium_0.PremiumCurrencyHolder.Policy.Visible = true;
        l_Premium_0.PremiumCurrencyHolder.PremiumCurrencyHolder.Visible = false;
    else
        for _, v64 in pairs(v8.RobuxOffers.PremiumCurrencyOffers) do
            v0:CreateRobuxButton({
                ProductID = v64.ProductID, 
                BackgroundColorGradient = v29, 
                Name = tostring(v64.Amount) .. " PREMIUM", 
                RobuxPrice = v64.RobuxPrice, 
                ImageID = v64.ImageID, 
                RedText = v64.RedText
            }).Parent = l_Premium_0.PremiumCurrencyHolder.PremiumCurrencyHolder;
        end;
    end;
    for _, v66 in pairs(v8.RobuxOffers.XPBoostOffers) do
        local l_v0_0 = v0;
        local v68 = {
            ProductID = v66.ProductID, 
            BackgroundColorGradient = v30
        };
        local v69 = tostring(v66.Multiplier);
        local v70 = "x XP - ";
        local l_upper_0 = string.upper;
        local l_TimeSeconds_0 = v66.TimeSeconds;
        local v73;
        if l_TimeSeconds_0 < 60 then
            v73 = tostring(l_TimeSeconds_0) .. " second" .. (l_TimeSeconds_0 > 1 and "s" or "");
        else
            local v74 = math.floor(l_TimeSeconds_0 / 60);
            if v74 > 59 then
                local v75 = math.floor(v74 / 60);
                v73 = v75 .. " hour" .. (v75 > 1 and "s" or "");
            else
                v73 = v74 .. " minute" .. (v74 > 1 and "s" or "");
            end;
        end;
        v68.Name = v69 .. v70 .. l_upper_0(v73);
        v68.RobuxPrice = v66.RobuxPrice;
        v68.ImageID = v66.ImageID;
        v68.RedText = v66.RedText;
        l_v0_0:CreateRobuxButton(v68).Parent = l_Premium_0.LuckIncreaseHolder;
    end;
    local function v78(v76) --[[ Line: 342 ]] --[[ Name: CasePurchase_PurchasedShowModal ]]
        -- upvalues: l_SoundService_0 (ref), v7 (ref)
        l_SoundService_0.Game.Local.Menu.UI.Purchase:Play();
        v7:Modal("PURCHASE_SUCCESSFUL", {
            Title = "ITEM PURCHASED", 
            Description = ("You have successfuly purchased %*. You can view it in your ITEMS."):format(v76.NiceName), 
            Icon = v76.ImageID
        }, function(v77) --[[ Line: 344 ]]
            -- upvalues: v7 (ref)
            if v77 then
                v7:ChangeTab("Inventory", true);
            end;
        end);
    end;
    local function v83(v79, v80) --[[ Line: 351 ]] --[[ Name: CasePurchase_PurchaseSelectedCase ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), v0 (ref), v78 (copy), v7 (ref)
        local v81, v82 = l_ReplicatedStorage_0.Remotes.PlayerData.Store.Purchase:InvokeServer(v79, "Case", v0.SelectedCaseName);
        if v81 then
            v78(v80);
            return;
        else
            if v82 then
                v7:Modal("OK", {
                    Title = "ERROR", 
                    Description = v82
                });
            end;
            return;
        end;
    end;
    v7:InitializeButton(l_ViewCase_0.Buttons.PurchaseCoins, function() --[[ Line: 363 ]]
        -- upvalues: v0 (ref), v7 (ref), v9 (ref), v10 (ref), v17 (ref), v83 (copy)
        if not v0.SelectedCaseName then
            v7:Modal("OK", {
                Title = "ERROR", 
                Description = "No case to purchase found. 0x1"
            });
            return;
        else
            local v84 = v9[v0.SelectedCaseName];
            if not v84 then
                v7:Modal("OK", {
                    Title = "ERROR", 
                    Description = "No case to purchase found. 0x2"
                });
                return;
            elseif not v84.CanBeBoughtWithFreeCurrency then
                v7:Modal("OK", {
                    Title = "ERROR", 
                    Description = "This purchase method is not allowed."
                });
                return;
            elseif v10.Data.Currency < v84.FreeCurrencyPrice then
                v17(2);
                return;
            else
                v83("Free", v84);
                return;
            end;
        end;
    end, false, 5);
    v7:InitializeButton(l_ViewCase_0.Buttons.PurchasePremium, function() --[[ Line: 389 ]]
        -- upvalues: v0 (ref), v7 (ref), v9 (ref), v10 (ref), v17 (ref), v83 (copy)
        if not v0.SelectedCaseName then
            v7:Modal("OK", {
                Title = "ERROR", 
                Description = "No case to purchase found. 0x1"
            });
            return;
        else
            local v85 = v9[v0.SelectedCaseName];
            if not v85 then
                v7:Modal("OK", {
                    Title = "ERROR", 
                    Description = "No case to purchase found. 0x2"
                });
                return;
            elseif not v85.CanBeBoughtWithPremiumCurrency then
                v7:Modal("OK", {
                    Title = "ERROR", 
                    Description = "This purchase method is not allowed."
                });
                return;
            elseif v10.Data.PremiumCurrency < v85.PremiumCurrencyPrice then
                v17(2);
                return;
            else
                v83("Premium", v85);
                return;
            end;
        end;
    end, false, 5);
    v7:InitializeButton(v7.MenuUI.Store.Top.CurrencyHolder.Buy, function() --[[ Line: 415 ]]
        -- upvalues: v17 (ref)
        v17(2);
    end, false);
    if l_ReplicatedStorage_0.Variables.SvExclusiveItemSold.Value then
        for v86, v87 in pairs(v8.ExclusiveOffers) do
            local l_l_Premium_0_FirstChild_0 = l_Premium_0:FindFirstChild(v86);
            if l_l_Premium_0_FirstChild_0 then
                local v89 = v87.Variants[1];
                local v90 = {};
                local v91 = v39[v87.VariantsButtonStyle];
                local v92 = v51[v87.BackgroundStyle];
                do
                    local l_v89_0 = v89;
                    for v94, v95 in pairs(v87.Items) do
                        local l_FirstChild_0 = l_l_Premium_0_FirstChild_0.Items:FindFirstChild(v94);
                        if l_FirstChild_0 then
                            v7:InitializeButton(l_FirstChild_0, function() --[[ Line: 442 ]]
                                -- upvalues: v95 (copy), l_v89_0 (ref), v7 (ref), l_MarketplaceService_0 (ref), l_LocalPlayer_0 (ref)
                                local v97 = v95.Variants[l_v89_0];
                                if not v97 then
                                    v7:ErrorText("Variant not available.");
                                end;
                                l_MarketplaceService_0:PromptProductPurchase(l_LocalPlayer_0, v97.ProductID);
                            end, true, 1.1, nil, l_FirstChild_0.Icon);
                            table.insert(v90, l_FirstChild_0);
                        end;
                    end;
                    for _, v99 in pairs(v87.Variants) do
                        local l_FirstChild_1 = l_l_Premium_0_FirstChild_0.Variants:FindFirstChild(v99);
                        if l_FirstChild_1 then
                            if v99 == l_v89_0 then
                                v91(l_FirstChild_1, true);
                            end;
                            v7:InitializeButton(l_FirstChild_1, function() --[[ Line: 466 ]]
                                -- upvalues: v91 (copy), l_l_Premium_0_FirstChild_0 (copy), l_v89_0 (ref), l_FirstChild_1 (copy), v90 (copy), v87 (copy), v99 (copy), v92 (copy), v86 (copy)
                                v91(l_l_Premium_0_FirstChild_0.Variants[l_v89_0], false);
                                v91(l_FirstChild_1, true);
                                for _, v102 in pairs(v90) do
                                    local l_ImageID_0 = v87.Items[v102.Name].Variants[v99].ImageID;
                                    v102.Icon.Image = l_ImageID_0;
                                end;
                                v92(v86, v99);
                                l_v89_0 = v99;
                            end, true, 1.05);
                        end;
                    end;
                    l_l_Premium_0_FirstChild_0.Visible = true;
                end;
            end;
        end;
    else
        for v104, _ in pairs(v8.ExclusiveOffers) do
            local l_l_Premium_0_FirstChild_1 = l_Premium_0:FindFirstChild(v104);
            if l_l_Premium_0_FirstChild_1 then
                l_l_Premium_0_FirstChild_1.Visible = false;
            end;
        end;
    end;
    for _, v108 in pairs(v7.LobbyUI.BottomLeft:GetChildren()) do
        if v108:GetAttribute("JumpToCases") then
            local l_GuiButton_0 = v108:FindFirstChildWhichIsA("GuiButton");
            if l_GuiButton_0 then
                v7:InitializeButton(l_GuiButton_0, function() --[[ Line: 503 ]]
                    -- upvalues: v7 (ref), v17 (ref)
                    v7:ChangeTab("Store");
                    v17(1);
                end, false, 0);
            end;
        end;
    end;
    v7:InitializeButton(l_ViewCase_0.LeftSideInfo.Back, function() --[[ Line: 512 ]]
        -- upvalues: l_ViewCase_0 (copy), l_Store_0 (copy)
        l_ViewCase_0.Visible = false;
        l_Store_0.Visible = true;
    end, false, 5);
    l_MarketplaceService_0.PromptProductPurchaseFinished:Connect(function(_, v111, v112) --[[ Line: 518 ]]
        -- upvalues: v8 (ref), v11 (ref), l_SoundService_0 (ref), v7 (ref)
        if not v112 then
            return;
        else
            local v113 = nil;
            local v114 = nil;
            local v115 = false;
            for _, v117 in pairs(v8.ExclusiveOffers) do
                for _, v119 in pairs(v117.Items) do
                    for _, v121 in pairs(v119.Variants) do
                        if v121.ProductID == v111 then
                            v113 = v121.Skin;
                            v114 = v119.NiceName;
                            v115 = true;
                            break;
                        end;
                    end;
                    if v115 then
                        break;
                    end;
                end;
                if v115 then
                    break;
                end;
            end;
            if v113 then
                v115 = v11.Skins[v113];
                if v115 then
                    l_SoundService_0.Game.Local.Menu.UI.Purchase:Play();
                    v7:Modal("PURCHASE_SUCCESSFUL", {
                        Title = "PURCHASE SUCCESSFUL", 
                        Description = ("Thank you for supporting Sniper Duels! Received %*"):format(v114 or v115.NiceName), 
                        Icon = v115.ImageID
                    }, function(v122) --[[ Line: 557 ]]
                        -- upvalues: v7 (ref)
                        if v122 then
                            v7:ChangeTab("Inventory", true);
                        end;
                    end);
                end;
            end;
            return;
        end;
    end);
    if #v16 ~= 0 then
        local v123 = nil;
        do
            local l_v123_0 = v123;
            v7:OnTabOpened("Store", function() --[[ Line: 570 ]]
                -- upvalues: l_v123_0 (ref), v16 (ref), v9 (ref), l_RunService_0 (ref)
                l_v123_0 = task.spawn(function() --[[ Line: 571 ]]
                    -- upvalues: v16 (ref), v9 (ref), l_RunService_0 (ref)
                    local v125 = 1;
                    while true do
                        if v125 >= 1 then
                            v125 = v125 - 1;
                            for v126 = #v16, 1, -1 do
                                local v127 = v16[v126];
                                local v128 = v9[v127.Name].IsLimitedTimeUntil - os.time();
                                local v129 = math.floor(v128 / 86400);
                                if v128 > 0 and v129 < 2 then
                                    local v130 = v128 % 60;
                                    local v131 = math.floor(v128 / 60) % 60;
                                    local v132 = math.floor(v128 / 3600) % 24;
                                    if v129 == 0 then
                                        v127.CaseContents.Limited.Text = utf8.char(128338) .. string.format(" %02i:%02i:%02i", v132, v131, v130);
                                    else
                                        v127.CaseContents.Limited.Text = utf8.char(128338) .. string.format(" %02i:%02i:%02i:%02i", v129, v132, v131, v130);
                                    end;
                                elseif v128 > 0 then
                                    v127.CaseContents.Limited.Text = utf8.char(128338) .. (" %* DAYS LEFT"):format((tostring(v129)));
                                else
                                    v127.CaseContents.Limited.Visible = false;
                                    v127:Destroy();
                                    table.remove(v16, v126);
                                end;
                            end;
                        end;
                        v125 = v125 + l_RunService_0.RenderStepped:Wait();
                    end;
                end);
            end);
            v7:OnTabClosed("Store", function() --[[ Line: 611 ]]
                -- upvalues: l_v123_0 (ref)
                task.cancel(l_v123_0);
            end);
        end;
    else
        v16 = nil;
    end;
end;
v0.GoToExclusiveItem = function(_) --[[ Line: 619 ]] --[[ Name: GoToExclusiveItem ]]
    -- upvalues: v7 (copy), v17 (ref)
    v7:ChangeTab("Store");
    v17(2);
end;
return v0;