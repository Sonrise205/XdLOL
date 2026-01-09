local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local v3 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v4 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v5 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v7 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v8 = require(l_ReplicatedStorage_0.Modules.Misc.ItemPagesLoader);
local v9 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local v35 = {
    SkinsSelectedForTradeUp = {}, 
    PageLoading = false, 
    ViewOdds = function(v10) --[[ Line: 54 ]] --[[ Name: ViewOdds ]]
        -- upvalues: v4 (copy), v5 (copy), v7 (copy), v3 (copy)
        if #v10.SkinsSelectedForTradeUp ~= 10 or not v10.DecidedRarity then
            return;
        else
            local v11 = {};
            local v12 = {};
            local v13 = 0;
            for _, v15 in pairs(v10.SkinsSelectedForTradeUp) do
                local l_v4_ItemByUID_0 = v4:GetItemByUID(v15);
                if l_v4_ItemByUID_0 then
                    local l_v5_FirstCaseIncludesSkin_0 = v5:FindFirstCaseIncludesSkin(l_v4_ItemByUID_0.Skin);
                    if l_v5_FirstCaseIncludesSkin_0 then
                        table.insert(v12, l_v5_FirstCaseIncludesSkin_0);
                    end;
                end;
            end;
            local v18 = v10.DecidedRarity + 1;
            if v18 ~= 6 and v18 ~= 7 then
                for _, v20 in pairs(v12) do
                    local v21 = v7[v20];
                    for _, v23 in pairs(v21.Contents) do
                        if typeof(v23) == "string" then
                            if v5.Skins[v23].Rarity ~= v18 then
                                continue;
                            end;
                        else
                            local v24 = nil;
                            for v25, _ in pairs(v23) do
                                v24 = v25;
                                break;
                            end;
                            if v5.Skins[v24].Rarity ~= v18 then
                                continue;
                            end;
                        end;
                        v13 = v13 + 1;
                        v11[v23] = v11[v23] and v11[v23] + 1 or 1;
                    end;
                end;
            else
                local v27 = {};
                for _, v29 in pairs(v12) do
                    local v30 = v7[v29];
                    for _, v32 in pairs(v30.Contents) do
                        if typeof(v32) ~= "string" then
                            for v33, _ in pairs(v32) do
                                if v5.Skins[v33] and v5.Skins[v33].Rarity == v18 then
                                    v27[v33] = 1;
                                else
                                    break;
                                end;
                            end;
                        end;
                    end;
                end;
                v11[v27] = 1;
                v13 = 1;
            end;
            v3:Modal("UPGRADE_ODDS", {
                Title = "UPGRADE ODDS", 
                ModalSpecific = {
                    Upgrade_Odds = v11, 
                    Upgrade_TotalWeight = v13
                }
            });
            return;
        end;
    end
};
local function v40(v36) --[[ Line: 138 ]] --[[ Name: tradeUpAnimation ]]
    -- upvalues: v3 (copy), l_TweenService_0 (copy), v9 (copy)
    local l_OpenCloseAnimation_0 = v3.MenuUI.Inventory.Bottom.OpenCloseAnimation;
    if v36 then
        if l_OpenCloseAnimation_0.Visible then
            return;
        else
            l_OpenCloseAnimation_0.BottomClosed.AnchorPoint = Vector2.new(0.5, 0);
            l_OpenCloseAnimation_0.TopClosed.AnchorPoint = Vector2.new(0.5, 1);
            l_OpenCloseAnimation_0.UpgradeTxt.Visible = false;
            l_OpenCloseAnimation_0.UpgradeTxtBG.Visible = false;
            l_OpenCloseAnimation_0.Visible = true;
            local v38 = TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.In);
            l_TweenService_0:Create(l_OpenCloseAnimation_0.BottomClosed, v38, {
                AnchorPoint = Vector2.new(0.5, 1)
            }):Play();
            l_TweenService_0:Create(l_OpenCloseAnimation_0.TopClosed, v38, {
                AnchorPoint = Vector2.new(0.5, 0)
            }):Play();
            task.delay(0.4, function() --[[ Line: 159 ]]
                -- upvalues: v9 (ref), l_OpenCloseAnimation_0 (copy)
                v9(l_OpenCloseAnimation_0.UpgradeTxt, "UPGRADING");
                l_OpenCloseAnimation_0.UpgradeTxt.Visible = true;
                l_OpenCloseAnimation_0.UpgradeTxtBG.Visible = true;
                local v39 = 0;
                while l_OpenCloseAnimation_0.Visible do
                    v9(l_OpenCloseAnimation_0.UpgradeTxt, "UPGRADING" .. string.rep(".", v39 % 3 + 1));
                    task.wait(0.4);
                    v39 = v39 + 1;
                end;
            end);
            return;
        end;
    else
        l_OpenCloseAnimation_0.Visible = false;
        return;
    end;
