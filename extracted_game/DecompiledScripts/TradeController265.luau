local v0 = {
    YourOffer = {}, 
    YourPremiumCurrencyOffer = 0, 
    TheirOffer = {}, 
    TheirPremiumCurrencyOffer = 0, 
    Busy = false
};
local l_StarterGui_0 = game:GetService("StarterGui");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local l_SoundService_0 = game:GetService("SoundService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_RunService_0 = game:GetService("RunService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_v2_0 = l_ReplicatedStorage_0.Remotes.PlayerData.Trading.v2;
local v9 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v10 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v11 = require(l_ReplicatedStorage_0.Modules.Misc.CoreNotifWithCallback);
local v12 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local function v18(v13) --[[ Line: 69 ]] --[[ Name: comma_value ]]
    local v14 = tostring(v13);
    local _ = nil;
    repeat
        local v16, v17 = string.gsub(v14, "^(-?%d+)(%d%d%d)", "%1,%2");
        v14 = v16;
    until v17 == 0;
    return v14;
end;
local function _(v19) --[[ Line: 81 ]] --[[ Name: instanceToItem ]]
    local v20 = {};
    for v21, v22 in pairs(v19:GetAttributes()) do
        v20[v21] = v22;
    end;
    v20.UID = v19.Name;
    return v20;
end;
v0.SendTradeRequest = function(v24, v25) --[[ Line: 92 ]] --[[ Name: SendTradeRequest ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_StarterGui_0 (copy)
    local v26 = nil;
    local v27, v28 = l_ReplicatedStorage_0.Remotes.PlayerData.Trading.RequestToTrade:InvokeServer(v24);
    if v27 then
        if v25 then
            return;
        else
            v26 = {
                Title = "Success", 
                Text = "Sent a Trade Request to " .. v24.Name .. "."
            };
        end;
    else
        v26 = {
            Title = "Failed", 
            Text = v28 or "Unknown error."
        };
    end;
    l_StarterGui_0:SetCore("SendNotification", v26);
end;
v0.StartTrading = function(v29, v30, v31) --[[ Line: 115 ]] --[[ Name: StartTrading ]]
    -- upvalues: v9 (copy), v0 (copy), l_LocalPlayer_0 (copy), v12 (copy), l_v2_0 (copy), v18 (copy), v10 (copy)
    v29.CurrentPlayerTradingWith = v30;
    v29.TradeInstance = v31;
    local l_Items_0 = v9.MenuUI.TradingPlayer.Holder.Bottom.Items;
    v9.ModalsOpenCnt = v9.ModalsOpenCnt + 1;
    v9:CheckMobileControlsShouldBeVisible();
    local function v50(v33, v34, _, v36, v37) --[[ Line: 123 ]] --[[ Name: connectPlayerSocket ]]
        -- upvalues: v29 (copy), v0 (ref), l_LocalPlayer_0 (ref), v12 (ref), v9 (ref)
        v33.ChildAdded:Connect(function(v38) --[[ Line: 124 ]]
            -- upvalues: v34 (copy), v36 (copy), v37 (copy), v29 (ref)
            local v39 = false;
            if not v38:IsA("Configuration") then
                return;
            else
                local l_v34_0 = v34;
                local v41, v42;
                if v36 then
                    v42 = v38.Name;
                    v39 = v42;
                end;
                if not v39 then
                    v41 = {};
                    for v43, v44 in pairs(v38:GetAttributes()) do
                        v41[v43] = v44;
                    end;
                    v41.UID = v38.Name;
                    v42 = v41;
                end;
                v39 = false;
                table.insert(l_v34_0, v42);
                if v37 and v37.item_added_cb then
                    v37.item_added_cb(v38);
                end;
                v29:DoAcceptButtonCntdwn();
                return;
            end;
        end);
        v33.ChildRemoved:Connect(function(v45) --[[ Line: 138 ]]
            -- upvalues: v36 (copy), v34 (copy), v37 (copy), v29 (ref)
            if not v45:IsA("Configuration") then
                return;
            else
                if v36 then
                    local v46 = table.find(v34, v45.Name);
                    if v46 then
                        table.remove(v34, v46);
                    end;
                else
                    for v47, v48 in v34 do
                        if v48.UID == v45.Name then
                            table.remove(v34, v47);
                            break;
                        end;
                    end;
                end;
                if v37 and v37.item_removed_cb then
                    v37.item_removed_cb(v45);
                end;
                v29:DoAcceptButtonCntdwn();
                return;
            end;
        end);
        v33.Changed:Connect(function(_) --[[ Line: 166 ]]
            -- upvalues: v0 (ref), v33 (copy), l_LocalPlayer_0 (ref), v29 (ref), v12 (ref), v9 (ref)
            v0:UpdateMessage();
            if v33.Name ~= tostring(l_LocalPlayer_0.UserId) then
                return;
            elseif v29.TradeInstance[tostring(l_LocalPlayer_0.UserId)].Value then
                v29:SetAcceptButtonStatus("red");
                v12(v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Buttons.Accept.mText, "CANCEL");
                return;
            else
                v29:DoAcceptButtonCntdwn();
                return;
            end;
        end);
    end;
    local function _() --[[ Line: 182 ]] --[[ Name: updateCounts ]]
        -- upvalues: l_Items_0 (copy), v29 (copy)
        l_Items_0.YourInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.YourOffer), (tostring(12)));
        l_Items_0.TheirInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.TheirOffer), (tostring(12)));
    end;
    v29.YouAcceptedBool = v31:WaitForChild((tostring(l_LocalPlayer_0.UserId)));
    v29.TheyAcceptedBool = v31:WaitForChild((tostring(v30.UserId)));
    local v52 = v29.TheyAcceptedBool:WaitForChild("PremiumCurrencyOffer", 12);
    local v53 = v29.YouAcceptedBool:WaitForChild("PremiumCurrencyOffer", 12);
    local v54 = v29.TradeInstance:WaitForChild("accd", 12);
    if not v52 or not v53 or not v54 then
        if v29.YouAcceptedBool.Parent then
            l_v2_0.EndTrade:FireServer();
        end;
        return;
    else
        local l_TheirPremiumCurrency_0 = l_Items_0.TheirPremiumCurrency;
        local l_YourPremiumCurrency_0 = l_Items_0.YourPremiumCurrency;
        local function _() --[[ Line: 207 ]] --[[ Name: updTheirPremiumCurrencyFrame ]]
            -- upvalues: l_TheirPremiumCurrency_0 (copy), v18 (ref), v29 (copy)
            l_TheirPremiumCurrency_0.Amount.Text = v18(v29.TheirPremiumCurrencyOffer);
            l_TheirPremiumCurrency_0.Visible = v29.TheirPremiumCurrencyOffer > 0;
        end;
        v52.Changed:Connect(function() --[[ Line: 212 ]]
            -- upvalues: v29 (copy), v52 (copy), l_TheirPremiumCurrency_0 (copy), v18 (ref)
            v29.TheirPremiumCurrencyOffer = v52.Value;
            l_TheirPremiumCurrency_0.Amount.Text = v18(v29.TheirPremiumCurrencyOffer);
            l_TheirPremiumCurrency_0.Visible = v29.TheirPremiumCurrencyOffer > 0;
            v29:DoAcceptButtonCntdwn();
        end);
        v53.Changed:Connect(function() --[[ Line: 220 ]]
            -- upvalues: v29 (copy), v53 (copy), l_YourPremiumCurrency_0 (copy), v18 (ref)
            v29.YourPremiumCurrencyOffer = v53.Value;
            if not l_YourPremiumCurrency_0.Amount:IsFocused() then
                l_YourPremiumCurrency_0.Amount.Text = v29.YourPremiumCurrencyOffer > 0 and v18(v29.YourPremiumCurrencyOffer) or "";
            end;
            v29:DoAcceptButtonCntdwn();
        end);
        v29.TheirPremiumCurrencyOffer = v52.Value;
        v29.YourPremiumCurrencyOffer = v53.Value;
        l_YourPremiumCurrency_0.Amount.Text = "";
        local v58 = not v10.PolicyInfo.ArePaidRandomItemsRestricted and v10.PolicyInfo.IsPaidItemTradingAllowed and v29.CurrentPlayerTradingWith:GetAttribute("PaidItemsRestricted") == false;
        l_YourPremiumCurrency_0.Amount.TextEditable = v58;
        l_TheirPremiumCurrency_0.Amount.Text = v18(v29.TheirPremiumCurrencyOffer);
        l_TheirPremiumCurrency_0.Visible = v29.TheirPremiumCurrencyOffer > 0;
        v50(v29.YouAcceptedBool, v29.YourOffer, "YouAccepted", true, {
            item_added_cb = function(v59) --[[ Line: 239 ]] --[[ Name: item_added_cb ]]
                -- upvalues: v10 (ref), v9 (ref), l_v2_0 (ref), v29 (copy), l_Items_0 (copy)
                local l_Name_0 = v59.Name;
                local l_v10_ItemByUID_0 = v10:GetItemByUID(l_Name_0);
                if not l_v10_ItemByUID_0 then
                    return;
                else
                    local l_v9_UIItemButton_0 = v9:CreateUIItemButton(l_v10_ItemByUID_0.CATEGORY, l_v10_ItemByUID_0);
                    l_v9_UIItemButton_0.Size = UDim2.fromOffset(72, 72);
                    l_v9_UIItemButton_0.MouseButton1Down:Connect(function() --[[ Line: 250 ]]
                        -- upvalues: l_v2_0 (ref), l_Name_0 (copy)
                        l_v2_0.RemoveItem:FireServer(l_Name_0);
                    end);
                    l_v9_UIItemButton_0.LayoutOrder = #v29.YourOffer;
                    l_v9_UIItemButton_0.Name = l_Name_0;
                    l_Items_0.YourItems.Items.AddItem.Visible = #v29.YourOffer ~= 12;
                    l_Items_0.YourInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.YourOffer), (tostring(12)));
                    l_Items_0.TheirInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.TheirOffer), (tostring(12)));
                    l_v9_UIItemButton_0.Parent = l_Items_0.YourItems.Items;
                    return;
                end;
            end, 
            item_removed_cb = function(v63) --[[ Line: 261 ]] --[[ Name: item_removed_cb ]]
                -- upvalues: l_Items_0 (copy), v29 (copy), v9 (ref)
                l_Items_0.YourInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.YourOffer), (tostring(12)));
                l_Items_0.TheirInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.TheirOffer), (tostring(12)));
                l_Items_0.YourItems.Items.AddItem.Visible = true;
                local l_FirstChild_0 = l_Items_0.YourItems.Items:FindFirstChild(v63.Name);
                if l_FirstChild_0 then
                    l_FirstChild_0:Destroy();
                end;
                v9:KillCurrentHover();
            end
        });
        v50(v29.TheyAcceptedBool, v29.TheirOffer, "TheyAccepted", false, {
            item_added_cb = function(v65) --[[ Line: 274 ]] --[[ Name: item_added_cb ]]
                -- upvalues: l_Items_0 (copy), v29 (copy), v9 (ref)
                l_Items_0.YourInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.YourOffer), (tostring(12)));
                l_Items_0.TheirInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.TheirOffer), (tostring(12)));
                local v66 = {};
                for v67, v68 in pairs(v65:GetAttributes()) do
                    v66[v67] = v68;
                end;
                v66.UID = v65.Name;
                local l_v66_0 = v66;
                v66 = v9:CreateUIItemButton(l_v66_0.CATEGORY, l_v66_0);
                v66.Name = l_v66_0.UID;
                v66.Size = UDim2.fromOffset(72, 72);
                v66.Parent = l_Items_0.TheirItems.Items;
            end, 
            item_removed_cb = function(v70) --[[ Line: 284 ]] --[[ Name: item_removed_cb ]]
                -- upvalues: l_Items_0 (copy), v29 (copy)
                l_Items_0.YourInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.YourOffer), (tostring(12)));
                l_Items_0.TheirInfo.TradeAmount.Text = ("%* / %*"):format(tostring(#v29.TheirOffer), (tostring(12)));
                local l_FirstChild_1 = l_Items_0.TheirItems.Items:FindFirstChild(v70.Name);
                if l_FirstChild_1 then
                    l_FirstChild_1:Destroy();
                end;
            end
        });
        v54.Changed:Connect(function() --[[ Line: 295 ]]
            -- upvalues: v29 (copy)
            if v29.YouAcceptedBool.Value then
                v29:DoAcceptButtonCntdwn();
            end;
        end);
        v9.CanChangeTabs = false;
        v9.MenuUI.OtherPlayerInventory.Visible = false;
        table.clear(v10.Cache.OtherPlayerInventory);
        v9:CloseAllTabs();
        v9:SetupTradeUI(v30);
        l_Items_0.YourInfo.TradeAmount.Text = ("0 / %*"):format((tostring(12)));
        l_Items_0.TheirInfo.TradeAmount.Text = ("0 / %*"):format((tostring(12)));
        v29:UpdateMessage();
        v29:SetAcceptButtonStatus("green");
        v12(l_Items_0.Buttons.Accept.mText, "ACCEPT");
        v9.MenuUI.TradingPlayer.Holder.Visible = true;
        v9.MenuUI.ItemInputSelection.Visible = false;
        v9.MenuUI.TradingPlayer.Visible = true;
        l_Items_0.YourItems.Items.AddItem.Visible = true;
        return;
    end;
