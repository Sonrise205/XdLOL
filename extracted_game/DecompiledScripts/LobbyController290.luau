local v0 = {
    InLobby = false, 
    CanUseSpectateBoard = true
};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("GuiService");
local _ = game:GetService("UserInputService");
local l_Players_0 = game:GetService("Players");
local _ = game:GetService("CollectionService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v9 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v10 = require(l_ReplicatedStorage_0.Modules.Controllers.SpectateController);
local v11 = require(l_ReplicatedStorage_0.Modules.Controllers.DailyRewardController);
local v12 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v13 = require(l_ReplicatedStorage_0.Modules.Controllers.StoreController);
local v14 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v15 = require(l_ReplicatedStorage_0.Modules.Configs.ShopOffers);
local v16 = require(l_ReplicatedStorage_0.Modules.Configs.LobbyLeaderboardConfig);
local v17 = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v18 = require(script.AmbienceSoundLibrary);
local l_Variables_0 = l_ReplicatedStorage_0:WaitForChild("Variables");
local l_SvRegion_0 = l_Variables_0:WaitForChild("SvRegion");
local l_SvTradingHub_0 = l_Variables_0:WaitForChild("SvTradingHub");
local l_ClEditingMobileHUD_0 = l_Variables_0:WaitForChild("Client"):WaitForChild("ClEditingMobileHUD");
local v23 = if l_SvTradingHub_0.Value then v16.TradingHubLobby else v16.DefaultLobby;
local function _() --[[ Line: 55 ]] --[[ Name: NetworkPingDisplayUpdate ]]
    -- upvalues: v9 (copy), l_SvRegion_0 (copy), l_LocalPlayer_0 (copy)
    v9.LobbyUI.Location.Region.Text = l_SvRegion_0.Value;
    v9.LobbyUI.Location.Ping.Text = tostring((math.floor(l_LocalPlayer_0:GetNetworkPing() * 1000))) .. "ms";
end;
local function v30(v25) --[[ Line: 61 ]] --[[ Name: comma_value ]]
    local v26 = tostring(v25);
    local _ = nil;
    repeat
        local v28, v29 = string.gsub(v26, "^(-?%d+)(%d%d%d)", "%1,%2");
        v26 = v28;
    until v29 == 0;
    return v26;
end;
local v31 = {
    [1] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), 
        ColorSequenceKeypoint.new(0.152, Color3.fromRGB(255, 232, 101)), 
        ColorSequenceKeypoint.new(0.704, Color3.fromRGB(255, 191, 87)), 
        ColorSequenceKeypoint.new(1, Color3.fromRGB(206, 139, 63))
    }), 
    [2] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), 
        ColorSequenceKeypoint.new(0.152, Color3.fromRGB(197, 209, 218)), 
        ColorSequenceKeypoint.new(0.704, Color3.fromRGB(185, 185, 185)), 
        ColorSequenceKeypoint.new(1, Color3.fromRGB(144, 144, 144))
    }), 
    [3] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 207, 158)), 
        ColorSequenceKeypoint.new(0.152, Color3.fromRGB(176, 137, 83)), 
        ColorSequenceKeypoint.new(0.704, Color3.fromRGB(185, 136, 80)), 
        ColorSequenceKeypoint.new(1, Color3.fromRGB(144, 85, 37))
    })
};
local function v64() --[[ Line: 96 ]] --[[ Name: SetupSpectateBoard ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy), l_TweenService_0 (copy), l_RunService_0 (copy), v0 (copy), v10 (copy)
    if workspace.Lobby:GetAttribute("NoLeaderboards") then
        return;
    else
        local v32 = {};
        local l_SpectateBoardScreenUI_0 = l_ReplicatedStorage_0.Assets.UI.SurfaceGUIs.Lobby.SpectateBoardScreenUI;
        l_SpectateBoardScreenUI_0.Parent = l_LocalPlayer_0.PlayerGui;
        local l_Frame_0 = l_SpectateBoardScreenUI_0.Frame;
        local l_Bottom_0 = l_Frame_0.Bottom;
        local l_Bottom_Loading_0 = l_Frame_0.Bottom_Loading;
        local l_SpectateBoard_0 = workspace.Lobby.Interactable:WaitForChild("SpectateBoard");
        local l_List_0 = l_SpectateBoard_0:WaitForChild("List");
        local l_Players_1 = l_SpectateBoard_0:WaitForChild("Players");
        l_SpectateBoardScreenUI_0.Adornee = l_SpectateBoard_0:WaitForChild("Screen");
        l_TweenService_0:Create(l_Frame_0.Top.Live.Frame, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1), {
            BackgroundTransparency = 0.75
        }):Play();
        l_Players_1.Changed:Connect(function() --[[ Line: 117 ]]
            -- upvalues: l_Frame_0 (copy), l_Players_1 (copy)
            l_Frame_0.Top.CurrentMatches.Playercount.Text = tostring(l_Players_1.Value) .. " PLAYERS IN-MATCH";
        end);
        l_Frame_0.Top.CurrentMatches.Playercount.Text = tostring(l_Players_1.Value) .. " PLAYERS IN-MATCH";
        l_Bottom_Loading_0:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 122 ]]
            -- upvalues: l_Bottom_Loading_0 (copy), l_Frame_0 (copy), l_RunService_0 (ref)
            if not l_Bottom_Loading_0.Visible then
                return;
            else
                local l_Spinner_0 = l_Frame_0.Bottom_Loading.Spinner;
                while l_Bottom_Loading_0.Visible do
                    l_Spinner_0.Rotation = l_Spinner_0.Rotation + l_RunService_0.RenderStepped:Wait() * 180;
                end;
                return;
            end;
        end);
        local function v43(v41, v42) --[[ Line: 132 ]] --[[ Name: SpectateBoard_ExpandMatchButton ]]
            -- upvalues: l_TweenService_0 (ref)
            l_TweenService_0:Create(v41, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = UDim2.new(1, 0, 0, v42 and v41:GetAttribute("YExpanded") or v41:GetAttribute("YNormal"))
            }):Play();
            v41.Selectable = not v42;
        end;
        local function v51(v44) --[[ Line: 138 ]] --[[ Name: SpectateBoard_InitializeMatchButton ]]
            -- upvalues: v32 (copy), v43 (copy), v0 (ref), v10 (ref)
            local v45 = {
                v44, 
                false
            };
            table.insert(v32, v45);
            local function v48() --[[ Line: 143 ]] --[[ Name: expand ]]
                -- upvalues: v45 (copy), v32 (ref), v43 (ref), v44 (copy)
                v45[2] = not v45[2];
                if v45[2] then
                    for _, v47 in pairs(v32) do
                        if v47[2] and v47 ~= v45 then
                            v47[2] = false;
                            v43(v47[1], false);
                        end;
                    end;
                end;
                v43(v44, v45[2]);
            end;
            v44.MouseButton1Down:Connect(v48);
            v44.TouchTap:Connect(v48);
            local function v49() --[[ Line: 162 ]] --[[ Name: req ]]
                -- upvalues: v0 (ref), v10 (ref), v44 (copy)
                if not v0.CanUseSpectateBoard then
                    return;
                else
                    v10:RequestToSpectateMatch(v44.Name);
                    return;
                end;
            end;
            v44:WaitForChild("Spectate").MouseButton1Down:Connect(v49);
            v44.Spectate.TouchTap:Connect(v49);
            v44.AncestryChanged:Connect(function() --[[ Line: 173 ]]
                -- upvalues: v44 (copy), v32 (ref), v45 (copy)
                if v44.Parent then
                    return;
                else
                    local v50 = table.find(v32, v45);
                    if v50 then
                        table.remove(v32, v50);
                    end;
                    return;
                end;
            end);
        end;
        local function v60(v52) --[[ Line: 183 ]] --[[ Name: SpectateBoard_InitializeMatch ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), v51 (copy), l_Bottom_0 (copy)
            local v53 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.SpectateBoard.ActiveMatch:Clone();
            for _, v55 in pairs(v52:GetChildren()) do
                local v56 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.SpectateBoard.ActiveMatch_PlrIcon:Clone();
                v56.LayoutOrder = v55.Name == "A" and 0 or 2;
                v56.Name = tostring(v55.Value);
                v56.Parent = v53.Players;
                v56.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=48&h=48"):format(v55.Value);
                local v57 = nil;
                do
                    local l_v57_0 = v57;
                    l_v57_0 = v55.AncestryChanged:Connect(function() --[[ Line: 194 ]]
                        -- upvalues: v55 (copy), l_v57_0 (ref), v56 (copy)
                        if v55.Parent then
                            return;
                        else
                            l_v57_0:Disconnect();
                            if v56 and v56.Parent then
                                v56:Destroy();
                            end;
                            return;
                        end;
                    end);
                end;
            end;
            v53.Image = v52:GetAttribute("Image");
            v53.Name = v52.Name;
            v51(v53);
            v53.Parent = l_Bottom_0;
            local v59 = nil;
            v59 = v52.AncestryChanged:Connect(function() --[[ Line: 212 ]]
                -- upvalues: v52 (copy), v59 (ref), v53 (copy)
                if v52.Parent then
                    return;
                else
                    v59:Disconnect();
                    v53:Destroy();
                    return;
                end;
            end);
        end;
        for _, v62 in pairs(l_List_0:GetChildren()) do
            if v62:IsA("Configuration") then
                v60(v62);
            end;
        end;
        l_List_0.ChildAdded:Connect(function(v63) --[[ Line: 225 ]]
            -- upvalues: v60 (copy)
            if v63:IsA("Configuration") then
                v60(v63);
            end;
        end);
        return;
    end;
end;
local function v68() --[[ Line: 232 ]] --[[ Name: SetupStatsGuy ]]
    -- upvalues: l_Variables_0 (copy), v9 (copy), l_LocalPlayer_0 (copy)
    if l_Variables_0.SvTradingHub.Value then
        return;
    else
        local l_StatsGuy_0 = workspace.Lobby.Interactable:WaitForChild("StatsGuy");
        local v66 = l_StatsGuy_0:Clone();
        v66.Parent = workspace.Lobby.Interactable;
        l_StatsGuy_0:Destroy();
        local v67 = v66.Humanoid.Animator:LoadAnimation(v66.Animation);
        v67:Play(nil, nil, v67:GetAttribute("AnimSpeed"));
        v66:WaitForChild("HumanoidRootPart"):WaitForChild("StatsGuyPrompt").Triggered:Connect(function() --[[ Line: 247 ]]
            -- upvalues: v9 (ref), l_LocalPlayer_0 (ref)
            v9:ShowPlayerStats(l_LocalPlayer_0);
        end);
        return;
    end;
end;
local function v70() --[[ Line: 252 ]] --[[ Name: SetupShopGuy ]]
    -- upvalues: v9 (copy)
    local l_Store_0 = workspace.Lobby.Interactable:WaitForChild("Store");
    l_Store_0.Humanoid.Animator:LoadAnimation(l_Store_0.Animation):Play(nil, nil, 0.9);
    l_Store_0:WaitForChild("HumanoidRootPart"):WaitForChild("StorePrompt").Triggered:Connect(function() --[[ Line: 258 ]]
        -- upvalues: v9 (ref)
        v9:ChangeTab("Store", true);
    end);
end;
local function v118() --[[ Line: 263 ]] --[[ Name: SetupLeaderboards ]]
    -- upvalues: v23 (copy), l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy), v31 (copy), v30 (copy), v9 (copy), l_TweenService_0 (copy)
    local l_StatusText_0 = workspace.Lobby.Interactable.Leaderboards.StatusText;
    local l_NextRefreshIn_0 = workspace.Lobby.Interactable.Leaderboards.NextRefreshIn;
    local v73 = {};
    local function v78() --[[ Line: 268 ]] --[[ Name: updateStatus ]]
        -- upvalues: l_StatusText_0 (copy), l_NextRefreshIn_0 (copy), v73 (copy)
        local l_Value_0 = l_StatusText_0.Value;
        local l_Value_1 = l_NextRefreshIn_0.Value;
        for _, v77 in pairs(v73) do
            v77.Holder.RefreshTimer.Text = l_Value_0 .. (l_Value_1 == -1 and "" or tostring((math.floor(l_Value_1 / 60))) .. ":" .. string.format("%02i", l_Value_1 % 60));
        end;
    end;
    l_StatusText_0.Changed:Connect(v78);
    l_NextRefreshIn_0.Changed:Connect(v78);
    for _, v80 in pairs(v23) do
        local v81 = workspace.Lobby.Interactable.Leaderboards[v80.ModelName];
        local v82 = "AllTime";
        local v83 = 0;
        local v84 = l_ReplicatedStorage_0.Assets.UI.SurfaceGUIs.Lobby.Leaderboard:Clone();
        v84.Holder.Top.Title.Text = v80.UITitle;
        for _, v86 in v84.Holder.Holder2:GetChildren() do
            if not table.find(v80.Types, v86.Name) then
                v86:Destroy();
            end;
        end;
        for _, v88 in v84.Holder.Top.Buttons:GetChildren() do
            if v88:IsA("TextButton") and not table.find(v80.Types, v88.Name) then
                v88:Destroy();
            end;
        end;
        v84.Adornee = v81.Screen;
        v84.Parent = l_LocalPlayer_0.PlayerGui;
        table.insert(v73, v84);
        for _, v90 in pairs(v80.Types) do
            local l_FirstChild_0 = v81.List:FindFirstChild(v90);
            if not l_FirstChild_0 then
                warn((("%*::Could not find time_period folder %* for leaderboard %*."):format(script.Name, v90, v80)));
            else
                local l_FirstChild_1 = v84.Holder.Holder2:FindFirstChild(v90);
                if not l_FirstChild_1 then
                    warn((("%*::Could not find scrolling_frame %* for leaderboard %*."):format(script.Name, v90, v80)));
                    return;
                else
                    local v93 = {};
                    local function v100(v94) --[[ Line: 323 ]] --[[ Name: playerValueAdded ]]
                        -- upvalues: v93 (copy), v80 (copy), l_ReplicatedStorage_0 (ref), v31 (ref), v30 (ref), l_FirstChild_1 (copy)
                        if not v94:IsA("IntValue") or v93[v94] then
                            return;
                        else
                            local v95 = tonumber(v94.Name);
                            local l_v94_Attribute_0 = v94:GetAttribute("u");
                            local l_v94_Attribute_1 = v94:GetAttribute("t");
                            if not v95 or not l_v94_Attribute_0 or not l_v94_Attribute_1 then
                                return;
                            else
                                local v98 = (v80.Template or l_ReplicatedStorage_0.Assets.UI._Templates.LobbyLeaderboard.General):Clone();
                                if v95 < 4 then
                                    local l_UIGradient_0 = Instance.new("UIGradient");
                                    l_UIGradient_0.Color = v31[v95];
                                    l_UIGradient_0.Parent = v98.Rank;
                                end;
                                v98.Rank.Text = string.format("#%d", v95);
                                v98:FindFirstChild("Value", true).Text = v30(v94.Value);
                                v98.Username.Text = l_v94_Attribute_0;
                                v98.LayoutOrder = v95;
                                v98.Icon.Image = l_v94_Attribute_1;
                                v98.Parent = l_FirstChild_1;
                                v93[v94] = v98;
                                return;
                            end;
                        end;
                    end;
                    local function v102(v101) --[[ Line: 353 ]] --[[ Name: playerValueRemoved ]]
                        -- upvalues: v93 (copy)
                        if not v101:IsA("IntValue") then
                            return;
                        else
                            if v93[v101] and v93[v101].Parent then
                                v93[v101]:Destroy();
                            end;
                            v93[v101] = nil;
                            return;
                        end;
                    end;
                    l_FirstChild_0.ChildAdded:Connect(v100);
                    l_FirstChild_0.ChildRemoved:Connect(v102);
                    for _, v104 in pairs(l_FirstChild_0:GetChildren()) do
                        v100(v104);
                    end;
                end;
            end;
        end;
        do
            local l_v82_0, l_v83_0 = v82, v83;
            for _, v108 in pairs(v84.Holder.Top.Buttons:GetChildren()) do
                if v108:IsA("TextButton") then
                    local l_FirstChild_2 = v84.Holder.Holder2:FindFirstChild(v108.Name);
                    if l_FirstChild_2 then
                        if l_v82_0 == v108.Name then
                            v9:SetFilterBtnActive(v108, true);
                        end;
                        local function v117() --[[ Line: 385 ]] --[[ Name: initiated ]]
                            -- upvalues: l_v82_0 (ref), v108 (copy), v84 (copy), l_v83_0 (ref), v9 (ref), l_FirstChild_2 (copy), l_TweenService_0 (ref)
                            if l_v82_0 == v108.Name then
                                return;
                            else
                                local v110 = v84.Holder.Top.Buttons[l_v82_0].LayoutOrder >= v108.LayoutOrder and 1 or -1;
                                l_v83_0 = l_v83_0 + 1;
                                local l_l_v83_0_0 = l_v83_0;
                                l_v82_0 = v108.Name;
                                for _, v113 in pairs(v84.Holder.Top.Buttons:GetChildren()) do
                                    if v113:IsA("TextButton") then
                                        v9:SetFilterBtnActive(v113, v113 == v108);
                                    end;
                                end;
                                for _, v115 in pairs(v84.Holder.Holder2:GetChildren()) do
                                    local v116 = v115 == l_FirstChild_2;
                                    if v116 then
                                        v115.Position = UDim2.fromScale(-v110, 0);
                                        v115.Visible = true;
                                    else
                                        v115.Position = UDim2.fromScale(0, 0);
                                    end;
                                    l_TweenService_0:Create(v115, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        Position = v116 and UDim2.fromScale(0, 0) or UDim2.fromScale(v110, 0)
                                    }):Play();
                                    if not v116 then
                                        task.delay(0.4, function() --[[ Line: 415 ]]
                                            -- upvalues: l_v83_0 (ref), l_l_v83_0_0 (copy), v115 (copy)
                                            if l_v83_0 ~= l_l_v83_0_0 then
                                                return;
                                            else
                                                v115.Visible = false;
                                                return;
                                            end;
                                        end);
                                    end;
                                end;
                                return;
                            end;
                        end;
                        v108.MouseButton1Down:Connect(v117);
                        v108.TouchTap:Connect(v117);
                    end;
                end;
            end;
        end;
    end;
    v78();