end;
v35.TradeUp = function(v41) --[[ Line: 178 ]] --[[ Name: TradeUp ]]
    -- upvalues: v40 (copy), l_ReplicatedStorage_0 (copy), v3 (copy), v4 (copy), l_RunService_0 (copy)
    if v41.TradingUp then
        return;
    elseif #v41.SkinsSelectedForTradeUp ~= 10 then
        return;
    else
        v41.TradingUp = true;
        v40(true);
        task.wait(1.5);
        local v42, v43 = l_ReplicatedStorage_0.Remotes.PlayerData.TradeUpItems:InvokeServer(v41.SkinsSelectedForTradeUp);
        if not v42 then
            v3:ErrorText(v43 or "Unknown error.");
            v41.TradingUp = false;
            v40(false);
            return;
        else
            local v44 = nil;
            local v45 = 0;
            repeat
                v44 = v4:GetItemByUID(v43);
                v45 = v45 + l_RunService_0.Heartbeat:Wait();
            until v44 or v45 >= 3;
            if not v44 then
                v41.TradingUp = false;
                v40(false);
                return;
            else
                task.defer(function() --[[ Line: 223 ]]
                    -- upvalues: v41 (copy), v40 (ref)
                    v41.TradingUp = false;
                    v40(false);
                    v41:EnterTradeUpScreen();
                end);
                v3:InspectSkin(v44);
                return;
            end;
        end;
    end;