end;
v0.StopTrading = function(v72, v73) --[[ Line: 321 ]] --[[ Name: StopTrading ]]
    -- upvalues: v9 (copy), l_SoundService_0 (copy), v18 (copy), l_StarterGui_0 (copy), v0 (copy)
    v9.ModalsOpenCnt = v9.ModalsOpenCnt - 1;
    v9:CheckMobileControlsShouldBeVisible();
    if v73 then
        l_SoundService_0.Game.Local.Menu.UI.Purchase:Play();
        v9:Modal("PURCHASE_SUCCESSFUL", {
            Title = "TRADE SUCCESSFUL", 
            Description = ("Received %* new items%*"):format(tostring(#v72.TheirOffer), if v72.TheirPremiumCurrencyOffer > 0 then (" and %* Premium."):format((v18(v72.TheirPremiumCurrencyOffer))) else "."), 
            Icon = "rbxassetid://120196579514013"
        }, function(v74) --[[ Line: 332 ]]
            -- upvalues: v9 (ref)
            if v74 then
                v9:ChangeTab("Inventory", true);
            end;
        end);
    else
        l_SoundService_0.Game.Local.Menu.UI.Error:Play();
        l_StarterGui_0:SetCore("SendNotification", {
            Title = "Trade Declined.", 
            Text = "The trade was declined.", 
            Duration = 3
        });
        if v0.CurInputMaid then
            v0.CurInputMaid:CleanUp();
        end;
    end;
    v0.CurInputMaid = nil;
    v0.Busy = false;
    table.clear(v72.YourOffer);
    table.clear(v72.TheirOffer);
    v9.CanChangeTabs = true;
    v9.MenuUI.TradingPlayer.Visible = false;
end;
v0.UpdateMessage = function(v75) --[[ Line: 360 ]] --[[ Name: UpdateMessage ]]
    -- upvalues: v9 (copy)
    v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Message.TextColor3 = Color3.fromRGB(235, 237, 244);
    if v75.YouAcceptedBool.Value and not v75.TheyAcceptedBool.Value then
        v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Message.Text = "YOU ACCEPTED, AWAITING THEIR DECISION...";
        return;
    elseif v75.TheyAcceptedBool.Value and not v75.YouAcceptedBool.Value then
        v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Message.Text = "PLAYER ACCEPTED, AWAITING YOUR DECISION...";
        v75:DoAcceptButtonCntdwn();
        return;
    else
        v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Message.Text = "";
        return;
    end;
end;
v0.SetAcceptButtonStatus = function(_, v77) --[[ Line: 374 ]] --[[ Name: SetAcceptButtonStatus ]]
    -- upvalues: v9 (copy)
    local l_Accept_0 = v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Buttons.Accept;
    l_Accept_0.mText.TextColor3 = v77 ~= "grey" and Color3.fromRGB(235, 237, 244) or Color3.fromRGB(126, 127, 131);
    l_Accept_0.UIGradient_Boring.Enabled = v77 ~= "green";
    l_Accept_0.UIGradient_Enabled.Enabled = v77 == "green";
    l_Accept_0.BackgroundColor3 = if v77 == "red" then Color3.fromRGB(254, 60, 69) else if v77 == "grey" then Color3.fromRGB(113, 113, 113) else Color3.fromRGB(219, 221, 227);
    l_Accept_0.AutoButtonColor = v77 ~= "grey";
end;
v0.AcceptCurrentTrade = function(v79) --[[ Line: 384 ]] --[[ Name: AcceptCurrentTrade ]]
    -- upvalues: v10 (copy), v9 (copy), l_SoundService_0 (copy), l_v2_0 (copy)
    if #v79.TheirOffer - #v79.YourOffer > v10.Data.InventorySpace - v10:GetInventorySpace() then
        v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Message.TextColor3 = Color3.fromRGB(255, 58, 58);
        v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Message.Text = "NOT ENOUGH SPACE IN INVENTORY.";
        l_SoundService_0.Game.Local.Menu.UI.Error:Play();
        return;
    else
        l_v2_0.AcceptDecline:FireServer(true);
        return;
    end;
end;
v0.CancelAcceptCurrentTrade = function(_) --[[ Line: 397 ]] --[[ Name: CancelAcceptCurrentTrade ]]
    -- upvalues: l_v2_0 (copy)
    l_v2_0.AcceptDecline:FireServer(false);
end;
v0.DoAcceptButtonCntdwn = function(v81) --[[ Line: 401 ]] --[[ Name: DoAcceptButtonCntdwn ]]
    -- upvalues: l_LocalPlayer_0 (copy), v12 (copy), v9 (copy), l_RunService_0 (copy)
    if v81.TradeInstance[tostring(l_LocalPlayer_0.UserId)].Value then
        return;
    else
        v81:SetAcceptButtonStatus("grey");
        if v81.CountingAcceptCooldownDown then
            return;
        else
            v81.CountingAcceptCooldownDown = true;
            task.spawn(function() --[[ Line: 414 ]]
                -- upvalues: v81 (copy), l_LocalPlayer_0 (ref), v12 (ref), v9 (ref), l_RunService_0 (ref)
                while true do
                    local v82 = workspace:GetServerTimeNow() - v81.TradeInstance.accd.Value;
                    if v82 < 3 and not v81.TradeInstance[tostring(l_LocalPlayer_0.UserId)].Value then
                        v12(v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Buttons.Accept.mText, (("ACCEPT (%*)"):format((tostring((math.ceil(3 - v82)))))));
                        l_RunService_0.Heartbeat:Wait();
                    else
                        break;
                    end;
                end;
                if v81.TradeInstance[tostring(l_LocalPlayer_0.UserId)].Value then
                    v81:SetAcceptButtonStatus("red");
                    v12(v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Buttons.Accept.mText, "CANCEL");
                else
                    v81:SetAcceptButtonStatus("green");
                    v12(v9.MenuUI.TradingPlayer.Holder.Bottom.Items.Buttons.Accept.mText, "ACCEPT");
                end;
                v81.CountingAcceptCooldownDown = false;
            end);
            return;
        end;
    end;
end;
v0.Init = function() --[[ Line: 440 ]] --[[ Name: Init ]]
    -- upvalues: v9 (copy), l_v2_0 (copy), v0 (copy), v10 (copy), v18 (copy), l_UserInputService_0 (copy), l_RunService_0 (copy), l_Players_0 (copy), l_ReplicatedStorage_0 (copy), l_SoundService_0 (copy), v11 (copy)
    local l_TradingPlayer_0 = v9.MenuUI.TradingPlayer;
    local l_Items_1 = l_TradingPlayer_0.Holder.Bottom.Items;
    l_TradingPlayer_0.Holder.Top.Close.MouseButton1Down:Connect(function() --[[ Line: 445 ]]
        -- upvalues: l_v2_0 (ref)
        l_v2_0.EndTrade:FireServer();
    end);
    l_Items_1.Buttons.Decline.MouseButton1Down:Connect(function() --[[ Line: 448 ]]
        -- upvalues: l_v2_0 (ref)
        l_v2_0.EndTrade:FireServer();
    end);
    l_Items_1.Buttons.Accept.MouseButton1Down:Connect(function() --[[ Line: 451 ]]
        -- upvalues: v0 (ref)
        if not v0.YouAcceptedBool.Value then
            if workspace:GetServerTimeNow() - v0.TradeInstance.accd.Value < 3 then
                return;
            else
                v0:AcceptCurrentTrade();
                return;
            end;
        else
            v0:CancelAcceptCurrentTrade();
            return;
        end;
    end);
    l_Items_1.YourItems.Items.AddItem.MouseButton1Down:Connect(function() --[[ Line: 462 ]]
        -- upvalues: v0 (ref), v9 (ref), l_v2_0 (ref), l_TradingPlayer_0 (copy)
        v0.CurInputMaid = v9:SelectItemsForInput(12 - #v0.YourOffer, v0.YourOffer, false, function(v85) --[[ Line: 463 ]]
            -- upvalues: l_v2_0 (ref), l_TradingPlayer_0 (ref)
            if v85 then
                l_v2_0.AddItems:FireServer(v85);
            end;
            l_TradingPlayer_0.Holder.Visible = true;
        end);
        l_TradingPlayer_0.Holder.Visible = false;
    end);
    if not v10.PolicyInfo.ArePaidRandomItemsRestricted and v10.PolicyInfo.IsPaidItemTradingAllowed then
        local l_Amount_0 = l_Items_1.YourPremiumCurrency.Amount;
        local v87 = false;
        local l_l_Amount_0_0 = l_Amount_0 --[[ copy: 2 -> 6 ]];
        local function _() --[[ Line: 477 ]] --[[ Name: updYourPremiumCurrencyOffer ]]
            -- upvalues: l_l_Amount_0_0 (copy), v0 (ref), v18 (ref)
            l_l_Amount_0_0.Text = v0.YourPremiumCurrencyOffer > 0 and v18(v0.YourPremiumCurrencyOffer) or "";
        end;
        local function v92() --[[ Line: 481 ]] --[[ Name: submitPremiumCurrencyOffer ]]
            -- upvalues: l_Items_1 (copy), v0 (ref), l_l_Amount_0_0 (copy), v18 (ref), v9 (ref), v10 (ref), l_v2_0 (ref)
            l_Items_1.YourPremiumCurrency.Submit.Visible = false;
            if not v0.CurrentPlayerTradingWith or v0.CurrentPlayerTradingWith:GetAttribute("PaidItemsRestricted") then
                l_l_Amount_0_0.Text = v0.YourPremiumCurrencyOffer > 0 and v18(v0.YourPremiumCurrencyOffer) or "";
                return;
            else
                local v90 = string.gsub(l_l_Amount_0_0.Text, ",", "");
                local v91 = v90 == "" and 0 or tonumber(v90);
                if not v91 or v91 ~= v91 or v91 == 1e999 or math.floor(v91) ~= v91 or v91 < 0 then
                    v9:ErrorText("Invalid number. Must be a valid integer.");
                    l_l_Amount_0_0.Text = v0.YourPremiumCurrencyOffer > 0 and v18(v0.YourPremiumCurrencyOffer) or "";
                    return;
                elseif v10.Data.PremiumCurrency < v91 then
                    v9:ErrorText("You don't have this much.");
                    l_l_Amount_0_0.Text = v0.YourPremiumCurrencyOffer > 0 and v18(v0.YourPremiumCurrencyOffer) or "";
                    return;
                else
                    l_v2_0.SetPremiumCurrencyOffer:FireServer(v91);
                    return;
                end;
            end;
        end;
        do
            local l_v87_0 = v87;
            v9:InitializeButton(l_Items_1.YourPremiumCurrency.Submit, function() --[[ Line: 506 ]]
                -- upvalues: l_l_Amount_0_0 (copy), v92 (copy)
                if l_l_Amount_0_0:IsFocused() then
                    l_l_Amount_0_0:ReleaseFocus();
                end;
                v92();
            end, false, 2, nil, nil, {
                mdown = function() --[[ Line: 513 ]] --[[ Name: mdown ]]
                    -- upvalues: l_v87_0 (ref)
                    l_v87_0 = true;
                end, 
                mup = function() --[[ Line: 516 ]] --[[ Name: mup ]]
                    -- upvalues: l_v87_0 (ref), l_l_Amount_0_0 (copy), v0 (ref), v18 (ref)
                    l_v87_0 = false;
                    if not l_l_Amount_0_0:IsFocused() then
                        l_l_Amount_0_0.Text = v0.YourPremiumCurrencyOffer > 0 and v18(v0.YourPremiumCurrencyOffer) or "";
                    end;
                end
            });
            l_Amount_0.Focused:Connect(function() --[[ Line: 525 ]]
                -- upvalues: l_UserInputService_0 (ref), l_Items_1 (copy)
                if l_UserInputService_0.GamepadEnabled or l_UserInputService_0.TouchEnabled then
                    l_Items_1.YourPremiumCurrency.Submit.Visible = true;
                end;
            end);
            l_Amount_0.FocusLost:Connect(function(v94) --[[ Line: 530 ]]
                -- upvalues: v92 (copy), l_RunService_0 (ref), l_v87_0 (ref), l_l_Amount_0_0 (copy), v0 (ref), v18 (ref), l_Items_1 (copy)
                if v94 then
                    v92();
                    return;
                else
                    task.spawn(function() --[[ Line: 537 ]]
                        -- upvalues: l_RunService_0 (ref), l_v87_0 (ref), l_l_Amount_0_0 (ref), v0 (ref), v18 (ref), l_Items_1 (ref)
                        l_RunService_0.RenderStepped:Wait();
                        if not l_v87_0 and not l_l_Amount_0_0:IsFocused() then
                            l_l_Amount_0_0.Text = v0.YourPremiumCurrencyOffer > 0 and v18(v0.YourPremiumCurrencyOffer) or "";
                            l_Items_1.YourPremiumCurrency.Submit.Visible = false;
                        end;
                    end);
                    return;
                end;
            end);
        end;
    end;
    local l_Trade_0 = v9.MenuUI.Inventory.Bottom.Trade;
    local l_SearchBox_0 = l_Trade_0.Buttons.SearchBox;
    l_SearchBox_0:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 552 ]]
        -- upvalues: l_SearchBox_0 (copy), l_Trade_0 (copy), l_Players_0 (ref)
        local v97 = string.lower(l_SearchBox_0.Text);
        for _, v99 in pairs(l_Trade_0.Contents:GetChildren()) do
            if v99:IsA("Frame") and v99.Name ~= "Divider" then
                if v97 == "" then
                    v99.Visible = true;
                else
                    local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId((tonumber(v99.Name)));
                    if l_l_Players_0_PlayerByUserId_0 then
                        local v101 = true;
                        if string.sub(string.lower(l_l_Players_0_PlayerByUserId_0.Name), 1, #v97) ~= v97 then
                            v101 = string.sub(string.lower(l_l_Players_0_PlayerByUserId_0.DisplayName), 1, #v97) == v97;
                        end;
                        v99.Visible = v101;
                    end;
                end;
            end;
        end;
    end);
    l_ReplicatedStorage_0.Remotes.PlayerData.Trading.TradeStarted.OnClientEvent:Connect(function(...) --[[ Line: 573 ]]
        -- upvalues: v0 (ref)
        v0:StartTrading(...);
    end);
    l_v2_0.EndTrade.OnClientEvent:Connect(function(v102) --[[ Line: 576 ]]
        -- upvalues: v0 (ref)
        v0:StopTrading(v102);
    end);
    l_ReplicatedStorage_0.Remotes.PlayerData.Trading.TradeRequested.OnClientEvent:Connect(function(v103) --[[ Line: 580 ]]
        -- upvalues: l_SoundService_0 (ref), v11 (ref), v0 (ref)
        l_SoundService_0.Game.Local.Notifications.TradeRequest:Play();
        v11({
            Title = "Trade Request", 
            Text = v103.Name .. " would like to trade with you.", 
            Icon = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v103.CharacterAppearanceId), 
            Button1 = "Accept", 
            Button2 = "Decline", 
            Duration = 8
        }, function(v104) --[[ Line: 589 ]]
            -- upvalues: v0 (ref), v103 (copy)
            if v104 ~= "Accept" then
                return;
            else
                v0.SendTradeRequest(v103, true);
                return;
            end;
        end);
    end);
end;
return v0;