end;
local v119 = v12.new();
local function v124() --[[ Line: 438 ]] --[[ Name: setupAmbience ]]
    -- upvalues: l_Variables_0 (copy), v119 (copy), v18 (copy)
    if l_Variables_0.SvTradingHub.Value then
        return;
    else
        v119:CleanUp();
        local l_Ambience_0 = workspace.Lobby.Interactable:WaitForChild("Ambience");
        for _, v122 in pairs(l_Ambience_0:GetChildren()) do
            if v122.Name == "WORLD_AMBIENCE_CLTRIGGER" then
                v119:GiveTask(task.defer(function() --[[ Line: 450 ]]
                    -- upvalues: v122 (copy), v18 (ref)
                    local l_WorldSound_0 = v122:FindFirstChild("WorldSound");
                    if l_WorldSound_0 then
                        while true do
                            task.wait(math.random(5, 92));
                            l_WorldSound_0.SoundId = v18[math.random(1, #v18)];
                            l_WorldSound_0.PlaybackSpeed = math.random(80, 110) / 100;
                            l_WorldSound_0:Play();
                            l_WorldSound_0.Ended:Wait();
                        end;
                    end;
                end));
            end;
        end;
        return;
    end;
end;
local v125 = false;
local function v126(v127) --[[ Line: 471 ]] --[[ Name: toggleExclusiveItemPickup ]]
    -- upvalues: v125 (ref), l_RunService_0 (copy), v15 (copy), v17 (copy), l_ReplicatedStorage_0 (copy), v126 (copy)
    if v125 == v127 then
        return;
    else
        v125 = v127;
        if not v127 then
            l_RunService_0:UnbindFromRenderStep("ExclusiveItemPickup");
            return;
        else
            local l_Children_0 = workspace.Lobby.Interactable.ExclusiveItemStands:GetChildren();
            local v129 = 0;
            if #l_Children_0 == 0 then
                return;
            else
                for _, v131 in pairs(l_Children_0) do
                    local l_ItemPickup_0 = v131:FindFirstChild("ItemPickup");
                    local l_v131_Attribute_0 = v131:GetAttribute("Offer");
                    local v134 = v15.ExclusiveOffers[l_v131_Attribute_0];
                    local v135 = v134.Items[v131.Name];
                    local v136 = string.upper(v135.NiceName);
                    if not l_ItemPickup_0 then
                        local v137 = v17.Skins[v135.Variants[v134.Variants[1]].Skin];
                        local l_FirstChild_3 = l_ReplicatedStorage_0.Assets.SkinPreviewModels[v137.WeaponType == "Gun" and "Firearm" or "Melee"]:FindFirstChild(v137.OriginalTool);
                        if not l_FirstChild_3 then
                            error((("[%*]: Can't find skin model for exclusive item stand %*."):format(script, (v131:GetFullName()))));
                            return;
                        else
                            l_FirstChild_3 = l_FirstChild_3:Clone();
                            l_FirstChild_3.Name = "ItemPickup";
                            if v137.ApplyFunc then
                                v137.ApplyFunc(l_FirstChild_3, "MintCondition");
                            end;
                            l_FirstChild_3:PivotTo(CFrame.new(v131.Center.CFrame.Position));
                            local l_FragTrakr_0 = l_FirstChild_3:FindFirstChild("FragTrakr");
                            if l_FragTrakr_0 then
                                l_FragTrakr_0:Destroy();
                            end;
                            l_FirstChild_3.Parent = v131;
                            l_ItemPickup_0 = l_FirstChild_3;
                        end;
                    end;
                    if not l_ItemPickup_0:GetAttribute("original_cf") then
                        l_ItemPickup_0:SetAttribute("original_cf", (l_ItemPickup_0:GetPivot()));
                    end;
                    local l_Billboard_0 = v131.Center.Gui.Billboard;
                    l_Billboard_0.mName.Text = v136;
                    l_Billboard_0.mName.UIGradient.Color = v135.UIGradient;
                    l_Billboard_0.Price.Text = utf8.char(57346) .. tostring(v135.DisplayedPrice);
                    l_Billboard_0.Description.UIGradient.Color = v135.UIGradient;
                    v131.Center.PromptAttachment.ProximityPrompt.ObjectText = ("%* SKIN"):format(v136);
                end;
                l_RunService_0:BindToRenderStep("ExclusiveItemPickup", Enum.RenderPriority.Last.Value + 15, function(v141) --[[ Line: 548 ]]
                    -- upvalues: v129 (ref), l_Children_0 (copy), v15 (ref), v126 (ref)
                    v129 = v129 + v141;
                    local v142 = os.time();
                    local v143 = #l_Children_0;
                    for v144 = v143, 1, -1 do
                        local v145 = l_Children_0[v144];
                        if not v145.Parent then
                            table.remove(l_Children_0, v144);
                        end;
                        local l_ItemPickup_1 = v145.ItemPickup;
                        l_ItemPickup_1:PivotTo(l_ItemPickup_1:GetAttribute("original_cf") * CFrame.new(0, math.sin(v129 / 1) * 0.2, 0) * CFrame.Angles(0, v129 * 0.5, 0));
                        local l_TimeLeft_0 = v145.Center.Gui.Billboard.TimeLeft;
                        local v148 = v15.ExclusiveOffers[v145:GetAttribute("Offer")].SoldUntil - v142;
                        local v149 = math.floor(v148 / 86400);
                        if v148 > 0 and v149 < 2 then
                            local v150 = v148 % 60;
                            local v151 = math.floor(v148 / 60) % 60;
                            local v152 = math.floor(v148 / 3600) % 24;
                            if v149 == 0 then
                                l_TimeLeft_0.Text = string.format("%02i:%02i:%02i", v152, v151, v150);
                            else
                                l_TimeLeft_0.Text = string.format("%02i:%02i:%02i:%02i", v149, v152, v151, v150);
                            end;
                        elseif v148 > 0 then
                            l_TimeLeft_0.Text = ("%* DAYS LEFT"):format((tostring(v149)));
                        else
                            l_TimeLeft_0.Visible = false;
                        end;
                    end;
                    if v143 == 0 then
                        v126(false);
                    end;
                end);
                return;
            end;
        end;
    end;
end;
v0.OnLobbyEntered = function() --[[ Line: 593 ]] --[[ Name: OnLobbyEntered ]]
    -- upvalues: v0 (copy), l_LocalPlayer_0 (copy), v124 (copy), v126 (copy), v9 (copy), l_ClEditingMobileHUD_0 (copy), l_SvRegion_0 (copy)
    if v0.InLobby then
        return;
    else
        l_LocalPlayer_0.PlayerScripts.RbxCharacterSounds.ProximityChanged:Fire();
        v0.InLobby = true;
        v124();
        v126(true);
        v9:ClearAllMatchNotifs();
        v9.UpdateLogIcon:setEnabled(not l_ClEditingMobileHUD_0.Value);
        task.defer(function() --[[ Line: 607 ]]
            -- upvalues: v0 (ref), v9 (ref), l_SvRegion_0 (ref), l_LocalPlayer_0 (ref)
            while v0.InLobby do
                v9.LobbyUI.Location.Region.Text = l_SvRegion_0.Value;
                v9.LobbyUI.Location.Ping.Text = tostring((math.floor(l_LocalPlayer_0:GetNetworkPing() * 1000))) .. "ms";
                task.wait(1);
            end;
        end);
        return;
    end;
end;
v0.OnLobbyExited = function() --[[ Line: 615 ]] --[[ Name: OnLobbyExited ]]
    -- upvalues: v0 (copy), v126 (copy), v119 (copy), l_LocalPlayer_0 (copy), v9 (copy)
    if not v0.InLobby then
        return;
    else
        v0.InLobby = false;
        v126(false);
        v119:CleanUp();
        l_LocalPlayer_0.PlayerScripts.RbxCharacterSounds.ProximityChanged:Fire();
        v9.UpdateLogIcon:setEnabled(false);
        return;
    end;
end;
v0.Init = function() --[[ Line: 629 ]] --[[ Name: Init ]]
    -- upvalues: v68 (copy), v64 (copy), v118 (copy), v70 (copy), l_ReplicatedStorage_0 (copy), v13 (copy), l_RunService_0 (copy), l_LocalPlayer_0 (copy), v14 (copy), v9 (copy), v11 (copy), v0 (copy)
    local l_Interactable_0 = workspace:WaitForChild("Lobby"):WaitForChild("Interactable");
    v68();
    v64();
    v118();
    v70();
    if l_ReplicatedStorage_0:WaitForChild("Variables"):WaitForChild("SvExclusiveItemSold").Value then
        for _, v155 in l_Interactable_0.ExclusiveItemStands:GetChildren() do
            v155.Center.PromptAttachment.ProximityPrompt.Triggered:Connect(function() --[[ Line: 640 ]]
                -- upvalues: v13 (ref)
                v13:GoToExclusiveItem();
            end);
        end;
    end;
    task.defer(function() --[[ Line: 646 ]]
        -- upvalues: l_RunService_0 (ref), l_LocalPlayer_0 (ref), v14 (ref), v9 (ref), l_ReplicatedStorage_0 (ref), v11 (ref)
        repeat
            l_RunService_0.Heartbeat:Wait();
        until l_LocalPlayer_0:GetAttribute("ClientLoaded");
        if not l_RunService_0:IsStudio() then
            task.wait(3);
        end;
        if not v14.Data.LockedIn then
            v9:Modal("TUTORIAL", nil, function() --[[ Line: 654 ]]
                -- upvalues: l_ReplicatedStorage_0 (ref)
                l_ReplicatedStorage_0.Remotes.Other.LockIn:FireServer();
            end);
            repeat
                l_RunService_0.Heartbeat:Wait();
            until v9.ModalsOpenCnt == 0;
        end;
        v9:DisplayUpdateLog(true);
        repeat
            l_RunService_0.Heartbeat:Wait();
        until not v9.MenuUI.UpdateLog.Visible;
        v11:Check();
    end);
    v0.OnLobbyEntered();
end;
return v0;