end;
v35.EligibleSkinClicked = function(v46, v47) --[[ Line: 233 ]] --[[ Name: EligibleSkinClicked ]]
    -- upvalues: v3 (copy), v4 (copy), v5 (copy)
    v3:KillCurrentHover();
    local v48 = table.find(v46.SkinsSelectedForTradeUp, v47.Name);
    if v48 then
        table.remove(v46.SkinsSelectedForTradeUp, v48);
        v47:Destroy();
        if #v46.SkinsSelectedForTradeUp == 0 then
            v46.DecidedRarity = nil;
            v46.FragTrakrOnly = nil;
        end;
        v3.MenuUI.Inventory.Bottom.Upgrade.ItemsLeft.Text = string.format("ITEMS TO EXCHANGE ( %s LEFT )", 10 - #v46.SkinsSelectedForTradeUp);
        v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.ViewOdds.Visible = false;
        v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.Upgrade.Visible = false;
        v46:Update();
        return;
    elseif #v46.SkinsSelectedForTradeUp == 10 then
        return;
    else
        local l_v4_ItemByUID_1 = v4:GetItemByUID(v47.Name);
        if not l_v4_ItemByUID_1 then
            return;
        else
            table.insert(v46.SkinsSelectedForTradeUp, v47.Name);
            v47:Destroy();
            v47 = v3:CreateUIItemButton("Skin", l_v4_ItemByUID_1, false, function() --[[ Line: 269 ]]
                -- upvalues: v46 (copy), v47 (ref)
                v46:EligibleSkinClicked(v47);
            end);
            v47.Parent = v3.MenuUI.Inventory.Bottom.Upgrade.Contents_OfferedSkins;
            v3.MenuUI.Inventory.Bottom.Upgrade.ItemsLeft.Text = string.format("ITEMS TO EXCHANGE ( %s LEFT )", 10 - #v46.SkinsSelectedForTradeUp);
            if #v46.SkinsSelectedForTradeUp == 1 then
                v46.DecidedRarity = v5.Skins[l_v4_ItemByUID_1.Skin].Rarity;
                v46.FragTrakrOnly = l_v4_ItemByUID_1.FragTrakr and true or false;
                v46:Update();
            end;
            local v50 = #v46.SkinsSelectedForTradeUp == 10;
            v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.ViewOdds.Visible = v50;
            v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.Upgrade.Visible = v50;
            return;
        end;
    end;
end;
v35.CleanUp = function(v51) --[[ Line: 290 ]] --[[ Name: CleanUp ]]
    -- upvalues: v3 (copy)
    if not v51.TradingUp then
        table.clear(v51.SkinsSelectedForTradeUp);
    end;
    v51.DecidedRarity = nil;
    v51.FragTrakrOnly = nil;
    v51.ItemPages:Reset();
    local function v55(v52) --[[ Line: 300 ]] --[[ Name: hmmmm ]]
        for _, v54 in pairs(v52:GetChildren()) do
            if v54:IsA("TextButton") then
                v54:Destroy();
            end;
        end;
    end;
    v55(v3.MenuUI.Inventory.Bottom.Upgrade.Contents_OfferedSkins);
    v55(v3.MenuUI.Inventory.Bottom.Upgrade.Contents_EligibleSkins);
    v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.ViewOdds.Visible = false;
    v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.Upgrade.Visible = false;
end;
v35.EnterTradeUpScreen = function(v56) --[[ Line: 315 ]] --[[ Name: EnterTradeUpScreen ]]
    v56:CleanUp();
    v56:NextPage();
end;
v35.NextPage = function(v57) --[[ Line: 320 ]] --[[ Name: NextPage ]]
    -- upvalues: v3 (copy)
    if v57.PageLoading or v57.ItemPages.LastPageReached then
        return;
    else
        v57.PageLoading = true;
        local l_Contents_EligibleSkins_0 = v3.MenuUI.Inventory.Bottom.Upgrade.Contents_EligibleSkins;
        local l_CurrentPage_0 = v57.ItemPages:GetCurrentPage("HIGH RARITY");
        for _, v61 in pairs(l_CurrentPage_0) do
            local v62 = nil;
            do
                local l_v62_0 = v62;
                l_v62_0 = v3:CreateUIItemButton("Skin", v61, false, function() --[[ Line: 332 ]]
                    -- upvalues: v57 (copy), l_v62_0 (ref)
                    v57:EligibleSkinClicked(l_v62_0);
                end);
                l_v62_0.Parent = l_Contents_EligibleSkins_0;
            end;
        end;
        v57.PageLoading = false;
        return;
    end;
end;
v35.Update = function(v64) --[[ Line: 342 ]] --[[ Name: Update ]]
    -- upvalues: v3 (copy)
    local l_Contents_EligibleSkins_1 = v3.MenuUI.Inventory.Bottom.Upgrade.Contents_EligibleSkins;
    local l_SortedAndFilteredItemsInRange_0 = v64.ItemPages:GetSortedAndFilteredItemsInRange("HIGH RARITY", nil, nil, 1, (v64.ItemPages.CurrentPage + 1) * v64.ItemPages.ItemsPerPage);
    local v67 = {};
    for _, v69 in pairs(l_SortedAndFilteredItemsInRange_0) do
        local v70 = nil;
        do
            local l_v70_0 = v70;
            l_v70_0 = v3:CreateUIItemButton("Skin", v69, false, function() --[[ Line: 350 ]]
                -- upvalues: v64 (copy), l_v70_0 (ref)
                v64:EligibleSkinClicked(l_v70_0);
            end);
            table.insert(v67, l_v70_0);
            l_v70_0.Parent = l_Contents_EligibleSkins_1;
        end;
    end;
    for _, v73 in pairs(l_Contents_EligibleSkins_1:GetChildren()) do
        if v73:IsA("GuiButton") and not table.find(v67, v73) then
            v73:Destroy();
        end;
    end;
end;
v35.Init = function() --[[ Line: 366 ]] --[[ Name: Init ]]
    -- upvalues: v35 (copy), v8 (copy), v4 (copy), v3 (copy), v5 (copy)
    v35.ItemPages = v8.new(50, v4.Data.Inventory);
    v3:InitializeButton(v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.ViewOdds, function() --[[ Line: 369 ]]
        -- upvalues: v35 (ref)
        v35:ViewOdds();
    end, false, 5);
    v3:InitializeButton(v3.MenuUI.Inventory.Bottom.Upgrade.Buttons.Upgrade, function() --[[ Line: 373 ]]
        -- upvalues: v35 (ref)
        v35:TradeUp();
    end, false, 5);
    v35.ItemPages:AddCustomFilter(function(v74) --[[ Line: 377 ]]
        -- upvalues: v5 (ref), v35 (ref)
        if v74.CATEGORY ~= "Skin" then
            return false;
        else
            local v75 = v5.Skins[v74.Skin];
            if not v75 then
                return false;
            elseif table.find(v35.SkinsSelectedForTradeUp, v74.UID) or v35.DecidedRarity and v75.Rarity ~= v35.DecidedRarity or v75.Rarity == 1 or v75.Rarity >= 5 or v74.Untradable or v35.FragTrakrOnly and not v74.FragTrakr or v74.FragTrakr and v35.FragTrakrOnly == false or v74.KillEffect or v74.UnusualTracer then
                return false;
            else
                return true;
            end;
        end;
    end);
    local l_Contents_EligibleSkins_2 = v3.MenuUI.Inventory.Bottom.Upgrade.Contents_EligibleSkins;
    l_Contents_EligibleSkins_2:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 406 ]]
        -- upvalues: l_Contents_EligibleSkins_2 (copy), v35 (ref)
        local l_CanvasPosition_0 = l_Contents_EligibleSkins_2.CanvasPosition;
        local l_AbsoluteCanvasSize_0 = l_Contents_EligibleSkins_2.AbsoluteCanvasSize;
        local l_AbsoluteWindowSize_0 = l_Contents_EligibleSkins_2.AbsoluteWindowSize;
        if l_CanvasPosition_0.Y >= (l_AbsoluteCanvasSize_0.Y - l_AbsoluteWindowSize_0.Y) * 0.98 then
            v35:NextPage();
        end;
    end);
end;
return v35;