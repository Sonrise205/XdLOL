local v0 = {
    BufferedCoreGuiEnabledStates = {}
};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_TweenService_0 = game:GetService("TweenService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_TextService_0 = game:GetService("TextService");
local l_SoundService_0 = game:GetService("SoundService");
local l_ProximityPromptService_0 = game:GetService("ProximityPromptService");
local l_GuiService_0 = game:GetService("GuiService");
local _ = require(l_ReplicatedStorage_0.Modules.Lib.Spring);
local l_EliminationRewards_0 = require(l_ReplicatedStorage_0.Modules.Shared:WaitForChild("EliminationRewards"));
local v14 = require(l_ReplicatedStorage_0.Modules.Shared.Buffer);
local v15 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v16 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.InputMap);
local v17 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v18 = require(l_ReplicatedStorage_0.Modules.Configs.MapConfig);
local v19 = require(l_ReplicatedStorage_0.Modules.Shared.NetworkShared);
local v20 = require(l_ReplicatedStorage_0.Modules.Lib.TopbarPlus);
local v21 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v22 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v24 = require(l_ReplicatedStorage_0.Modules.Misc.UIGradientTransparencyFade);
local v25 = require(l_ReplicatedStorage_0.Modules.Shared.LevelEvaluation);
local v26 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v27 = require(l_ReplicatedStorage_0.Modules.Shared.CaseRNG);
local v28 = require(l_ReplicatedStorage_0.Modules.Misc.CoreNotifWithCallback);
local v29 = require(l_ReplicatedStorage_0.Modules.Shared.Cache);
local v30 = require(l_ReplicatedStorage_0.Modules.Misc.ItemPagesLoader);
local v31 = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v32 = require(l_ReplicatedStorage_0.Modules.Misc.UpdateFragTrakrVisual);
local v33 = require(l_ReplicatedStorage_0.Modules.Misc.ApplyFestiveLightsToGun);
local v34 = require(l_ReplicatedStorage_0.Modules.Controllers.Effects.KillEffectsConfig);
local v35 = require(l_ReplicatedStorage_0.Modules.Controllers.Effects.UnusualTracersConfig);
local v36 = require(script.UpdateLogInterpreter);
local v37 = require(l_ReplicatedStorage_0.Modules.Misc.ConnectScrollingframeBottomReached);
local v38 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local v39 = require(l_ReplicatedStorage_0.Modules.Misc.DotLoading);
local l_Music_0 = l_SoundService_0:WaitForChild("Game"):WaitForChild("Local"):WaitForChild("Music");
local v41 = l_RunService_0:IsStudio();
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local l_UI_0 = l_SoundService_0.Game.Local.Menu.UI;
local l_ButtonClickIn_0 = l_UI_0.ButtonClickIn;
local l_ButtonClickOut_0 = l_UI_0.ButtonClickOut;
local l_ButtonHover_0 = l_UI_0.ButtonHover;
local l_IsFriendsWith_0 = l_LocalPlayer_0.IsFriendsWith;
pcall(function() --[[ Line: 70 ]]
    -- upvalues: l_IsFriendsWith_0 (ref), l_LocalPlayer_0 (copy)
    l_IsFriendsWith_0 = l_LocalPlayer_0.IsFriendsWithAsync or l_IsFriendsWith_0;
end);
local v49 = nil;
v49 = function(v50) --[[ Line: 257 ]]
    -- upvalues: v49 (ref)
    local v51 = {};
    for v52, v53 in pairs(v50) do
        if typeof(v53) == "table" then
            v51[v52] = v49(v53);
        else
            v51[v52] = v53;
        end;
    end;
    return v51;
end;
local function v56(v54, v55) --[[ Line: 273 ]] --[[ Name: mulUDim2 ]]
    if typeof(v55) == "number" then
        return UDim2.new(v54.X.Scale * v55, v54.X.Offset * v55, v54.Y.Scale * v55, v54.Y.Offset * v55);
    else
        return UDim2.new(v54.X.Scale * v55.X.Scale, v54.X.Offset * v55.X.Offset, v54.Y.Scale * v55.Y.Scale, v54.Y.Offset * v55.Y.Offset);
    end;
end;
local function v59(v57, v58) --[[ Line: 291 ]] --[[ Name: addUDim2Pixels ]]
    if typeof(v58) == "number" then
        return UDim2.new(v57.X.Scale, v57.X.Offset + v58, v57.Y.Scale, v57.Y.Offset + v58);
    else
        return UDim2.new(v57.X.Scale, v57.X.Offset + v58.X.Offset, v57.Y.Scale, v57.Y.Offset + v58.Y.Offset);
    end;
end;
local function v61(v60) --[[ Line: 309 ]] --[[ Name: UDim2OffsetToV2 ]]
    return Vector2.new(v60.X.Offset, v60.Y.Offset);
end;
local function v67(v62) --[[ Line: 314 ]] --[[ Name: comma_value ]]
    local v63 = tostring(v62);
    local _ = nil;
    repeat
        local v65, v66 = string.gsub(v63, "^(-?%d+)(%d%d%d)", "%1,%2");
        v63 = v65;
    until v66 == 0;
    return v63;
end;
local function _(v68, v69) --[[ Line: 326 ]] --[[ Name: weakTxtMatch ]]
    if string.sub(string.lower(v68), 1, #v69) == string.lower(v69) or string.match(string.lower(v68), string.lower(v69)) then
        return true;
    else
        return false;
    end;
end;
local v71 = {
    KillEffect = v34, 
    UnusualTracer = v35
};
local function v78(v72) --[[ Line: 335 ]] --[[ Name: getFXNameString ]]
    -- upvalues: v71 (copy)
    local v73 = {};
    for _, v75 in {
        "KillEffect", 
        "UnusualTracer"
    } do
        local v76 = v72[v75];
        if v76 ~= nil then
            local v77 = v71[v75][v76].NiceName or v76;
            table.insert(v73, string.upper(v77));
        end;
    end;
    return table.concat(v73, ", ");
end;
local l_ClEditingMobileHUD_0 = l_ReplicatedStorage_0.Variables.Client.ClEditingMobileHUD;
local v80 = nil;
local v81 = {
    ["Gun/Inspect"] = "Knife/Inspect", 
    ["Gun/Shoot"] = "Knife/Swing"
};
local function v92() --[[ Line: 361 ]] --[[ Name: exportMobileHUDLayout ]]
    -- upvalues: v0 (copy), v81 (copy)
    local v82 = {};
    for _, v84 in pairs(v0.MobileControls:GetChildren()) do
        for _, v86 in pairs(v84:GetChildren()) do
            local v87 = false;
            for _, v89 in pairs(v81) do
                if v89 == v84.Name .. "/" .. v86.Name then
                    v87 = true;
                    break;
                end;
            end;
            if not v87 then
                local v90 = nil;
                if v86.Size.X.Offset ~= 0 then
                    v90 = {
                        v86.Size.X.Offset, 
                        v86.Size.Y.Offset
                    };
                end;
                local v91 = nil;
                if v86.Position.X.Offset ~= 0 or v86.Position.Y.Offset ~= 0 then
                    v91 = {
                        v86.Position.X.Offset, 
                        v86.Position.Y.Offset
                    };
                end;
                if v90 or v91 then
                    v82[v84.Name .. "/" .. v86.Name] = {
                        s = v90, 
                        p = v91
                    };
                end;
            end;
        end;
    end;
    return v82;
end;
local function v108(v93) --[[ Line: 399 ]] --[[ Name: importMobileHUDLayout ]]
    -- upvalues: v0 (copy), v81 (copy)
    for _, v95 in pairs(v0.MobileControls:GetChildren()) do
        for _, v97 in pairs(v95:GetChildren()) do
            local v98 = v95.Name .. "/" .. v97.Name;
            local v99 = false;
            local v100 = v93[v98];
            for _, v102 in pairs(v81) do
                if v102 == v98 then
                    v99 = true;
                    break;
                end;
            end;
            if not v99 then
                local v103 = UDim2.fromScale(v97.Size.X.Scale, v97.Size.Y.Scale);
                local v104 = UDim2.fromScale(v97.Position.X.Scale, v97.Position.Y.Scale);
                local v105 = nil;
                local v106 = v81[v98];
                if v106 then
                    local v107 = string.split(v106, "/");
                    v105 = v0.MobileControls[v107[1]][v107[2]];
                end;
                if v100 then
                    if v100.s then
                        v103 = UDim2.new(v97.Size.X.Scale, v100.s[1], v97.Size.Y.Scale, v100.s[2]);
                    end;
                    if v100.p then
                        v104 = UDim2.new(v97.Position.X.Scale, v100.p[1], v97.Position.Y.Scale, v100.p[2]);
                    end;
                end;
                v97.Size = v103;
                v97.Position = v104;
                if v105 then
                    v105.Size = v103;
                    v105.Position = v104;
                end;
            end;
        end;
    end;
end;
v0.StartEditingMobileHUD = function(v109) --[[ Line: 444 ]] --[[ Name: StartEditingMobileHUD ]]
    -- upvalues: l_ClEditingMobileHUD_0 (copy), v80 (ref), v15 (copy), v20 (copy), v21 (copy), v92 (copy), v108 (copy), v0 (copy), v81 (copy), l_GuiService_0 (copy), l_UserInputService_0 (copy)
    if l_ClEditingMobileHUD_0.Value then
        return;
    else
        l_ClEditingMobileHUD_0.Value = true;
        v80 = v15.new();
        v109:RemoveMobileFeatures();
        v109.SettingsIcon:setEnabled(false);
        v109.UpdateLogIcon:setEnabled(false);
        local v110 = v20.new():setLabel("X"):setCaption("Save & Quit"):setOrder(1):oneClick(true);
        local v111 = v20.new():setImage(91278153804510):setCaption("Reset Layout"):setOrder(2):oneClick(true);
        local v112 = {};
        local v113 = v21.Data.SelectedMobileHUDLayout or 1;
        local v114 = true;
        local function v117(v115) --[[ Line: 462 ]] --[[ Name: switchToLayout ]]
            -- upvalues: v21 (ref), v114 (ref), v113 (ref), v92 (ref), v108 (ref), v112 (copy)
            if not v21.Data.MobileHUDLayouts then
                v21.Data.MobileHUDLayouts = {};
            end;
            if not v114 then
                v21.Data.MobileHUDLayouts[v113] = v92();
            end;
            if not v21.Data.MobileHUDLayouts[v115] then
                v114 = true;
                v108({});
            else
                v114 = false;
                v108(v21.Data.MobileHUDLayouts[v115]);
            end;
            v113 = v115;
            v21.Data.SelectedMobileHUDLayout = v113;
            for v116 = 1, 3 do
                v112[v116]:setTextColor(v113 == v116 and Color3.fromRGB(100, 255, 110) or Color3.fromRGB(255, 255, 255));
            end;
        end;
        for v118 = 1, 3 do
            local v119 = v20.new():setLabel((tostring(v118))):setCaption((("Layout %*"):format(v118))):setOrder(2 + v118):oneClick(true);
            v80:GiveTask(v119.toggled:Connect(function(v120, v121) --[[ Line: 490 ]]
                -- upvalues: v117 (copy), v118 (copy)
                if not v120 or v121 ~= "User" then
                    return;
                else
                    v117(v118);
                    return;
                end;
            end));
            v112[v118] = v119;
        end;
        v117(v113);
        local _ = v20.new():setFixedMenu({
            v110, 
            v111, 
            table.unpack(v112)
        });
        v80:GiveTask(v111.toggled:Connect(function(_, v124) --[[ Line: 509 ]]
            -- upvalues: v114 (ref), v108 (ref)
            if v124 ~= "User" then
                return;
            elseif v114 then
                return;
            else
                v108({});
                return;
            end;
        end));
        v80:GiveTask(v110.toggled:Connect(function() --[[ Line: 519 ]]
            -- upvalues: v0 (ref)
            v0:QuitEditingMobileHUD();
        end));
        local function v134(v125, v126) --[[ Line: 523 ]] --[[ Name: iterateThroughMobileButtons ]]
            -- upvalues: v109 (copy), v81 (ref)
            for _, v128 in pairs(v109.MobileControls:GetChildren()) do
                for _, v130 in pairs(v128:GetChildren()) do
                    local v131 = false;
                    for _, v133 in pairs(v81) do
                        if v133 == v128.Name .. "/" .. v130.Name then
                            v131 = true;
                            break;
                        end;
                    end;
                    if not v131 then
                        v125(v128, v130);
                    end;
                end;
                if v126 then
                    v126(v128);
                end;
            end;
        end;
        local v135 = nil;
        local v136 = false;
        local v137 = v15.new();
        v80:GiveTask(v137);
        v134(function(v138, v139) --[[ Line: 554 ]]
            -- upvalues: v81 (ref), v109 (copy), v137 (copy), v136 (ref), v135 (ref), v80 (ref), l_GuiService_0 (ref), v114 (ref), l_UserInputService_0 (ref)
            local v140 = nil;
            local v141 = v81[v138.Name .. "/" .. v139.Name];
            if v141 then
                local v142 = string.split(v141, "/");
                v140 = v109.MobileControls[v142[1]][v142[2]];
            end;
            v141 = function() --[[ Line: 564 ]] --[[ Name: stopEditing ]]
                -- upvalues: v137 (ref), v136 (ref), v135 (ref)
                v137:CleanUp();
                v136 = false;
                v135 = nil;
            end;
            v80:GiveTask(v139.MouseButton1Up:Connect(v141));
            v80:GiveTask(v139.Resize.MouseButton1Up:Connect(v141));
            v80:GiveTask(l_GuiService_0.MenuOpened:Connect(v141));
            v80:GiveTask(v139.MouseButton1Down:Connect(function() --[[ Line: 574 ]]
                -- upvalues: v136 (ref), v137 (ref), v135 (ref), v139 (copy), v114 (ref), l_UserInputService_0 (ref), v140 (ref)
                if v136 then
                    v137:CleanUp();
                    v136 = false;
                    v135 = nil;
                    return;
                else
                    v135 = v139;
                    v136 = true;
                    v114 = false;
                    local v143 = nil;
                    local l_Scale_0 = v139.Position.X.Scale;
                    local l_Scale_1 = v139.Position.Y.Scale;
                    local l_Offset_0 = v139.Position.X.Offset;
                    local l_Offset_1 = v139.Position.Y.Offset;
                    local v148 = nil;
                    v148 = l_UserInputService_0.InputChanged:Connect(function(v149) --[[ Line: 589 ]]
                        -- upvalues: v135 (ref), v139 (ref), v148 (ref), v143 (ref), l_UserInputService_0 (ref), l_Scale_0 (copy), l_Offset_0 (copy), l_Scale_1 (copy), l_Offset_1 (copy), v140 (ref)
                        if v149.UserInputType == Enum.UserInputType.Touch then
                            if v135 ~= v139 then
                                v148:Disconnect();
                                return;
                            else
                                if not v143 then
                                    v143 = l_UserInputService_0:GetMouseLocation();
                                end;
                                local v150 = l_UserInputService_0:GetMouseLocation() - v143;
                                local v151 = UDim2.new(l_Scale_0, l_Offset_0 + v150.X, l_Scale_1, l_Offset_1 + v150.Y);
                                v139.Position = v151;
                                if v140 then
                                    v140.Position = v151;
                                end;
                            end;
                        end;
                    end);
                    v137:GiveTask(v148);
                    return;
                end;
            end));
            v80:GiveTask(v139.Resize.MouseButton1Down:Connect(function() --[[ Line: 613 ]]
                -- upvalues: v136 (ref), v137 (ref), v135 (ref), v139 (copy), v114 (ref), l_UserInputService_0 (ref), v140 (ref)
                if v136 then
                    v137:CleanUp();
                    v136 = false;
                    v135 = nil;
                    return;
                else
                    v135 = v139;
                    v136 = true;
                    v114 = false;
                    local l_Offset_2 = v139.Size.X.Offset;
                    local v153 = nil;
                    local l_Scale_2 = v139.Size.X.Scale;
                    local l_Scale_3 = v139.Size.Y.Scale;
                    local v156 = nil;
                    v156 = l_UserInputService_0.InputChanged:Connect(function(v157) --[[ Line: 628 ]]
                        -- upvalues: v135 (ref), v139 (ref), v156 (ref), v153 (ref), l_UserInputService_0 (ref), l_Offset_2 (copy), l_Scale_2 (copy), l_Scale_3 (copy), v140 (ref)
                        if v157.UserInputType == Enum.UserInputType.Touch then
                            if v135 ~= v139 then
                                v156:Disconnect();
                                return;
                            else
                                if not v153 then
                                    v153 = l_UserInputService_0:GetMouseLocation();
                                end;
                                local v158 = l_UserInputService_0:GetMouseLocation() - v153;
                                local v159 = math.max(math.floor(l_Offset_2 - (v158.X + v158.Y)), 0);
                                local v160 = UDim2.new(l_Scale_2, v159, l_Scale_3, v159);
                                v139.Size = v160;
                                if v140 then
                                    v140.Size = v160;
                                end;
                            end;
                        end;
                    end);
                    v137:GiveTask(v156);
                    return;
                end;
            end));
            v139.Resize.Visible = true;
        end, function(v161) --[[ Line: 654 ]]
            v161.Visible = v161.Name ~= "Knife";
        end);
        v80:GiveTask(function() --[[ Line: 656 ]]
            -- upvalues: v114 (ref), v21 (ref), v113 (ref), v92 (ref), v134 (copy), v110 (copy), v111 (copy), v112 (copy)
            if not v114 then
                v21.Data.MobileHUDLayouts[v113] = v92();
            end;
            v134(function(_, v163) --[[ Line: 661 ]]
                v163.Resize.Visible = false;
            end);
            v110:destroy();
            v111:destroy();
            for _, v165 in pairs(v112) do
                v165:destroy();
            end;
        end);
        v109.MobileControls.EditingBG.Visible = true;
        v109.MobileControls.Enabled = true;
        return;
    end;
end;
v0.QuitEditingMobileHUD = function(v166) --[[ Line: 674 ]] --[[ Name: QuitEditingMobileHUD ]]
    -- upvalues: v80 (ref), l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy), v21 (copy), l_ClEditingMobileHUD_0 (copy)
    if v80 then
        v80:CleanUp();
        v80 = nil;
    end;
    v166.MobileControls.EditingBG.Visible = false;
    local l_Character_0 = l_LocalPlayer_0.Character;
    if l_Character_0 then
        local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
        local l_Tool_0 = l_Character_0:FindFirstChildOfClass("Tool");
        if l_Humanoid_0 and l_Humanoid_0.Health > 0 and l_Tool_0 then
            v166.MobileControls.Gun.Visible = l_Tool_0:HasTag("Gun");
            v166.MobileControls.Knife.Visible = l_Tool_0:HasTag("Melee");
        else
            v166.MobileControls.Gun.Visible = false;
            v166.MobileControls.Knife.Visible = false;
        end;
    else
        v166.MobileControls.Gun.Visible = false;
        v166.MobileControls.Knife.Visible = false;
    end;
    v166.MobileControls.Ingame.Visible = v166.CanShowMatchLeaderboard;
    l_ReplicatedStorage_0.Remotes.PlayerData.Settings.UpdateMobileHUDCustomizationSettings:FireServer(v21.Data.SelectedMobileHUDLayout, v21.Data.MobileHUDLayouts);
    l_ClEditingMobileHUD_0.Value = false;
    v166:ImplementMobileFeatures();
    v166:CheckMobileControlsShouldBeVisible();
end;
v0.ImplementMobileFeatures = function(v170) --[[ Line: 716 ]] --[[ Name: ImplementMobileFeatures ]]
    -- upvalues: v20 (copy), v21 (copy)
    if v170.MobileFeaturesEnabled then
        return;
    else
        v170.MobileFeaturesEnabled = true;
        if v170.MobileHudLayoutIcon then
            v170.MobileHudLayoutIcon:destroy();
        end;
        v170.MobileHudLayoutIcon = v20.new():setImage(90581066894519);
        v170.MobileHudLayoutIcon.toggled:Connect(function() --[[ Line: 728 ]]
            -- upvalues: v170 (copy)
            v170:StartEditingMobileHUD();
        end);
        if v170.WrapperSettingsIcon then
            v170.WrapperSettingsIcon:destroy();
        end;
        v170.WrapperSettingsIcon = v20.new():setImage(106823121610458);
        v170.WrapperSettingsIcon:setMenu({
            v170.SettingsIcon, 
            v170.UpdateLogIcon, 
            v170.MobileHudLayoutIcon
        });
        v170.SettingsIcon:setEnabled(true);
        v170.UpdateLogIcon:setEnabled(not v21.Cache.InMatch and not v170.MapVoting);
        return;
    end;
end;
v0.RemoveMobileFeatures = function(v171) --[[ Line: 743 ]] --[[ Name: RemoveMobileFeatures ]]
    if not v171.MobileFeaturesEnabled then
        return;
    else
        v171.MobileFeaturesEnabled = false;
        v171.SettingsIcon:leave();
        v171.UpdateLogIcon:leave();
        if v171.MobileHudLayoutIcon then
            v171.MobileHudLayoutIcon:destroy();
            v171.MobileHudLayoutIcon = nil;
        end;
        if v171.WrapperSettingsIcon then
            v171.WrapperSettingsIcon:destroy();
            v171.WrapperSettingsIcon = nil;
        end;
        return;
    end;
end;
v0.CheckMobileControlsShouldBeVisible = function(_) --[[ Line: 763 ]] --[[ Name: CheckMobileControlsShouldBeVisible ]]
    -- upvalues: l_ClEditingMobileHUD_0 (copy), v0 (copy), v21 (copy), l_UserInputService_0 (copy), l_GuiService_0 (copy)
    if l_ClEditingMobileHUD_0.Value then
        v0.MobileControls.Enabled = true;
        return;
    else
        local l_Cache_0 = v21.Cache;
        v0.MobileControls.Enabled = not l_UserInputService_0.KeyboardEnabled and not l_UserInputService_0.MouseEnabled and not l_UserInputService_0.GamepadEnabled and not v0.MenuTabOpen and v0.ModalsOpenCnt == 0 and not v0.MapVoting and not v0.Spectating and l_GuiService_0.TouchControlsEnabled and not l_Cache_0.InMatchEndScreen;
        return;
    end;
end;
v0.CheckMouseModal = function(_) --[[ Line: 783 ]] --[[ Name: CheckMouseModal ]]
    -- upvalues: l_UserInputService_0 (copy), v0 (copy), l_LocalPlayer_0 (copy)
    l_UserInputService_0.MouseIconEnabled = v0.MenuTabOpen or v0.MenuUI.IngameLeaderboard.Visible or l_LocalPlayer_0.CameraMode ~= Enum.CameraMode.LockFirstPerson or v0.ModalsOpenCnt > 0;
end;
v0.MatchNotifications = {};
v0.TabIconRelations = {};
v0.ScopedIn = false;
v0.TabConnections_Closed = {};
v0.TabConnections_Opened = {};
v0.HoversAllowed = true;
v0.ItemSorterOptions = {
    "HIGH RARITY", 
    "LOW RARITY", 
    "MOST RECENT", 
    "A-Z"
};
v0.ItemVariables = {
    ItemFilter = nil, 
    ItemSorting = 1, 
    ItemSearchQuery = ""
};
v0.MatchNotifsHidden = false;
v0.ItemVariableCallbacks = {};
v0.NewItemUIDS = {};
v0.CanInspect = true;
v0.SkinInspecting = false;
local v175 = TweenInfo.new(0.065, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
local v176 = nil;
local v177 = nil;
local v178 = nil;
local v181 = {
    ViewStats = function(v179) --[[ Line: 813 ]]
        -- upvalues: l_Players_0 (copy), v0 (copy)
        local l_l_Players_0_PlayerFromCharacter_0 = l_Players_0:GetPlayerFromCharacter(v179.Parent.Parent);
        if l_l_Players_0_PlayerFromCharacter_0 then
            v0:ShowPlayerStats(l_l_Players_0_PlayerFromCharacter_0);
        end;
    end
};
local v182 = {
    [0] = {
        icon = "rbxassetid://94361766837477", 
        col = Color3.fromRGB(6, 234, 2)
    }, 
    [85] = {
        icon = "rbxassetid://113884713443265", 
        col = Color3.fromRGB(234, 172, 27)
    }, 
    [135] = {
        icon = "rbxassetid://98784536953341", 
        col = Color3.fromRGB(234, 35, 35)
    }
};
local v189 = {
    ViewStats = function(v183, v184) --[[ Line: 836 ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_RunService_0 (copy), l_TweenService_0 (copy)
        if not v183 or not v183.Parent or not v183.Parent.Parent then
            return;
        else
            local l_Parent_0 = v183.Parent.Parent;
            if l_Parent_0 == l_LocalPlayer_0.Character then
                v183.Enabled = false;
                return;
            else
                for _, v187 in pairs(l_Parent_0:GetChildren()) do
                    if v187.Name == "PromptHL" and not v187:GetAttribute("Destroying") then
                        task.spawn(function() --[[ Line: 850 ]]
                            -- upvalues: l_RunService_0 (ref), v187 (copy), l_TweenService_0 (ref)
                            repeat
                                l_RunService_0.Heartbeat:Wait();
                            until not v187:GetAttribute("In");
                            l_TweenService_0:Create(v187, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                OutlineTransparency = 1
                            }):Play();
                            task.wait(0.2);
                            if v187 and v187.Parent then
                                v187:Destroy();
                            end;
                        end);
                    end;
                end;
                if not v184 then
                    return;
                else
                    local l_Highlight_0 = Instance.new("Highlight");
                    l_Highlight_0.Name = "PromptHL";
                    l_Highlight_0.FillTransparency = 1;
                    l_Highlight_0.OutlineColor = Color3.fromRGB(255, 255, 255);
                    l_Highlight_0.OutlineTransparency = 1;
                    l_Highlight_0.Adornee = l_Parent_0;
                    l_Highlight_0.Parent = l_Parent_0;
                    l_TweenService_0:Create(l_Highlight_0, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        OutlineTransparency = 0
                    }):Play();
                    task.delay(0.2, function() --[[ Line: 878 ]]
                        -- upvalues: l_Highlight_0 (copy)
                        l_Highlight_0:SetAttribute("In", false);
                    end);
                    return;
                end;
            end;
        end;
    end
};
v189.StatsGuyPrompt = v189.ViewStats;
local v190 = nil;
local v191 = v29.new(180, false);
local v192 = {};
local v193 = -1;
local function _(v194) --[[ Line: 890 ]] --[[ Name: createBtnForInputSelection ]]
    -- upvalues: v0 (copy), v192 (copy), v38 (copy), v193 (ref)
    local v195 = nil;
    v195 = v0:CreateUIItemButton(v194.CATEGORY, v194, false, function() --[[ Line: 892 ]]
        -- upvalues: v192 (ref), v194 (copy), v195 (ref), v38 (ref), v0 (ref), v193 (ref)
        local v196 = table.find(v192, v194.UID);
        if v196 then
            table.remove(v192, v196);
            v195.SelectedForTrade.Visible = false;
            v38(v0.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (%*/%*)"):format(tostring(#v192), (tostring(v193)))));
            return;
        elseif #v192 >= v193 then
            return;
        else
            table.insert(v192, v194.UID);
            v195.SelectedForTrade.Visible = true;
            v38(v0.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (%*/%*)"):format(tostring(#v192), (tostring(v193)))));
            return;
        end;
    end);
    if table.find(v192, v194.UID) then
        v195.SelectedForTrade.Visible = true;
    end;
    return v195;
end;
local v198 = {};
local function v210() --[[ Line: 924 ]] --[[ Name: filterAndSortUpdItemInput ]]
    -- upvalues: v0 (copy), v198 (ref), v192 (copy), v38 (copy), v193 (ref)
    local l_Contents_0 = v0.MenuUI.ItemInputSelection.Bottom.Items.Contents;
    v0.TradingInventoryPages:Reset();
    local l_CurrentPage_0 = v0.TradingInventoryPages:GetCurrentPage(v0.ItemSorterOptions[v0.ItemVariables.ItemSorting], v0.ItemVariables.ItemFilter, v0.ItemVariables.ItemSearchQuery);
    local v201 = {};
    for v202, v203 in pairs(l_CurrentPage_0) do
        if not table.find(v198, v203.UID) and not v203.Untradable then
            local l_l_Contents_0_FirstChild_0 = l_Contents_0:FindFirstChild(v203.UID);
            if not l_l_Contents_0_FirstChild_0 then
                local v205 = nil;
                do
                    local l_v205_0 = v205;
                    l_v205_0 = v0:CreateUIItemButton(v203.CATEGORY, v203, false, function() --[[ Line: 892 ]]
                        -- upvalues: v192 (ref), v203 (copy), l_v205_0 (ref), v38 (ref), v0 (ref), v193 (ref)
                        local v207 = table.find(v192, v203.UID);
                        if v207 then
                            table.remove(v192, v207);
                            l_v205_0.SelectedForTrade.Visible = false;
                            v38(v0.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (%*/%*)"):format(tostring(#v192), (tostring(v193)))));
                            return;
                        elseif #v192 >= v193 then
                            return;
                        else
                            table.insert(v192, v203.UID);
                            l_v205_0.SelectedForTrade.Visible = true;
                            v38(v0.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (%*/%*)"):format(tostring(#v192), (tostring(v193)))));
                            return;
                        end;
                    end);
                    if table.find(v192, v203.UID) then
                        l_v205_0.SelectedForTrade.Visible = true;
                    end;
                    l_l_Contents_0_FirstChild_0 = l_v205_0;
                end;
                l_l_Contents_0_FirstChild_0.Parent = l_Contents_0;
            end;
            table.insert(v201, l_l_Contents_0_FirstChild_0);
            l_l_Contents_0_FirstChild_0.LayoutOrder = v202;
        end;
    end;
    for _, v209 in pairs(l_Contents_0:GetChildren()) do
        if v209:IsA("GuiButton") and not table.find(v201, v209) then
            v209:Destroy();
        end;
    end;
end;
local v211 = false;
local v212 = 0;
local v213 = false;
local function v218() --[[ Line: 965 ]] --[[ Name: updLogNextPage ]]
    -- upvalues: v211 (ref), v213 (ref), v0 (copy), l_RunService_0 (copy), l_ReplicatedStorage_0 (copy), v212 (ref), v36 (copy)
    if v211 or v213 then
        return;
    else
        v213 = true;
        local l_UpdateLog_0 = v0.MenuUI.UpdateLog;
        l_UpdateLog_0.Holder.LoadingSpinner.Visible = true;
        task.spawn(function() --[[ Line: 975 ]]
            -- upvalues: v213 (ref), l_UpdateLog_0 (copy), l_RunService_0 (ref)
            while v213 do
                l_UpdateLog_0.Holder.LoadingSpinner.Rotation = l_UpdateLog_0.Holder.LoadingSpinner.Rotation + 180 * l_RunService_0.RenderStepped:Wait();
            end;
        end);
        local v215 = l_ReplicatedStorage_0.Remotes.Other.GetUpdateLogPage:InvokeServer(v212);
        if v215 then
            if #v215 == 0 then
                v211 = true;
            else
                v212 = v212 + 1;
                for _, v217 in v215 do
                    v36.CreateUpdateLogFrame(v217).Parent = l_UpdateLog_0.Holder.ScrollingFrame;
                end;
                if #v215 < 5 then
                    v211 = true;
                end;
            end;
        end;
        v213 = false;
        l_UpdateLog_0.Holder.LoadingSpinner.Visible = false;
        return;
    end;
end;
v0.Init = function(_) --[[ Line: 1003 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy), l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy), v21 (copy), v108 (copy), v38 (copy), l_StarterGui_0 (copy), v176 (ref), v177 (ref), l_SoundService_0 (copy), v178 (ref), v190 (ref), v20 (copy), v210 (copy), l_UserInputService_0 (copy), l_ClEditingMobileHUD_0 (copy), v25 (copy), l_TweenService_0 (copy), l_ProximityPromptService_0 (copy), v181 (copy), v189 (copy), l_RunService_0 (copy), v37 (copy), v218 (copy), v67 (copy), l_ContextActionService_0 (copy), v16 (copy)
    local l_v0_0 = v0;
    l_v0_0.MainUI = l_ReplicatedStorage_0.Assets.UI.MainUI:Clone();
    l_v0_0.MainUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.MenuUI = l_ReplicatedStorage_0.Assets.UI.Menu:Clone();
    l_v0_0.MenuUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.MiscUI = l_ReplicatedStorage_0.Assets.UI.Misc_NoScale:Clone();
    l_v0_0.MiscUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.LoadingUI = l_ReplicatedStorage_0.Assets.UI.LoadingUI:Clone();
    l_v0_0.LoadingUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.MobileControls = l_ReplicatedStorage_0.Assets.UI.MobileControls:Clone();
    l_v0_0.MobileControls.Parent = l_LocalPlayer_0.PlayerGui;
    if v21.Data.MobileHUDLayouts then
        local v221 = v21.Data.MobileHUDLayouts[v21.Data.SelectedMobileHUDLayout or 1];
        if v221 then
            v108(v221);
        end;
    end;
    l_v0_0.UniversalFadeTransition = l_ReplicatedStorage_0.Assets.UI.UniversalFadeTransition:Clone();
    l_v0_0.UniversalFadeTransition.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.InGameUI = l_ReplicatedStorage_0.Assets.UI.InGameUI:Clone();
    v38(l_v0_0.InGameUI.Bottom.Username.mText, table.concat(string.split(string.upper(l_LocalPlayer_0.Name), ""), " "));
    l_v0_0.InGameUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.LobbyUI = l_ReplicatedStorage_0.Assets.UI.Lobby:Clone();
    l_v0_0.LobbyUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.MapVoteUI = l_ReplicatedStorage_0.Assets.UI.MapVoteUI:Clone();
    for v222 = 1, 3 do
        l_v0_0.MapVoteUI.MapVote.VoteHolder.Container["Map" .. tostring(v222)].MouseButton1Click:Connect(function() --[[ Line: 1040 ]]
            -- upvalues: l_v0_0 (copy), v222 (copy)
            l_v0_0:VoteMap(v222);
        end);
    end;
    l_v0_0.MapVoteUI.Parent = l_LocalPlayer_0.PlayerGui;
    l_v0_0.CanChangeTabs = true;
    l_v0_0.MenuTabOpen = false;
    l_v0_0.ModalsOpenCnt = 0;
    l_v0_0.NewItemsUncheckedCount = 0;
    local l_SvStatsSavingDisabled_0 = l_ReplicatedStorage_0.Variables.SvStatsSavingDisabled;
    if l_SvStatsSavingDisabled_0.Value then
        l_v0_0.LobbyUI.LeftSideInfo.Challenges.Visible = false;
        l_v0_0.LobbyUI.LeftSideInfo.HideChallenges.Visible = false;
    end;
    l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Health, false);
    task.defer(function() --[[ Line: 1058 ]]
        -- upvalues: l_v0_0 (copy), l_ReplicatedStorage_0 (ref), l_StarterGui_0 (ref)
        l_v0_0.ResetButtonCallbackBindable = Instance.new("BindableEvent");
        l_v0_0.ResetButtonCallbackBindable.Event:Connect(function() --[[ Line: 1062 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref)
            l_ReplicatedStorage_0.Remotes.Character.Reset:FireServer();
        end);
        local v224 = 0;
        while v224 < 30 do
            local l_status_0, _ = pcall(function() --[[ Line: 1068 ]]
                -- upvalues: l_StarterGui_0 (ref), l_v0_0 (ref)
                l_StarterGui_0:SetCore("ResetButtonCallback", l_v0_0.ResetButtonCallbackBindable);
            end);
            if not l_status_0 then
                v224 = v224 + 1;
                task.wait(0.1);
            else
                break;
            end;
        end;
    end);
    l_v0_0:UpdateResolution();
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() --[[ Line: 1082 ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0:UpdateResolution();
    end);
    script.UpdateScaling.Event:Connect(function() --[[ Line: 1085 ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0:UpdateResolution();
    end);
    script.Modal.OnInvoke = function(v227, v228) --[[ Line: 1088 ]]
        -- upvalues: l_v0_0 (copy)
        local l_BindableEvent_0 = Instance.new("BindableEvent");
        l_v0_0:Modal(v227, v228, function(v230) --[[ Line: 1090 ]]
            -- upvalues: l_BindableEvent_0 (copy)
            l_BindableEvent_0:Fire(v230);
            task.delay(1, function() --[[ Line: 1092 ]]
                -- upvalues: l_BindableEvent_0 (ref)
                l_BindableEvent_0:Destroy();
            end);
        end);
        return l_BindableEvent_0;
    end;
    v176 = {
        Settings = l_v0_0.MenuUI.Settings, 
        Inventory = l_v0_0.MenuUI.Inventory, 
        Store = l_v0_0.MenuUI.Store, 
        Stats = l_v0_0.MenuUI.YourStats, 
        Gamemodes = l_v0_0.MenuUI.GamemodeSelector
    };
    v177 = {
        Store = l_SoundService_0.Game.Local.Menu.UI.StoreOpen, 
        Inventory = l_SoundService_0.Game.Local.Menu.UI.InventoryOpen, 
        Settings = l_SoundService_0.Game.Local.Menu.UI.SettingsOpen, 
        Stats = l_SoundService_0.Game.Local.Menu.UI.StatsOpen
    };
    v178 = {
        Stats = function(v231) --[[ Line: 1114 ]]
            -- upvalues: l_v0_0 (copy), l_LocalPlayer_0 (ref)
            if not v231 then
                return;
            else
                l_v0_0:ShowPlayerStats(l_LocalPlayer_0);
                return;
            end;
        end
    };
    local function v234(v232, v233) --[[ Line: 1124 ]] --[[ Name: bindStatsItemHover ]]
        -- upvalues: l_v0_0 (copy), v190 (ref)
        v232.MouseEnter:Connect(function() --[[ Line: 1125 ]]
            -- upvalues: l_v0_0 (ref), v190 (ref), v233 (copy), v232 (copy)
            l_v0_0:KillCurrentHover();
            if not l_v0_0.HoversAllowed then
                return;
            elseif not v190 or not v190[v233] then
                return;
            else
                l_v0_0.CurrentBtnHovering = v232;
                l_v0_0:Hover(v190[v233]);
                return;
            end;
        end);
        v232.MouseLeave:Connect(function() --[[ Line: 1138 ]]
            -- upvalues: l_v0_0 (ref), v232 (copy)
            if l_v0_0.CurrentBtnHovering == v232 then
                l_v0_0:KillCurrentHover();
            end;
        end);
    end;
    v234(l_v0_0.MenuUI.YourStats.Holder.TheirItems.EquippedKnife, "equipped_knife_skin");
    v234(l_v0_0.MenuUI.TheirStats.Holder.TheirItems.EquippedKnife, "equipped_knife_skin");
    v234(l_v0_0.MenuUI.YourStats.Holder.TheirItems.EquippedSniper, "equipped_gun_skin");
    v234(l_v0_0.MenuUI.TheirStats.Holder.TheirItems.EquippedSniper, "equipped_gun_skin");
    v20.setDisplayOrder(15);
    l_v0_0.SettingsIcon = v20.new():setImage(106823121610458);
    l_v0_0.SettingsIcon.toggled:Connect(function(_, v236) --[[ Line: 1154 ]]
        -- upvalues: l_v0_0 (copy)
        if not v236 then
            return;
        else
            l_v0_0:ChangeTab("Settings");
            return;
        end;
    end);
    l_v0_0.UpdateLogIcon = v20.new():setImage(118238141314614);
    l_v0_0.UpdateLogIcon.toggled:Connect(function(_, v238) --[[ Line: 1161 ]]
        -- upvalues: l_v0_0 (copy)
        if not v238 then
            return;
        elseif l_v0_0.MenuUI.UpdateLog.Visible then
            l_v0_0:CloseUpdateLog();
            return;
        else
            l_v0_0:DisplayUpdateLog();
            return;
        end;
    end);
    l_v0_0.TabIconRelations.Settings = l_v0_0.SettingsIcon;
    local l_Buttons_0 = l_v0_0.LobbyUI.Bottom.Buttons;
    for _, v241 in pairs(l_Buttons_0:GetChildren()) do
        if v241:IsA("GuiButton") then
            l_v0_0:InitializeButton(v241, function() --[[ Line: 1179 ]]
                -- upvalues: l_v0_0 (copy), v241 (copy)
                local v242 = l_v0_0:ChangeTab(v241.Name);
                if l_v0_0.TabIconRelations.Settings[v241.Name] then
                    if v242 then
                        l_v0_0.TabIconRelations.Settings[v241.Name]:select();
                        return;
                    else
                        l_v0_0.TabIconRelations.Settings[v241.Name]:deselect();
                    end;
                end;
            end, true, 1.08, v241.BackgroundColor3:Lerp(Color3.new(), 0.08));
        end;
    end;
    for v243, v244 in pairs(v176) do
        local l_v244_FirstChild_0 = v244:FindFirstChild("_CLOSE_BTN", true);
        if not l_v244_FirstChild_0 then
            warn((("Could not find a exit button for tab %*"):format(v243)));
        else
            l_v0_0:InitializeButton(l_v244_FirstChild_0, function() --[[ Line: 1201 ]]
                -- upvalues: v244 (copy), l_v0_0 (copy), v243 (copy)
                v244.Visible = false;
                l_v0_0.MenuTabOpen = false;
                l_v0_0.CurrentTab = nil;
                l_v0_0:CheckMobileControlsShouldBeVisible();
                l_v0_0:CheckMouseModal();
                if l_v0_0.TabIconRelations[v243] then
                    l_v0_0.TabIconRelations[v243]:deselect();
                end;
                if l_v0_0.TabConnections_Closed[v243] and #l_v0_0.TabConnections_Closed[v243] ~= 0 then
                    for _, v247 in pairs(l_v0_0.TabConnections_Closed[v243]) do
                        task.defer(v247);
                    end;
                end;
            end, false, 5);
        end;
    end;
    l_v0_0:InitializeButton(l_v0_0.MenuUI.TheirStats.Holder._CLOSE_BTN, function() --[[ Line: 1222 ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0:ShowPlayerStats();
    end, false);
    local l_Items_0 = l_v0_0.MenuUI.Inventory.Bottom.Items;
    local l_Items_1 = l_v0_0.MenuUI.ItemInputSelection.Bottom.Items;
    local l_Items_2 = l_v0_0.MenuUI.OtherPlayerInventory.Bottom.Items;
    local v251 = {};
    for _, v253 in pairs(l_Items_0.Categories:GetChildren()) do
        if v253:IsA("TextButton") then
            table.insert(v251, v253);
        end;
    end;
    for _, v255 in pairs(l_Items_2.Categories:GetChildren()) do
        if v255:IsA("TextButton") then
            table.insert(v251, v255);
        end;
    end;
    for _, v257 in pairs(l_Items_1.Categories:GetChildren()) do
        if v257:IsA("TextButton") then
            table.insert(v251, v257);
        end;
    end;
    for _, v259 in pairs(v251) do
        local l_Name_0 = v259.Name;
        v0:InitializeButton(v259, function() --[[ Line: 1251 ]]
            -- upvalues: l_v0_0 (copy), l_Name_0 (copy)
            if l_v0_0.ItemVariables.ItemFilter == l_Name_0 then
                l_v0_0:ChangeItemVariable("ItemFilter", nil);
                return;
            else
                l_v0_0:ChangeItemVariable("ItemFilter", l_Name_0);
                return;
            end;
        end, false, 2);
    end;
    local function _() --[[ Line: 1262 ]] --[[ Name: itemsForInputCheckAndFilterAndSortUpd ]]
        -- upvalues: l_v0_0 (copy), v210 (ref)
        if l_v0_0.MenuUI.ItemInputSelection.Visible and l_v0_0.TradingInventoryPages then
            v210();
        end;
    end;
    l_v0_0:OnItemVariableChanged("ItemFilter", function(v262) --[[ Line: 1268 ]]
        -- upvalues: l_v0_0 (copy), v210 (ref), v251 (copy)
        if l_v0_0.MenuUI.ItemInputSelection.Visible and l_v0_0.TradingInventoryPages then
            v210();
        end;
        for _, v264 in pairs(v251) do
            l_v0_0:SetFilterBtnActive(v264, v264.Name == v262);
        end;
    end);
    local function v265() --[[ Line: 1277 ]] --[[ Name: changeSorterSetting ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0:ChangeItemVariable("ItemSorting");
    end;
    l_v0_0:InitializeButton(l_Items_0.Sort, v265, false, 2);
    l_v0_0:InitializeButton(l_Items_2.Sort, v265, false, 2);
    l_v0_0:InitializeButton(l_Items_1.Buttons.Sort, v265, false, 2);
    l_v0_0:OnItemVariableChanged("ItemSorting", function(v266) --[[ Line: 1282 ]]
        -- upvalues: l_v0_0 (copy), v210 (ref), v38 (ref), l_Items_0 (copy), l_Items_2 (copy), l_Items_1 (copy)
        if l_v0_0.MenuUI.ItemInputSelection.Visible and l_v0_0.TradingInventoryPages then
            v210();
        end;
        v38(l_Items_0.Sort.mText, v266);
        v38(l_Items_2.Sort.mText, v266);
        v38(l_Items_1.Buttons.Sort.mText, v266);
    end);
    v38(l_Items_0.Sort.mText, l_v0_0.ItemSorterOptions[l_v0_0.ItemVariables.ItemSorting]);
    local v267 = {
        l_Items_0.SearchBox, 
        l_Items_2.SearchBox, 
        l_Items_1.Buttons.SearchBox
    };
    for _, v269 in pairs(v267) do
        v269:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 1296 ]]
            -- upvalues: v269 (copy), l_v0_0 (copy)
            if not v269:IsFocused() then
                return;
            else
                l_v0_0:ChangeItemVariable("ItemSearchQuery", v269.Text);
                return;
            end;
        end);
    end;
    l_v0_0:OnItemVariableChanged("ItemSearchQuery", function(v270) --[[ Line: 1305 ]]
        -- upvalues: l_v0_0 (copy), v210 (ref), v267 (copy)
        if l_v0_0.MenuUI.ItemInputSelection.Visible and l_v0_0.TradingInventoryPages then
            v210();
        end;
        for _, v272 in pairs(v267) do
            v272.Text = v270;
        end;
    end);
    l_UserInputService_0.LastInputTypeChanged:Connect(function(v273, v274) --[[ Line: 1315 ]]
        -- upvalues: l_UserInputService_0 (ref), l_v0_0 (copy), l_ClEditingMobileHUD_0 (ref)
        if v274 then
            return;
        elseif v273 == Enum.UserInputType.Touch and not l_UserInputService_0.KeyboardEnabled and not l_UserInputService_0.MouseEnabled then
            l_v0_0:CheckMobileControlsShouldBeVisible();
            l_v0_0:ImplementMobileFeatures();
            return;
        else
            l_v0_0.MobileControls.Enabled = l_ClEditingMobileHUD_0.Value;
            l_v0_0:RemoveMobileFeatures();
            return;
        end;
    end);
    l_v0_0:CheckMobileControlsShouldBeVisible();
    if l_UserInputService_0:GetLastInputType() == Enum.UserInputType.Touch and not l_UserInputService_0.KeyboardEnabled and not l_UserInputService_0.MouseEnabled then
        l_v0_0:ImplementMobileFeatures();
    end;
    local function v275() --[[ Line: 1338 ]] --[[ Name: challengeVisibilityCheck ]]
        -- upvalues: l_v0_0 (copy), v0 (ref), v21 (ref)
        if not l_v0_0.LobbyUI.Enabled and not l_v0_0.MenuUI.LeftSideInfo.Challenges.Visible then
            l_v0_0:ToggleChallengeTimer(false);
            return;
        else
            l_v0_0:ToggleChallengeTimer(true);
            v0:NewChallenges(v21.Data.CurrentChallenges);
            return;
        end;
    end;
    local function v276() --[[ Line: 1348 ]] --[[ Name: xpBoostVisibilityCheck ]]
        -- upvalues: l_v0_0 (copy), v21 (ref)
        if not l_v0_0.LobbyUI.Enabled or not v21.Data.XPBoost or v21.Data.XPBoost.UNIXTimeUntil - os.time() <= 0 then
            l_v0_0:ToggleXPBoostTimer(false);
            return;
        else
            l_v0_0:ToggleXPBoostTimer(true);
            return;
        end;
    end;
    local l_TotalXP_0 = v21.Data.TotalXP;
    local function v291(_, _, v280) --[[ Line: 1359 ]] --[[ Name: xpUpdateCheck ]]
        -- upvalues: l_v0_0 (copy), v25 (ref), v21 (ref), l_TotalXP_0 (ref), v38 (ref), v0 (ref), l_TweenService_0 (ref)
        if not l_v0_0.LobbyUI.Enabled and not v280 then
            return;
        else
            local v281 = v25.XPToLevel(v21.Data.TotalXP);
            local v282 = v25.GetXPBetweenLevels(v281, v281 + 1);
            local v283 = v281 > 1 and v21.Data.TotalXP - v25.GetXPBetweenLevels(1, v281) or v21.Data.TotalXP;
            local v284 = v25.XPToLevel(l_TotalXP_0);
            if v284 then
                local _ = v25.GetXPBetweenLevels(l_TotalXP_0, v21.Data.TotalXP);
                if v284 < v281 then
                    local v286 = v281 - v284;
                    for v287 = 1, v286 do
                        local v288 = v25.GetXPBetweenLevels(v284 + (v287 - 1), v284 + v287);
                        v38(v0.LobbyUI.TopInfo.Level.LevelInfo.PrevLevel.mText, "Lvl " .. tostring(v284 + (v287 - 1)));
                        v38(v0.LobbyUI.TopInfo.Level.LevelInfo.NextLevel.mText, "Lvl " .. tostring(v284 + v287));
                        v38(v0.LobbyUI.TopInfo.Level.XPProgress.mText, (("%* / %*"):format(tostring(v288), (tostring(v288)))));
                        v0.LobbyUI.TopInfo.Level.LevelInfo.NextLevel.Coins.Amount.Text = tostring(v25.GetMoneyRewardForLevel(v284 + v287));
                        local v289 = 0.5 - math.min(0.4, v287 * 0.05);
                        l_TweenService_0:Create(v0.LobbyUI.TopInfo.Level.LevelInfo.ProgressBar.Bar, TweenInfo.new(v289, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            Size = UDim2.fromScale(1, 1)
                        }):Play();
                        task.wait(v289);
                        v0.LobbyUI.TopInfo.Level.LevelInfo.ProgressBar.Bar.Size = UDim2.fromScale(0, 1);
                        if v287 < v286 then
                            l_v0_0:LeveledUpNotif(v284 + v287);
                        end;
                    end;
                end;
            end;
            v38(v0.LobbyUI.TopInfo.Level.LevelInfo.PrevLevel.mText, "Lvl " .. tostring(v281));
            v38(v0.LobbyUI.TopInfo.Level.LevelInfo.NextLevel.mText, "Lvl " .. tostring(v281 + 1));
            v38(v0.LobbyUI.TopInfo.Level.XPProgress.mText, (("%* / %*"):format(tostring(v283), (tostring(v282)))));
            v0.LobbyUI.TopInfo.Level.LevelInfo.NextLevel.Coins.Amount.Text = tostring(v25.GetMoneyRewardForLevel(v281 + 1));
            if not v280 and v284 and v284 < v281 then
                l_v0_0:LeveledUpNotif(v281);
            end;
            local v290 = UDim2.fromScale(v283 / v282, 1);
            if v280 then
                v0.LobbyUI.TopInfo.Level.LevelInfo.ProgressBar.Bar.Size = v290;
            else
                l_TweenService_0:Create(v0.LobbyUI.TopInfo.Level.LevelInfo.ProgressBar.Bar, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Size = v290
                }):Play();
            end;
            l_TotalXP_0 = v21.Data.TotalXP;
            return;
        end;
    end;
    local function v292() --[[ Line: 1418 ]] --[[ Name: generalVisibilityCheck ]]
        -- upvalues: l_v0_0 (copy), v0 (ref), v21 (ref), v276 (copy), v291 (copy)
        if not l_v0_0.LobbyUI.Enabled and not l_v0_0.MenuUI.LeftSideInfo.Challenges.Visible then
            l_v0_0:ToggleChallengeTimer(false);
        else
            l_v0_0:ToggleChallengeTimer(true);
            v0:NewChallenges(v21.Data.CurrentChallenges);
        end;
        v276();
        v291(nil, nil, false);
    end;
    v276();
    if not l_v0_0.LobbyUI.Enabled and not l_v0_0.MenuUI.LeftSideInfo.Challenges.Visible then
        l_v0_0:ToggleChallengeTimer(false);
    else
        l_v0_0:ToggleChallengeTimer(true);
        v0:NewChallenges(v21.Data.CurrentChallenges);
    end;
    v291(nil, nil, true);
    l_v0_0.LobbyUI:GetPropertyChangedSignal("Enabled"):Connect(v292);
    v21:OnKeyChangedSignal("CurrentChallenges", v275);
    v21:OnKeyChangedSignal("XPBoost", v276);
    v21:OnKeyChangedSignal("TotalXP", v291);
    l_ReplicatedStorage_0.Remotes.PlayerData.Challenges.ChallengeCompletedNotif.OnClientEvent:Connect(function(...) --[[ Line: 1433 ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0:ChallengeCompletedNotif(...);
    end);
    local v293 = true;
    l_v0_0:InitializeButton(l_v0_0.LobbyUI.LeftSideInfo.HideChallenges, function() --[[ Line: 1438 ]]
        -- upvalues: v293 (ref), l_v0_0 (copy), v38 (ref)
        v293 = not v293;
        l_v0_0.LobbyUI.LeftSideInfo.Challenges.TopText.Visible = v293;
        l_v0_0.LobbyUI.LeftSideInfo.Challenges.Container.Visible = v293;
        v38(l_v0_0.LobbyUI.LeftSideInfo.HideChallenges.mText, v293 and "<" or ">");
    end, false, 2);
    l_v0_0:InitializeButton(l_v0_0.MenuUI.TheirStats.Holder.ButtonHolder["1v1"], function() --[[ Line: 1449 ]]
        -- upvalues: l_v0_0 (copy), l_ReplicatedStorage_0 (ref), l_StarterGui_0 (ref)
        if not l_v0_0.CurPlayerViewingStats then
            return;
        else
            local l_CurPlayerViewingStats_0 = l_v0_0.CurPlayerViewingStats;
            l_v0_0:ShowPlayerStats();
            local v295, v296 = l_ReplicatedStorage_0.Remotes.Match.RequestTo1v1:InvokeServer(l_CurPlayerViewingStats_0);
            if v295 and l_CurPlayerViewingStats_0 then
                l_StarterGui_0:SetCore("SendNotification", {
                    Title = "Request Sent", 
                    Text = "Sent a 1v1 request to " .. l_CurPlayerViewingStats_0.Name .. ".", 
                    Duration = 3.5
                });
                return;
            else
                l_StarterGui_0:SetCore("SendNotification", {
                    Title = "Failed", 
                    Text = v296 or "Unknown error.", 
                    Duration = 3.5
                });
                return;
            end;
        end;
    end, false, 5);
    l_v0_0:InitializeButton(l_v0_0.MenuUI.TheirStats.Holder.ButtonHolder.Trade, function() --[[ Line: 1475 ]]
        -- upvalues: l_v0_0 (copy), l_ReplicatedStorage_0 (ref), l_StarterGui_0 (ref)
        if not l_v0_0.CurPlayerViewingStats then
            return;
        else
            local l_CurPlayerViewingStats_1 = l_v0_0.CurPlayerViewingStats;
            l_v0_0:ShowPlayerStats();
            local v298 = nil;
            local v299, v300 = l_ReplicatedStorage_0.Remotes.PlayerData.Trading.RequestToTrade:InvokeServer(l_CurPlayerViewingStats_1);
            v298 = if v299 then {
                Title = "Success", 
                Text = "Sent a Trade Request to " .. l_CurPlayerViewingStats_1.Name .. "."
            } else {
                Title = "Failed", 
                Text = v300 or "Unknown error."
            };
            l_StarterGui_0:SetCore("SendNotification", v298);
            return;
        end;
    end, false, 5);
    l_v0_0:InitializeButton(l_v0_0.LobbyUI.RightSideInfo.HideDuels, function() --[[ Line: 1502 ]]
        -- upvalues: l_v0_0 (copy), v38 (ref)
        l_v0_0.MatchNotifsHidden = not l_v0_0.MatchNotifsHidden;
        v38(l_v0_0.LobbyUI.RightSideInfo.HideDuels.mText, l_v0_0.MatchNotifsHidden and "<" or ">");
        for _, v302 in l_v0_0.MatchNotifications do
            v302.Visible = not l_v0_0.MatchNotifsHidden;
        end;
    end, false, 2);
    l_v0_0:InitializeButton(l_v0_0.MenuUI.MatchEnd.Holder.Buttons.Scene, function() --[[ Line: 1512 ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0.MenuUI.IngameLeaderboard.Visible = not l_v0_0.MenuUI.IngameLeaderboard.Visible;
    end, true);
    l_ProximityPromptService_0.PromptTriggered:Connect(function(v303) --[[ Line: 1519 ]]
        -- upvalues: v181 (ref)
        if v181[v303.Name] then
            v181[v303.Name](v303);
        end;
    end);
    l_ProximityPromptService_0.PromptShown:Connect(function(v304) --[[ Line: 1524 ]]
        -- upvalues: v189 (ref)
        if v189[v304.Name] then
            v189[v304.Name](v304, true);
        end;
    end);
    l_ProximityPromptService_0.PromptHidden:Connect(function(v305) --[[ Line: 1529 ]]
        -- upvalues: v189 (ref)
        if v189[v305.Name] then
            v189[v305.Name](v305, false);
        end;
    end);
    local l_UpdateLog_1 = l_v0_0.MenuUI.UpdateLog;
    local l_ScrollingFrame_0 = l_UpdateLog_1.Holder.ScrollingFrame;
    local v308 = false;
    local function v313(v309) --[[ Line: 1540 ]] --[[ Name: updLogAutoScroll ]]
        -- upvalues: v308 (ref), l_ScrollingFrame_0 (copy), l_RunService_0 (ref)
        if v308 then
            return;
        else
            v308 = true;
            local v310 = 0.7;
            while v308 do
                local v311 = math.min(v310 ^ 3, 40) * v309;
                local v312 = l_ScrollingFrame_0.AbsoluteCanvasSize.Y - l_ScrollingFrame_0.AbsoluteSize.Y;
                l_ScrollingFrame_0.CanvasPosition = Vector2.new(0, (math.clamp(l_ScrollingFrame_0.CanvasPosition.Y + v311, 0, v312)));
                v310 = v310 + l_RunService_0.RenderStepped:Wait();
            end;
            return;
        end;
    end;
    l_v0_0:InitializeButton(l_UpdateLog_1.Holder.ButtonsHolder._CLOSE_BTN, function() --[[ Line: 1559 ]]
        -- upvalues: l_v0_0 (copy)
        l_v0_0:CloseUpdateLog();
    end, false, 5);
    v37(l_ScrollingFrame_0, v218);
    l_v0_0:InitializeButton(l_UpdateLog_1.Holder.ButtonsHolder.UpBtn, nil, false, 5, nil, nil, {
        mdown = function() --[[ Line: 1564 ]] --[[ Name: mdown ]]
            -- upvalues: v313 (copy)
            v313(-1);
        end, 
        mup = function() --[[ Line: 1567 ]] --[[ Name: mup ]]
            -- upvalues: v308 (ref)
            v308 = false;
        end
    });
    l_v0_0:InitializeButton(l_UpdateLog_1.Holder.ButtonsHolder.DownBtn, nil, false, 5, nil, nil, {
        mdown = function() --[[ Line: 1572 ]] --[[ Name: mdown ]]
            -- upvalues: v313 (copy)
            v313(1);
        end, 
        mup = function() --[[ Line: 1575 ]] --[[ Name: mup ]]
            -- upvalues: v308 (ref)
            v308 = false;
        end
    });
    local v314 = nil;
    local l_Currency_0 = v21.Data.Currency;
    v21:OnKeyChangedSignal("Currency", function(_, v317) --[[ Line: 1585 ]]
        -- upvalues: v314 (ref), l_v0_0 (copy), l_Currency_0 (ref), v67 (ref), l_SoundService_0 (ref), l_RunService_0 (ref)
        if v314 then
            task.cancel(v314);
            v314 = nil;
        end;
        if l_v0_0.LobbyUI.Enabled and l_Currency_0 < v317 then
            local l_l_Currency_0_0 = l_Currency_0;
            l_Currency_0 = v317;
            v314 = task.defer(function() --[[ Line: 1595 ]]
                -- upvalues: v317 (copy), l_l_Currency_0_0 (copy), v67 (ref), l_v0_0 (ref), l_SoundService_0 (ref), l_RunService_0 (ref)
                local v319 = math.clamp((v317 - l_l_Currency_0_0) * 0.05, 0.085, 0.5);
                local v320 = 0;
                local v321 = 0;
                local v322 = 1;
                while v320 < v319 do
                    local v323 = v320 / v319;
                    local v324 = v67((math.ceil((math.lerp(l_l_Currency_0_0, v317, v323)))));
                    l_v0_0.LobbyUI.LeftSideInfo.Coins.Amount.Text = v324;
                    l_v0_0.MenuUI.Store.Top.CurrencyHolder.Currency.Coins.Amount.Text = v324;
                    if v321 >= 0.041666666666666664 then
                        v321 = v321 - 0.041666666666666664;
                        l_SoundService_0.Game.Local.Notifications.CoinAdd.PlaybackSpeed = v322;
                        l_SoundService_0.Game.Local.Notifications.CoinAdd:Play();
                        v322 = math.min(v322 + 0.02, 1.2);
                    end;
                    v320 = v320 + l_RunService_0.RenderStepped:Wait();
                    v321 = v321 + l_RunService_0.RenderStepped:Wait();
                end;
                l_SoundService_0.Game.Local.Notifications.CoinFinish:Play();
            end);
            return;
        else
            local v325 = v67(v317);
            l_v0_0.LobbyUI.LeftSideInfo.Coins.Amount.Text = v325;
            l_v0_0.MenuUI.Store.Top.CurrencyHolder.Currency.Coins.Amount.Text = v325;
            l_Currency_0 = v317;
            return;
        end;
    end);
    v21:OnKeyChangedSignal("PremiumCurrency", function(_, v327) --[[ Line: 1633 ]]
        -- upvalues: v67 (ref), l_v0_0 (copy), l_SoundService_0 (ref)
        local v328 = v67(v327);
        l_v0_0.LobbyUI.LeftSideInfo.Premium.Amount.Text = v328;
        l_v0_0.MenuUI.Store.Top.CurrencyHolder.Currency.Premium.Amount.Text = v328;
        if l_v0_0.LobbyUI.Enabled then
            l_SoundService_0.Game.Local.Notifications.PremiumCurrencyGet:Play();
        end;
    end);
    local v329 = v67(v21.Data.PremiumCurrency);
    local v330 = v67(v21.Data.Currency);
    l_v0_0.LobbyUI.LeftSideInfo.Coins.Amount.Text = v330;
    l_v0_0.MenuUI.Store.Top.CurrencyHolder.Currency.Coins.Amount.Text = v330;
    l_v0_0.LobbyUI.LeftSideInfo.Premium.Amount.Text = v329;
    l_v0_0.MenuUI.Store.Top.CurrencyHolder.Currency.Premium.Amount.Text = v329;
    local function _() --[[ Line: 1653 ]] --[[ Name: ingameExitBtnInitiated ]]
        -- upvalues: v0 (ref), l_ReplicatedStorage_0 (ref)
        if v0.CurExitBtnAction == "stop_spectating" then
            l_ReplicatedStorage_0.Modules.Controllers.MatchController.ExitMatchSpectating:Fire();
            return;
        else
            if v0.CurExitBtnAction == "exit_shooting_range" then
                l_ReplicatedStorage_0.Remotes.Other.EnterExitShootingRange:FireServer(false);
            end;
            v0.CurExitBtnAction = nil;
            v0.InGameUI.BottomLeft.ExitBtn.Visible = false;
            return;
        end;
    end;
    local function _(v332) --[[ Line: 1666 ]] --[[ Name: toggleMatchLeaderboard ]]
        -- upvalues: v0 (ref), l_UserInputService_0 (ref), l_v0_0 (copy)
        if v332 == nil then
            v332 = not v0.MenuUI.IngameLeaderboard.Visible;
        end;
        if v332 then
            if not v0.CanShowMatchLeaderboard then
                return;
            else
                v0.MenuUI.IngameLeaderboard.Visible = true;
                l_UserInputService_0.MouseIconEnabled = true;
                return;
            end;
        else
            v0.MenuUI.IngameLeaderboard.Visible = false;
            l_v0_0:CheckMouseModal();
            return;
        end;
    end;
    v0.MenuUI.IngameLeaderboard:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 1684 ]]
        -- upvalues: v0 (ref), l_SvStatsSavingDisabled_0 (copy), l_v0_0 (copy), v21 (ref)
        v0.MenuUI.LeftSideInfo.Challenges.Visible = not l_SvStatsSavingDisabled_0.Value and v0.MenuUI.IngameLeaderboard.Visible;
        if not l_v0_0.LobbyUI.Enabled and not l_v0_0.MenuUI.LeftSideInfo.Challenges.Visible then
            l_v0_0:ToggleChallengeTimer(false);
            return;
        else
            l_v0_0:ToggleChallengeTimer(true);
            v0:NewChallenges(v21.Data.CurrentChallenges);
            return;
        end;
    end);
    l_ContextActionService_0:BindAction("ViewMatchLeaderboard", function(_, v335) --[[ Line: 1689 ]]
        -- upvalues: v0 (ref), l_UserInputService_0 (ref), l_v0_0 (copy)
        if v335 == Enum.UserInputState.Begin then
            local v336 = true;
            if v336 == nil then
                v336 = not v0.MenuUI.IngameLeaderboard.Visible;
            end;
            if v336 then
                if not v0.CanShowMatchLeaderboard then
                    return;
                else
                    v0.MenuUI.IngameLeaderboard.Visible = true;
                    l_UserInputService_0.MouseIconEnabled = true;
                    return;
                end;
            else
                v0.MenuUI.IngameLeaderboard.Visible = false;
                l_v0_0:CheckMouseModal();
                return;
            end;
        else
            if v335 == Enum.UserInputState.End then
                local v337 = false;
                if v337 == nil then
                    v337 = not v0.MenuUI.IngameLeaderboard.Visible;
                end;
                if v337 then
                    if not v0.CanShowMatchLeaderboard then
                        return;
                    else
                        v0.MenuUI.IngameLeaderboard.Visible = true;
                        l_UserInputService_0.MouseIconEnabled = true;
                        return;
                    end;
                else
                    v0.MenuUI.IngameLeaderboard.Visible = false;
                    l_v0_0:CheckMouseModal();
                end;
            end;
            return;
        end;
    end, false, table.unpack(v16.ViewMatchLeaderboard));
    v0.MobileControls.Ingame.Leaderboard.MouseButton1Down:Connect(function() --[[ Line: 1699 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v0 (ref), l_UserInputService_0 (ref), l_v0_0 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        else
            local v338 = nil;
            if v338 == nil then
                v338 = not v0.MenuUI.IngameLeaderboard.Visible;
            end;
            if v338 then
                if not v0.CanShowMatchLeaderboard then
                    return;
                else
                    v0.MenuUI.IngameLeaderboard.Visible = true;
                    l_UserInputService_0.MouseIconEnabled = true;
                    return;
                end;
            else
                v0.MenuUI.IngameLeaderboard.Visible = false;
                l_v0_0:CheckMouseModal();
                return;
            end;
        end;
    end);
    l_ContextActionService_0:BindAction("ExitBtn", function(_, v340) --[[ Line: 1707 ]]
        -- upvalues: v0 (ref), l_ReplicatedStorage_0 (ref)
        if v340 ~= Enum.UserInputState.Begin then
            return;
        else
            if not v0.CurExitBtnAction and v0.SkinInspecting then
                v0:ExitInspectingSkin(false);
            end;
            if v0.CurExitBtnAction == "stop_spectating" then
                l_ReplicatedStorage_0.Modules.Controllers.MatchController.ExitMatchSpectating:Fire();
                return;
            else
                if v0.CurExitBtnAction == "exit_shooting_range" then
                    l_ReplicatedStorage_0.Remotes.Other.EnterExitShootingRange:FireServer(false);
                end;
                v0.CurExitBtnAction = nil;
                v0.InGameUI.BottomLeft.ExitBtn.Visible = false;
                return;
            end;
        end;
    end, false, table.unpack(v16.IngameExitButton));
    l_v0_0:InitializeButton(l_v0_0.InGameUI.BottomLeft.ExitBtn, function() --[[ Line: 1722 ]]
        -- upvalues: v0 (ref), l_ReplicatedStorage_0 (ref)
        if not v0.CurExitBtnAction then
            return;
        elseif v0.CurExitBtnAction == "stop_spectating" then
            l_ReplicatedStorage_0.Modules.Controllers.MatchController.ExitMatchSpectating:Fire();
            return;
        else
            if v0.CurExitBtnAction == "exit_shooting_range" then
                l_ReplicatedStorage_0.Remotes.Other.EnterExitShootingRange:FireServer(false);
            end;
            v0.CurExitBtnAction = nil;
            v0.InGameUI.BottomLeft.ExitBtn.Visible = false;
            return;
        end;
    end, false, 5);
end;
v0.OnItemVariableChanged = function(v341, v342, v343) --[[ Line: 1732 ]] --[[ Name: OnItemVariableChanged ]]
    if not v341.ItemVariableCallbacks[v342] then
        v341.ItemVariableCallbacks[v342] = {
            v343
        };
        return;
    else
        table.insert(v341.ItemVariableCallbacks[v342], v343);
        return;
    end;
end;
v0.ChangeItemVariable = function(v344, v345, v346) --[[ Line: 1742 ]] --[[ Name: ChangeItemVariable ]]
    if v345 == "ItemSorting" then
        v344.ItemVariables.ItemSorting = v344.ItemVariables.ItemSorting + 1 > #v344.ItemSorterOptions and 1 or v344.ItemVariables.ItemSorting + 1;
        if v344.ItemVariableCallbacks.ItemSorting then
            for _, v348 in pairs(v344.ItemVariableCallbacks.ItemSorting) do
                v348(v344.ItemSorterOptions[v344.ItemVariables.ItemSorting]);
            end;
        end;
        return;
    else
        v344.ItemVariables[v345] = v346;
        if v344.ItemVariableCallbacks[v345] then
            for _, v350 in pairs(v344.ItemVariableCallbacks[v345]) do
                v350(v346);
            end;
        end;
        return;
    end;
end;
v0.InitializeButton = function(_, v352, v353, v354, v355, v356, v357, v358) --[[ Line: 1764 ]] --[[ Name: InitializeButton ]]
    -- upvalues: v56 (copy), v59 (copy), l_TweenService_0 (copy), v175 (copy), l_ButtonHover_0 (copy), l_ButtonClickIn_0 (copy), l_ButtonClickOut_0 (copy)
    local v359 = false;
    if not v355 then
        v355 = v354 and 1.08 or 5;
    end;
    local v360 = v357 or v352;
    local v361 = if v356 then v360.BackgroundColor3 else nil;
    local l_Size_0 = v360.Size;
    local v363 = if v354 then v56(l_Size_0, v355) else v59(l_Size_0, v355);
    local v364 = false;
    if v355 ~= 0 then
        v364 = l_TweenService_0:Create(v360, v175, {
            Size = v363
        });
    end;
    local v365 = false;
    if v355 ~= 0 then
        v365 = l_TweenService_0:Create(v360, v175, {
            Size = l_Size_0
        });
    end;
    v352.MouseEnter:Connect(function() --[[ Line: 1786 ]]
        -- upvalues: v361 (copy), v360 (copy), v356 (copy), v358 (copy), l_ButtonHover_0 (ref), v364 (copy)
        if v361 then
            v360.BackgroundColor3 = v356;
        end;
        if v358 and v358.menter then
            v358.menter();
        end;
        l_ButtonHover_0:Play();
        if v364 then
            v364:Play();
        end;
    end);
    v352.MouseButton1Down:Connect(function() --[[ Line: 1800 ]]
        -- upvalues: v359 (ref), v361 (copy), v360 (copy), v365 (copy), v364 (copy), l_ButtonClickIn_0 (ref), l_Size_0 (copy), v358 (copy)
        v359 = true;
        if v361 then
            v360.BackgroundColor3 = v361;
        end;
        if v365 then
            v365:Cancel();
        end;
        if v364 then
            v364:Cancel();
        end;
        l_ButtonClickIn_0:Play();
        v360.Size = l_Size_0;
        if v358 and v358.mdown then
            v358.mdown();
        end;
    end);
    v352.MouseButton1Up:Connect(function(v366, v367) --[[ Line: 1817 ]]
        -- upvalues: v361 (copy), v360 (copy), v356 (copy), l_ButtonClickOut_0 (ref), v364 (copy), v359 (ref), v353 (copy), v358 (copy)
        if v361 then
            v360.BackgroundColor3 = v356;
        end;
        l_ButtonClickOut_0:Play();
        if v364 then
            v364:Play();
        end;
        if v359 and v353 then
            task.spawn(v353, v366, v367);
        end;
        v359 = false;
        if v358 and v358.mup then
            v358.mup();
        end;
    end);
    v352.MouseLeave:Connect(function() --[[ Line: 1838 ]]
        -- upvalues: v358 (copy), v361 (copy), v360 (copy), v365 (copy)
        if v358 and v358.mleave then
            v358.mleave();
        end;
        if v361 then
            v360.BackgroundColor3 = v361;
        end;
        if v365 then
            v365:Play();
        end;
    end);
end;
v0.AddPlayerToTradingList = function(_, v369) --[[ Line: 1853 ]] --[[ Name: AddPlayerToTradingList ]]
    -- upvalues: v0 (copy), l_ReplicatedStorage_0 (copy), l_IsFriendsWith_0 (ref), l_LocalPlayer_0 (copy), v67 (copy)
    local l_Trade_0 = v0.MenuUI.Inventory.Bottom.Trade;
    local v371 = l_ReplicatedStorage_0.Assets.UI._Templates.Inventory.Player_Trade:Clone();
    v371.DisplayName.Text = string.upper(v369.DisplayName) .. (v369.HasVerifiedBadge and utf8.char(57344) or "");
    v371.Username.Text = "@" .. string.upper(v369.Name);
    v371.PlayerIcon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v369.CharacterAppearanceId);
    local l_v369_Attribute_0 = v369:GetAttribute("InventoryView");
    local l_v369_Attribute_1 = v369:GetAttribute("TradeNotifications");
    local l_v369_Attribute_2 = v369:GetAttribute("Level");
    if l_v369_Attribute_0 ~= "Everyone" then
        local l_Items_3 = v371.Buttons.Items;
        local v376 = false;
        if l_v369_Attribute_0 ~= "None" then
            v376 = l_IsFriendsWith_0(l_LocalPlayer_0, v369.UserId);
        end;
        l_Items_3.Visible = v376;
    end;
    if l_v369_Attribute_2 < 8 then
        v371.Buttons.Request.Visible = false;
    elseif l_v369_Attribute_1 ~= "Everyone" then
        local l_Request_0 = v371.Buttons.Request;
        local v378 = false;
        if l_v369_Attribute_1 ~= "None" then
            v378 = l_IsFriendsWith_0(l_LocalPlayer_0, v369.UserId);
        end;
        l_Request_0.Visible = v378;
    end;
    v371.PlayerIcon.Level.Value.Text = v67(l_v369_Attribute_2);
    v371.Name = tostring(v369.UserId);
    local v379 = string.lower(l_Trade_0.Buttons.SearchBox.Text);
    if v379 ~= "" then
        local v380 = true;
        if string.sub(string.lower(v369.Name), 1, #v379) ~= v379 then
            v380 = string.sub(string.lower(v369.DisplayName), 1, #v379) == v379;
        end;
        v371.Visible = v380;
    end;
    v371.Parent = l_Trade_0.Contents;
    return v371;
end;
v0.SetStatsGuyAppearanceAsync = function(_) --[[ Line: 1890 ]] --[[ Name: SetStatsGuyAppearanceAsync ]]
    -- upvalues: l_Players_0 (copy), l_LocalPlayer_0 (copy)
    local l_StatsGuy_0 = workspace.Lobby.Interactable:FindFirstChild("StatsGuy");
    if not l_StatsGuy_0 then
        return;
    else
        local v383 = nil;
        if pcall(function() --[[ Line: 1898 ]]
            -- upvalues: v383 (ref), l_Players_0 (ref), l_LocalPlayer_0 (ref)
            v383 = l_Players_0:GetHumanoidDescriptionFromUserId(l_LocalPlayer_0.CharacterAppearanceId);
        end) and v383 then
            pcall(function() --[[ Line: 1903 ]]
                -- upvalues: l_StatsGuy_0 (copy), v383 (ref)
                l_StatsGuy_0.Humanoid:ApplyDescriptionReset(v383);
            end);
        end;
        return;
    end;
end;
v0.ShowPlayerStats = function(v384, v385) --[[ Line: 1909 ]] --[[ Name: ShowPlayerStats ]]
    -- upvalues: v176 (ref), l_LocalPlayer_0 (copy), v190 (ref), v21 (copy), l_ReplicatedStorage_0 (copy), l_IsFriendsWith_0 (ref), v22 (copy), v25 (copy), v67 (copy), v19 (copy)
    if not v385 then
        v384.MenuUI.TheirStats.Visible = false;
        v384.MenuUI.YourStats.Visible = false;
        v384.CurPlayerViewingStats = nil;
        v384.MenuTabOpen = false;
        v384:CheckMobileControlsShouldBeVisible();
        return;
    else
        v384.MenuTabOpen = true;
        v384.CurPlayerViewingStats = v385;
        for _, v387 in pairs(v176) do
            v387.Visible = false;
        end;
        local v388 = v385 == l_LocalPlayer_0 and v384.MenuUI.YourStats or v384.MenuUI.TheirStats;
        v388.Holder.TheirInfo.PlayerIcon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v385.CharacterAppearanceId);
        v388.Holder.TheirInfo.DisplayName.Text = v385.DisplayName .. (v385.HasVerifiedBadge and utf8.char(57344) or "");
        v388.Holder.TheirInfo.Username.Text = "@" .. v385.Name;
        if v385 == l_LocalPlayer_0 then
            v190 = {
                equipped_gun_skin = v21:GetItemByUID(v21.Data.EquippedGunSkinUID), 
                equipped_knife_skin = v21:GetItemByUID(v21.Data.EquippedKnifeSkinUID), 
                wins = v21.Data.CareerWins, 
                losses = v21.Data.CareerLosses, 
                kills = v21.Data.CareerKills, 
                totalxp = v21.Data.TotalXP, 
                winstreak = v21.Data.CurrentWinstreak
            };
        else
            v190 = l_ReplicatedStorage_0.Remotes.PlayerData.GetPlrInfo:InvokeServer(v385);
            local v389 = l_IsFriendsWith_0(l_LocalPlayer_0, v385.UserId);
            if v385:GetAttribute("1v1Notifications") ~= "Everyone" then
                local l_1v1_0 = v384.MenuUI.TheirStats.Holder.ButtonHolder["1v1"];
                local v391 = false;
                if v385:GetAttribute("1v1Notifications") ~= "None" then
                    v391 = v389;
                end;
                l_1v1_0.Visible = v391;
            else
                v384.MenuUI.TheirStats.Holder.ButtonHolder["1v1"].Visible = true;
            end;
            if v385:GetAttribute("TradeNotifications") ~= "Everyone" then
                local l_Trade_1 = v384.MenuUI.TheirStats.Holder.ButtonHolder.Trade;
                local v393 = false;
                if v385:GetAttribute("TradeNotifications") ~= "None" then
                    v393 = v389;
                end;
                l_Trade_1.Visible = v393;
            else
                v384.MenuUI.TheirStats.Holder.ButtonHolder.Trade.Visible = true;
            end;
            if v385:GetAttribute("InventoryView") ~= "Everyone" then
                local l_Inventory_0 = v384.MenuUI.TheirStats.Holder.ButtonHolder.Inventory;
                local v395 = false;
                if v385:GetAttribute("InventoryView") ~= "None" then
                    v395 = v389;
                end;
                l_Inventory_0.Visible = v395;
            else
                v384.MenuUI.TheirStats.Holder.ButtonHolder.Inventory.Visible = true;
            end;
        end;
        if not v190 then
            return;
        else
            local _ = function(v396, v397) --[[ Line: 1971 ]] --[[ Name: setSkinBtnToSkin ]]
                -- upvalues: v22 (ref), v384 (copy)
                local _ = v22.Skins[v397.Skin];
                v384:SetSkinUIButtonAppearance(v396, v397);
                v396.Visible = true;
            end;
            if v190.equipped_gun_skin then
                local l_EquippedSniper_0 = v388.Holder.TheirItems.EquippedSniper;
                local l_equipped_gun_skin_0 = v190.equipped_gun_skin;
                local _ = v22.Skins[l_equipped_gun_skin_0.Skin];
                v384:SetSkinUIButtonAppearance(l_EquippedSniper_0, l_equipped_gun_skin_0);
                l_EquippedSniper_0.Visible = true;
            else
                v388.Holder.TheirItems.EquippedSniper.Visible = false;
            end;
            if v190.equipped_knife_skin then
                local l_EquippedKnife_0 = v388.Holder.TheirItems.EquippedKnife;
                local l_equipped_knife_skin_0 = v190.equipped_knife_skin;
                local _ = v22.Skins[l_equipped_knife_skin_0.Skin];
                v384:SetSkinUIButtonAppearance(l_EquippedKnife_0, l_equipped_knife_skin_0);
                l_EquippedKnife_0.Visible = true;
            else
                v388.Holder.TheirItems.EquippedKnife.Visible = false;
            end;
            local v406, _ = v25.XPToLevel(v190.totalxp);
            v388.Holder.LevelAndStreaksHolder.Level.LevelHolder.Value.Text = v67(v406);
            v388.Holder.LevelAndStreaksHolder.Streak.StreakHolder.Value.Text = v67(v190.winstreak);
            v388.Holder.StatsHolder.Kills.Text = ("KILLS: %*"):format((v67(v190.kills)));
            v388.Holder.StatsHolder.Wins.Text = ("WINS: %*"):format((v67(v190.wins)));
            local v408 = v190.wins / math.max(v190.wins + v190.losses, 1);
            v388.Holder.StatsHolder.WinRate.Text = ("WIN RATE: %*%%"):format((v67((tonumber(string.format("%.2f", v408 * 100))))));
            v388.Holder.TheirInfo.PlayerIcon.Device.Text = v19.Constants.PlatformEmojis[l_LocalPlayer_0:GetAttribute("Platform")].emoji;
            v388.Visible = true;
            v384:CheckMobileControlsShouldBeVisible();
            return;
        end;
    end;
end;
local v409 = 0;
v0.ChallengeCompletedNotif = function(v410, v411, v412) --[[ Line: 2010 ]] --[[ Name: ChallengeCompletedNotif ]]
    -- upvalues: v409 (ref), v67 (copy), l_TweenService_0 (copy), l_SoundService_0 (copy), l_RunService_0 (copy)
    v409 = v409 + 1;
    local l_v409_0 = v409;
    v410.MainUI.ChallengeComplete.Challenge.Text = string.upper(v411);
    v410.MainUI.ChallengeComplete.Coins.Amount.Text = v67(v412);
    local l_Attribute_0 = v410.MainUI.ChallengeComplete:GetAttribute("OriginalPosition");
    local v415 = UDim2.new(l_Attribute_0.X.Scale, l_Attribute_0.X.Offset, 0, -100);
    v410.MainUI.ChallengeComplete.Position = v415;
    v410.MainUI.ChallengeComplete.Visible = true;
    l_TweenService_0:Create(v410.MainUI.ChallengeComplete, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = l_Attribute_0
    }):Play();
    l_SoundService_0.Game.Local.Notifications.ChallengeCompleted:Play();
    task.spawn(function() --[[ Line: 2026 ]]
        -- upvalues: v410 (copy), l_v409_0 (copy), v409 (ref), l_RunService_0 (ref)
        local v416 = 0;
        while v410.MainUI.ChallengeComplete.Visible and l_v409_0 == v409 do
            v416 = v416 + l_RunService_0.RenderStepped:Wait();
            v410.MainUI.ChallengeComplete.Title.TextColor3 = Color3.fromRGB(235, 237, 244):Lerp(Color3.fromRGB(85, 221, 78), math.cos(v416 * 14) / 2 + 0.5);
        end;
    end);
    task.delay(4, function() --[[ Line: 2036 ]]
        -- upvalues: l_v409_0 (copy), v409 (ref), l_TweenService_0 (ref), v410 (copy), v415 (copy)
        if l_v409_0 ~= v409 then
            return;
        else
            l_TweenService_0:Create(v410.MainUI.ChallengeComplete, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Position = v415
            }):Play();
            task.wait(0.5);
            if l_v409_0 ~= v409 then
                return;
            else
                v410.MainUI.ChallengeComplete.Visible = false;
                return;
            end;
        end;
    end);
end;
local v417 = 0;
v0.LeveledUpNotif = function(v418, v419) --[[ Line: 2051 ]] --[[ Name: LeveledUpNotif ]]
    -- upvalues: v417 (ref), v67 (copy), v25 (copy), l_TweenService_0 (copy), l_SoundService_0 (copy), l_RunService_0 (copy)
    v417 = v417 + 1;
    local l_v417_0 = v417;
    local l_Attribute_1 = v418.LobbyUI.LevelUp:GetAttribute("OriginalPosition");
    local v422 = UDim2.new(l_Attribute_1.X.Scale, l_Attribute_1.X.Offset, 0, -100);
    v418.LobbyUI.LevelUp.Level.Text = ("<font size=\"18\">Lvl</font> %*"):format((v67(v419)));
    v418.LobbyUI.LevelUp.Coins.Amount.Text = tostring(v25.GetMoneyRewardForLevel(v419));
    if not v418.LobbyUI.LevelUp.Visible then
        v418.LobbyUI.LevelUp.Position = UDim2.new(l_Attribute_1.X.Scale, l_Attribute_1.X.Offset, 0, -100);
        v418.LobbyUI.LevelUp.Visible = true;
        l_TweenService_0:Create(v418.LobbyUI.LevelUp, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = l_Attribute_1
        }):Play();
    else
        v418.LobbyUI.LevelUp.Position = UDim2.new(l_Attribute_1.X.Scale, l_Attribute_1.X.Offset, l_Attribute_1.Y.Scale, l_Attribute_1.Y.Offset + 50);
        l_TweenService_0:Create(v418.LobbyUI.LevelUp, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Position = l_Attribute_1
        }):Play();
    end;
    l_SoundService_0.Game.Local.Notifications.LevelUp:Play();
    task.delay(4.5, function() --[[ Line: 2075 ]]
        -- upvalues: l_v417_0 (copy), v417 (ref), l_TweenService_0 (ref), v418 (copy), v422 (copy)
        if l_v417_0 ~= v417 then
            return;
        else
            l_TweenService_0:Create(v418.LobbyUI.LevelUp, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Position = v422
            }):Play();
            task.wait(0.5);
            if l_v417_0 ~= v417 then
                return;
            else
                v418.LobbyUI.LevelUp.Visible = false;
                return;
            end;
        end;
    end);
    task.defer(function() --[[ Line: 2091 ]]
        -- upvalues: l_v417_0 (copy), v417 (ref), l_RunService_0 (ref), v418 (copy)
        local v423 = 0;
        while v423 < 5 and l_v417_0 == v417 do
            v423 = v423 + l_RunService_0.RenderStepped:Wait();
            v418.LobbyUI.LevelUp.Level.TextColor3 = Color3.fromRGB(235, 237, 244):Lerp(Color3.fromRGB(124, 159, 255), math.cos(v423 * 14) / 2 + 0.5);
        end;
    end);
end;
v0.ChangeTab = function(v424, v425, v426, v427, v428) --[[ Line: 2102 ]] --[[ Name: ChangeTab ]]
    -- upvalues: v176 (ref), v0 (copy), l_TweenService_0 (copy), v177 (ref), v178 (ref)
    local l_CurrentTab_0 = v424.CurrentTab;
    if not v176[v425] then
        return false;
    elseif not v424.CanChangeTabs then
        return false;
    else
        v0.MenuUI.OtherPlayerInventory.Visible = false;
        if v0.MenuUI.TheirStats.Visible then
            v424:ShowPlayerStats();
        end;
        for v430, v431 in pairs(v176) do
            if v430 == v425 then
                v424.MenuTabOpen = if v426 ~= nil then v426 else not v431.Visible;
                v431.Visible = v424.MenuTabOpen;
                if v424.MenuTabOpen and not l_CurrentTab_0 and not v427 then
                    v431.AnchorPoint = Vector2.new(0.5, 0.55);
                    l_TweenService_0:Create(v431, TweenInfo.new(0.2, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
                        AnchorPoint = Vector2.new(0.5, 0.5)
                    }):Play();
                end;
            else
                v431.Visible = false;
            end;
        end;
        v424.CurrentTab = if v424.MenuTabOpen then v425 else nil;
        script.TabChanged:Fire(if v424.MenuTabOpen then v425 else nil);
        if not v424.MenuTabOpen then
            v424:CheckMouseModal();
        elseif not v428 and v177[v425] then
            v177[v425]:Play();
        end;
        if v178[v425] then
            v178[v425](v424.MenuTabOpen);
        end;
        v424:CheckMobileControlsShouldBeVisible();
        if l_CurrentTab_0 and v424.TabConnections_Closed[l_CurrentTab_0] and #v424.TabConnections_Closed[l_CurrentTab_0] ~= 0 then
            for _, v433 in pairs(v424.TabConnections_Closed[l_CurrentTab_0]) do
                task.defer(v433);
            end;
        end;
        if v424.MenuTabOpen and v424.TabConnections_Opened[v425] and #v424.TabConnections_Opened[v425] ~= 0 then
            for _, v435 in pairs(v424.TabConnections_Opened[v425]) do
                task.defer(v435);
            end;
        end;
        return v424.MenuTabOpen;
    end;
end;
v0.CloseAllTabs = function(v436) --[[ Line: 2161 ]] --[[ Name: CloseAllTabs ]]
    -- upvalues: v176 (ref)
    v436.CurrentTab = nil;
    for v437, v438 in pairs(v176) do
        if v438.Visible and v436.TabConnections_Closed[v437] and #v436.TabConnections_Closed[v437] ~= 0 then
            for _, v440 in pairs(v436.TabConnections_Closed[v437]) do
                task.defer(v440);
            end;
        end;
        v438.Visible = false;
    end;
    v436:ShowPlayerStats();
end;
local v441 = 0;
v0.VersusUpdate = function(v442, v443, v444, v445, v446, v447) --[[ Line: 2181 ]] --[[ Name: VersusUpdate ]]
    -- upvalues: v441 (ref), v38 (copy), l_TweenService_0 (copy), l_SoundService_0 (copy), l_RunService_0 (copy)
    v441 = v441 + 1;
    local l_v441_0 = v441;
    v38(v442.InGameUI.Top.PlayersLeftVs.Teammates.TxtHolder.Current.mText, (tostring(v443)));
    v38(v442.InGameUI.Top.PlayersLeftVs.Enemies.TxtHolder.Current.mText, (tostring(v445)));
    local function v452(v449, v450, v451) --[[ Line: 2188 ]] --[[ Name: tween_txt_up ]]
        -- upvalues: l_TweenService_0 (ref)
        l_TweenService_0:Create(v449, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            Position = UDim2.fromScale(0, -v450)
        }):Play();
        if v451 then
            task.delay(0.6, function() --[[ Line: 2191 ]]
                -- upvalues: v449 (copy)
                if v449 and v449.Parent then
                    v449:Destroy();
                end;
            end);
        end;
    end;
    local function v461(v453, v454) --[[ Line: 2197 ]] --[[ Name: do_for ]]
        -- upvalues: v452 (copy), v38 (ref), l_TweenService_0 (ref), l_v441_0 (copy), v441 (ref)
        for _, v456 in pairs(v453.TxtHolder:GetChildren()) do
            if v456.Name == "old" then
                local v457 = v456:GetAttribute("t") or 0;
                v456:SetAttribute("t", v457 + 1);
                v452(v456, v457);
            end;
        end;
        local l_Current_0 = v453.TxtHolder.Current;
        l_Current_0.Name = "_old";
        local l_l_Current_0_Attribute_0 = l_Current_0:GetAttribute("t");
        if l_l_Current_0_Attribute_0 then
            l_l_Current_0_Attribute_0 = l_l_Current_0_Attribute_0 + 1;
            l_Current_0:SetAttribute("t", l_l_Current_0_Attribute_0);
        else
            l_l_Current_0_Attribute_0 = 1;
            l_Current_0:SetAttribute("t", l_l_Current_0_Attribute_0);
        end;
        v452(l_Current_0, l_l_Current_0_Attribute_0, true);
        local v460 = v453.TxtHolder._Template:Clone();
        v38(v460.mText, (tostring(v454)));
        v460.Name = "Current";
        v460.Visible = true;
        v460.Parent = v453.TxtHolder;
        v452(v460, 0);
        l_TweenService_0:Create(v453.Effect, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            BackgroundTransparency = 0
        }):Play();
        task.delay(0.4, function() --[[ Line: 2233 ]]
            -- upvalues: l_v441_0 (ref), v441 (ref), l_TweenService_0 (ref), v453 (copy)
            if l_v441_0 ~= v441 then
                return;
            else
                l_TweenService_0:Create(v453.Effect, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    BackgroundTransparency = 1
                }):Play();
                return;
            end;
        end);
    end;
    local v462 = false;
    if v443 ~= v444 then
        v462 = true;
        v461(v442.InGameUI.Top.PlayersLeftVs.Teammates, v444);
        l_SoundService_0.Game.Local.Notifications.TeammateDie:Play();
    else
        l_TweenService_0:Create(v442.InGameUI.Top.PlayersLeftVs.Teammates.Effect, TweenInfo.new(0.001, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 1
        }):Play();
    end;
    if v445 ~= v446 then
        v462 = true;
        v461(v442.InGameUI.Top.PlayersLeftVs.Enemies, v446);
        l_SoundService_0.Game.Local.Notifications.EnemyDie:Play();
    else
        l_TweenService_0:Create(v442.InGameUI.Top.PlayersLeftVs.Enemies.Effect, TweenInfo.new(0.001, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
            BackgroundTransparency = 1
        }):Play();
    end;
    if not v462 then
        return;
    else
        local l_LastOneStanding_0 = v442.InGameUI.Top.PlayersLeftVs.Vs.LastOneStanding;
        l_LastOneStanding_0.Visible = v447;
        if v447 then
            task.defer(function() --[[ Line: 2266 ]]
                -- upvalues: l_v441_0 (copy), v441 (ref), v447 (ref), l_RunService_0 (ref), l_LastOneStanding_0 (copy)
                local v464 = 0;
                while l_v441_0 == v441 and v447 do
                    v464 = v464 + l_RunService_0.RenderStepped:Wait();
                    l_LastOneStanding_0.mText.TextColor3 = Color3.fromRGB(244, 199, 18):Lerp(Color3.fromRGB(244, 68, 14), math.sin(v464 * 12) / 2 + 0.5);
                end;
            end);
        end;
        l_TweenService_0:Create(v442.InGameUI.Top.PlayersLeftVs, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            GroupTransparency = 0
        }):Play();
        v442.InGameUI.Top.PlayersLeftVs.UIScale.Scale = 2;
        l_TweenService_0:Create(v442.InGameUI.Top.PlayersLeftVs.UIScale, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        task.wait(2);
        if l_v441_0 ~= v441 then
            return;
        else
            l_TweenService_0:Create(v442.InGameUI.Top.PlayersLeftVs, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                GroupTransparency = 1
            }):Play();
            task.wait(1);
            v447 = false;
            return;
        end;
    end;
end;
v0.ToggleXPBoostTimer = function(v465, v466, v467) --[[ Line: 2293 ]] --[[ Name: ToggleXPBoostTimer ]]
    -- upvalues: v21 (copy), v38 (copy), l_RunService_0 (copy)
    if v465.CurXPBoostTimerThread then
        if not v467 then
            task.cancel(v465.CurXPBoostTimerThread);
        end;
        v465.CurXPBoostTimerThread = nil;
    end;
    v465.LobbyUI.TopInfo.Level.DoubleXP.Visible = v466;
    v465.LobbyUI.TopInfo.Level.LevelInfo.ProgressBar.XPBoostGradient.Enabled = v466;
    if not v466 then
        return;
    else
        v465.CurXPBoostTimerThread = task.defer(function() --[[ Line: 2308 ]]
            -- upvalues: v21 (ref), v38 (ref), v465 (copy), l_RunService_0 (ref)
            local l_UNIXTimeUntil_0 = v21.Data.XPBoost.UNIXTimeUntil;
            local v469 = l_UNIXTimeUntil_0 - os.time();
            if v469 > 0 then
                local v470 = 0;
                while v469 > 0 do
                    v469 = v469 - 1;
                    if v21.Data.XPBoost.UNIXTimeUntil ~= l_UNIXTimeUntil_0 then
                        l_UNIXTimeUntil_0 = v21.Data.XPBoost.UNIXTimeUntil;
                        v469 = l_UNIXTimeUntil_0 - os.time();
                    end;
                    local v471 = math.floor(v469 / 86400);
                    local v472 = math.floor(math.fmod(v469, 86400) / 3600);
                    local v473 = math.floor(math.fmod(v469, 3600) / 60);
                    local v474 = math.floor((math.fmod(v469, 60)));
                    if v471 > 0 then
                        v38(v465.LobbyUI.TopInfo.Level.DoubleXP.Timer.mText, string.format("%02d:%02d:%02d:%02d", v471, v472, v473, v474));
                    else
                        v38(v465.LobbyUI.TopInfo.Level.DoubleXP.Timer.mText, string.format("%02d:%02d:%02d", v472, v473, v474));
                    end;
                    repeat
                        v470 = v470 + l_RunService_0.Heartbeat:Wait();
                    until v470 >= 1;
                    v470 = v470 - 1;
                end;
                v465:ToggleXPBoostTimer(false, true);
            end;
        end);
        return;
    end;
end;
v0.ToggleChallengeTimer = function(v475, v476) --[[ Line: 2343 ]] --[[ Name: ToggleChallengeTimer ]]
    -- upvalues: v21 (copy), v38 (copy), l_RunService_0 (copy), l_ReplicatedStorage_0 (copy)
    if v475.CurChallengeTimerThread then
        task.cancel(v475.CurChallengeTimerThread);
        v475.CurChallengeTimerThread = nil;
    end;
    if not v476 then
        return;
    else
        local l_Challenges_0 = v475.LobbyUI.LeftSideInfo.Challenges;
        local l_Challenges_1 = v475.MenuUI.LeftSideInfo.Challenges;
        v475.CurChallengeTimerThread = task.defer(function() --[[ Line: 2354 ]]
            -- upvalues: v21 (ref), v475 (copy), v38 (ref), l_Challenges_0 (copy), l_Challenges_1 (copy), l_RunService_0 (ref), l_ReplicatedStorage_0 (ref)
            local v479 = v21.Data.CurrentChallenges.UNIXTimeAssigned + 86400 - os.time();
            if v479 > 0 then
                local v480 = 0;
                while v479 > 0 do
                    v479 = v479 - 1;
                    local v481 = math.floor(math.fmod(v479, 86400) / 3600);
                    local v482 = math.floor(math.fmod(v479, 3600) / 60);
                    local v483 = math.floor((math.fmod(v479, 60)));
                    if v475.LobbyUI.Enabled then
                        v38(l_Challenges_0.TopText.Timer.mText, string.format("%02d:%02d:%02d", v481, v482, v483));
                    end;
                    if l_Challenges_1.Visible then
                        v38(l_Challenges_1.TopText.Timer.mText, string.format("%02d:%02d:%02d", v481, v482, v483));
                    end;
                    repeat
                        v480 = v480 + l_RunService_0.Heartbeat:Wait();
                    until v480 >= 1;
                    v480 = v480 - 1;
                end;
            end;
            if v479 <= 0 then
                l_ReplicatedStorage_0.Remotes.PlayerData.Challenges.TimerExceeded:FireServer();
            end;
        end);
        return;
    end;
end;
v0.UpdateUIChallengeProgress = function(_, v485, v486) --[[ Line: 2385 ]] --[[ Name: UpdateUIChallengeProgress ]]
    -- upvalues: l_TweenService_0 (copy)
    local v487 = v486.Progress >= v486.Max;
    v485.Progress.Text = v487 and "COMPLETED" or string.format("%d / %d", v486.Progress, v486.Max);
    v485.Coins.Visible = not v487;
    v485.CheckIcon.Visible = v487;
    local v488 = TweenInfo.new(2, Enum.EasingStyle.Circular, Enum.EasingDirection.Out);
    l_TweenService_0:Create(v485.ProgressBar.Bar, v488, {
        Size = UDim2.fromScale(v486.Progress / v486.Max, 1), 
        BackgroundColor3 = v487 and Color3.fromRGB(85, 221, 78) or Color3.fromRGB(235, 237, 244)
    }):Play();
    l_TweenService_0:Create(v485, v488, {
        GroupTransparency = v487 and 0.45 or 0
    }):Play();
    l_TweenService_0:Create(v485.Progress, v488, {
        TextColor3 = v487 and Color3.fromRGB(85, 221, 78) or Color3.fromRGB(235, 237, 244)
    }):Play();
end;
v0.NewChallenges = function(v489, v490) --[[ Line: 2406 ]] --[[ Name: NewChallenges ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v38 (copy)
    local v491 = false;
    local v492 = {};
    local function v497(v493, v494) --[[ Line: 2409 ]]
        -- upvalues: v492 (copy)
        for _, v496 in pairs(v493:GetChildren()) do
            if v496:IsA("CanvasGroup") and (not v494 or not table.find(v492, v496)) then
                v496:Destroy();
            end;
        end;
    end;
    local l_Container_0 = v489.LobbyUI.LeftSideInfo.Challenges.Container;
    local l_Container_1 = v489.MenuUI.LeftSideInfo.Challenges.Container;
    if v490 then
        for v500, v501 in pairs(v490.Challenges) do
            if v501.IsBonus then
                v491 = true;
            end;
            local l_FirstChild_0 = v489.LobbyUI.LeftSideInfo.Challenges.Container:FindFirstChild(v501.ChallengeName);
            if not l_FirstChild_0 then
                l_FirstChild_0 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Challenge:Clone();
                l_FirstChild_0.ChallengeName.Text = string.upper(v501.ChallengeName);
                l_FirstChild_0.LayoutOrder = v500;
                l_FirstChild_0.Coins.Amount.Text = tostring(v501.CurrencyReward);
                l_FirstChild_0.Name = v501.ChallengeName;
                l_FirstChild_0.Parent = l_Container_0;
            end;
            local v503 = l_FirstChild_0:Clone();
            v503.Parent = l_Container_1;
            table.insert(v492, l_FirstChild_0);
            table.insert(v492, v503);
            v489:UpdateUIChallengeProgress(l_FirstChild_0, v501);
            v489:UpdateUIChallengeProgress(v503, v501);
        end;
        v497(l_Container_0, true);
        v497(l_Container_1, true);
    else
        v497(l_Container_0, false);
        v497(l_Container_1, false);
    end;
    v38(v489.LobbyUI.LeftSideInfo.Challenges.TopText.Text.mText, v491 and "BONUS CHALLENGES" or "DAILY CHALLENGES");
end;
local v504 = {};
local function v507(v505, v506) --[[ Line: 2457 ]] --[[ Name: onCreateCancelAcceptOrCancelDeleteModal ]]
    -- upvalues: v0 (copy)
    v0:InitializeButton(v506.Holder.ButtonHolder.Accept, function() --[[ Line: 2458 ]]
        -- upvalues: v505 (copy)
        v505(true);
    end, false);
    v0:InitializeButton(v506.Holder.ButtonHolder.Cancel, function() --[[ Line: 2462 ]]
        -- upvalues: v505 (copy)
        v505(false);
    end, false);
end;
local v552 = {
    OK = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_OK, 
        onCreate = function(v508, v509) --[[ Line: 2470 ]] --[[ Name: onCreate ]]
            -- upvalues: v0 (copy)
            v0:InitializeButton(v509.Holder.ButtonHolder.OK, function() --[[ Line: 2471 ]]
                -- upvalues: v508 (copy)
                v508(true);
            end, false);
        end
    }, 
    COPY = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_COPY, 
        onCreate = function(v510, v511) --[[ Line: 2479 ]] --[[ Name: onCreate ]]
            -- upvalues: v0 (copy)
            local l_Description_0 = v511.Holder.Description;
            local l_Text_0 = v511.Holder.Description.Text;
            l_Description_0:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 2483 ]]
                -- upvalues: l_Description_0 (copy), l_Text_0 (copy)
                if l_Description_0.Text == l_Text_0 then
                    return;
                else
                    l_Description_0.Text = l_Text_0;
                    return;
                end;
            end);
            v0:InitializeButton(v511.Holder.ButtonHolder.OK, function() --[[ Line: 2491 ]]
                -- upvalues: v510 (copy)
                v510(true);
            end, false);
        end
    }, 
    PURCHASE_SUCCESSFUL = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_PURCHASE_SUCCESS, 
        cantStack = true, 
        onCreate = function(v514, v515) --[[ Line: 2500 ]] --[[ Name: onCreate ]]
            -- upvalues: v0 (copy)
            v0:InitializeButton(v515.Holder.ButtonHolder.Close, function() --[[ Line: 2501 ]]
                -- upvalues: v514 (copy)
                v514(false);
            end, false);
            v0:InitializeButton(v515.Holder.ButtonHolder.View, function() --[[ Line: 2505 ]]
                -- upvalues: v514 (copy)
                v514(true);
            end, false);
        end
    }, 
    UPGRADE_ODDS = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_UPGRADE_ODDS, 
        onCreate = function(v516, v517, v518) --[[ Line: 2513 ]] --[[ Name: onCreate ]]
            -- upvalues: v0 (copy), v22 (copy), v38 (copy)
            for v519, v520 in pairs(v518.ModalSpecific.Upgrade_Odds) do
                local v521 = nil;
                if typeof(v519) == "string" then
                    v521 = v0:CreateSkinPreviewFrame(v22.Skins[v519]);
                else
                    local v522 = {};
                    for v523, _ in pairs(v519) do
                        table.insert(v522, v523);
                    end;
                    v521 = v0:CreateGroupedSkinPreviewFrame(v22.Skins[v522[1]].Rarity, v522);
                end;
                v38(v521.Info.Chance.mText, string.format("%.2f%%", v520 / v518.ModalSpecific.Upgrade_TotalWeight * 100));
                v521.Info.Chance.Visible = true;
                v521.Parent = v517.Holder.OddsContents;
            end;
            v0:InitializeButton(v517.Holder.ButtonHolder.Cancel, function() --[[ Line: 2533 ]]
                -- upvalues: v516 (copy)
                v516(false);
            end, false);
        end
    }, 
    CANCEL_ACCEPT = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_CANCELACCEPT, 
        onCreate = v507
    }, 
    CANCEL_DELETE = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_CANCELACCEPT, 
        onCreate = function(v525, v526) --[[ Line: 2546 ]] --[[ Name: onCreate ]]
            -- upvalues: v38 (copy), v507 (copy)
            v38(v526.Holder.ButtonHolder.Accept.mText, "DELETE");
            v526.Holder.ButtonHolder.Accept.UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), 
                ColorSequenceKeypoint.new(1, Color3.fromRGB(221, 221, 221))
            });
            v526.Holder.ButtonHolder.Accept.BackgroundColor3 = Color3.fromRGB(254, 60, 69);
            v526.Holder.ButtonHolder.Cancel.BackgroundColor3 = Color3.fromRGB(219, 221, 227);
            v507(v525, v526);
        end
    }, 
    GIFTPLAYER = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.Modal_GIFTPLAYER, 
        onCreate = function(v527, v528, v529) --[[ Line: 2561 ]] --[[ Name: onCreate ]]
            -- upvalues: v15 (copy), l_ReplicatedStorage_0 (copy), v0 (copy), v67 (copy), v21 (copy), l_Players_0 (copy), l_LocalPlayer_0 (copy)
            local l_ModalSpecific_0 = v529.ModalSpecific;
            local v531 = nil;
            local v532 = v15.new();
            local function v536(v533) --[[ Line: 2566 ]] --[[ Name: addPlayer ]]
                -- upvalues: v528 (copy), l_ReplicatedStorage_0 (ref), v0 (ref), v531 (ref)
                local l_v533_Attribute_0 = v533:GetAttribute("PaidItemsRestricted");
                if l_v533_Attribute_0 or l_v533_Attribute_0 == nil then
                    return;
                elseif v528.Holder.Give.Contents:FindFirstChild(v533.UserId) then
                    return;
                else
                    local v535 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Player_Gift:Clone();
                    v535.Name = tostring(v533.UserId);
                    v535.DisplayName.Text = string.upper(v533.DisplayName) .. (v533.HasVerifiedBadge and utf8.char(57344) or "");
                    v535.Username.Text = "@" .. string.upper(v533.Name);
                    v535.PlayerIcon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=180&h=180"):format(v533.CharacterAppearanceId);
                    v535.Parent = v528.Holder.Give.Contents;
                    v0:InitializeButton(v535.Buttons.Gift, function() --[[ Line: 2584 ]]
                        -- upvalues: v531 (ref), v533 (copy), v528 (ref), v535 (copy)
                        if v531 then
                            return;
                        else
                            v531 = v533;
                            v528.Holder.Give.Visible = false;
                            v528.Holder.Confirm.PlayerIcon.Image = v535.PlayerIcon.Image;
                            v528.Holder.Confirm.DisplayName.Text = v535.DisplayName.Text;
                            v528.Holder.Confirm.Username.Text = v535.Username.Text;
                            v528.Holder.BottomHolder.ButtonHolder.Cancel.Visible = false;
                            v528.Holder.BottomHolder.ButtonHolder.Back.Visible = true;
                            v528.Holder.BottomHolder.ButtonHolder.Buy.Visible = true;
                            v528.Holder.Confirm.Visible = true;
                            return;
                        end;
                    end, false);
                    return v535;
                end;
            end;
            v528.Holder.Confirm.GiftIcon.Image = l_ModalSpecific_0.Icon;
            v528.Holder.Confirm.GiftPrice.Text = utf8.char(57346) .. v67(l_ModalSpecific_0.Price);
            v528.Holder.Confirm.GiftName.Text = l_ModalSpecific_0.Name;
            v528.Holder.Give.Given.Text = string.format("GIFTS GIVEN: %d", v21.Data.GiftsGiven or 0);
            local l_l_Players_0_Players_0 = l_Players_0:GetPlayers();
            v532:GiveTask(l_Players_0.PlayerAdded:Connect(function(v538) --[[ Line: 2613 ]]
                -- upvalues: v536 (copy)
                local v539 = v536(v538);
                if v539 then
                    v539.LayoutOrder = 256;
                end;
            end));
            v532:GiveTask(l_Players_0.PlayerRemoving:Connect(function(v540) --[[ Line: 2617 ]]
                -- upvalues: v528 (copy)
                local l_FirstChild_1 = v528.Holder.Give.Contents:FindFirstChild(v540.UserId);
                if l_FirstChild_1 then
                    l_FirstChild_1:Destroy();
                end;
            end));
            table.sort(l_l_Players_0_Players_0, function(v542, v543) --[[ Line: 2624 ]]
                return v542.Name < v543.Name;
            end);
            for v544, v545 in pairs(l_l_Players_0_Players_0) do
                if v545 ~= l_LocalPlayer_0 then
                    local v546 = v536(v545);
                    if v546 then
                        v546.LayoutOrder = v544;
                    end;
                end;
            end;
            v0:InitializeButton(v528.Holder.BottomHolder.ButtonHolder.Back, function() --[[ Line: 2634 ]]
                -- upvalues: v531 (ref), v528 (copy)
                v531 = nil;
                v528.Holder.BottomHolder.ButtonHolder.Back.Visible = false;
                v528.Holder.BottomHolder.ButtonHolder.Buy.Visible = false;
                v528.Holder.BottomHolder.ButtonHolder.Cancel.Visible = true;
                v528.Holder.Confirm.Visible = false;
                v528.Holder.Give.Visible = true;
            end, false);
            v0:InitializeButton(v528.Holder.BottomHolder.ButtonHolder.Cancel, function() --[[ Line: 2645 ]]
                -- upvalues: v532 (copy), v527 (copy)
                v532:CleanUp();
                v527(false);
            end, false);
            v0:InitializeButton(v528.Holder.BottomHolder.ButtonHolder.Buy, function() --[[ Line: 2650 ]]
                -- upvalues: v532 (copy), v527 (copy), v531 (ref)
                v532:CleanUp();
                v527(v531);
            end, false);
        end
    }, 
    TUTORIAL = {
        UI = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Modal.MODAL_TUTORIAL, 
        onCreate = function(v547, v548, _) --[[ Line: 2659 ]] --[[ Name: onCreate ]]
            -- upvalues: v38 (copy), v0 (copy)
            local l_Close_0 = v548.Holder.BottomHolder.ButtonHolder.Close;
            l_Close_0.BackgroundColor3 = Color3.fromRGB(91, 92, 94);
            l_Close_0.AutoButtonColor = false;
            task.defer(function() --[[ Line: 2665 ]]
                -- upvalues: v38 (ref), l_Close_0 (copy), v0 (ref), v547 (copy)
                for v551 = 3, 1, -1 do
                    v38(l_Close_0.mText, (("LOCK IN (%*)"):format((tostring(v551)))));
                    task.wait(1);
                end;
                v38(l_Close_0.mText, "LOCK IN");
                l_Close_0.BackgroundColor3 = Color3.fromRGB(219, 221, 227);
                l_Close_0.AutoButtonColor = true;
                v0:InitializeButton(l_Close_0, function() --[[ Line: 2675 ]]
                    -- upvalues: v547 (ref)
                    v547(true);
                end, false, 5);
            end);
        end
    }
};
local function v553(v554, v555, v556) --[[ Line: 2683 ]] --[[ Name: ShowModal ]]
    -- upvalues: v0 (copy), l_SoundService_0 (copy), v552 (copy), v504 (copy), v553 (copy), l_TweenService_0 (copy)
    local l_v0_1 = v0;
    l_v0_1.ModalsOpenCnt = l_v0_1.ModalsOpenCnt + 1;
    if not v555 then
        v555 = {};
    end;
    l_SoundService_0.Game.Local.Menu.UI.Popup:Play();
    l_v0_1 = v552[v554].UI:Clone();
    l_v0_1.Holder.AnchorPoint = Vector2.new(0.5, 0.6);
    if v555.Title then
        l_v0_1.Holder.Title.Text = v555.Title;
    end;
    local l_Description_1 = l_v0_1.Holder:FindFirstChild("Description");
    local l_Icon_0 = l_v0_1.Holder:FindFirstChild("Icon");
    if l_Description_1 and v555.Description then
        l_Description_1.Text = v555.Description or "";
    end;
    if l_Icon_0 and v555.Icon then
        l_Icon_0.Image = v555.Icon;
    end;
    local v560 = os.clock();
    local function v565(v561) --[[ Line: 2712 ]] --[[ Name: done_func ]]
        -- upvalues: v554 (copy), v560 (copy), l_v0_1 (copy), v0 (ref), v504 (ref), v552 (ref), v553 (ref), v556 (copy)
        if v554 == "CANCEL_DELETE" and os.clock() - v560 < 0.25 then
            return;
        else
            l_v0_1:Destroy();
            local l_v0_2 = v0;
            l_v0_2.ModalsOpenCnt = l_v0_2.ModalsOpenCnt - 1;
            v0:CheckMouseModal();
            v0:CheckMobileControlsShouldBeVisible();
            if v504[1] then
                local v563 = v504[1][1];
                if v552[v563].cantStack and v563 == v554 then
                    for v564 = #v504, 1, -1 do
                        if v504[v564][1] == v563 then
                            table.remove(v504, v564);
                        end;
                    end;
                end;
                if v504[1] then
                    l_v0_2 = v504[1];
                    table.remove(v504, 1);
                    task.defer(v553, table.unpack(l_v0_2));
                end;
            end;
            if v556 then
                v556(v561);
            end;
            return;
        end;
    end;
    v552[v554].onCreate(v565, l_v0_1, v555);
    l_v0_1.Parent = v0.MenuUI;
    l_TweenService_0:Create(l_v0_1.Holder, TweenInfo.new(0.35, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        AnchorPoint = Vector2.new(0.5, 0.5)
    }):Play();
    v0:CheckMouseModal();
    v0:CheckMobileControlsShouldBeVisible();
end;
v0.Modal = function(v566, ...) --[[ Line: 2759 ]] --[[ Name: Modal ]]
    -- upvalues: v553 (copy), v504 (copy)
    if v566.ModalsOpenCnt == 0 then
        v553(...);
        return;
    else
        table.insert(v504, {
            ...
        });
        return;
    end;
end;
local v567 = {
    [4] = 26, 
    [3] = 32, 
    [2] = 38, 
    [1] = 38
};
v0.ClearAllMatchNotifs = function(v568) --[[ Line: 2776 ]] --[[ Name: ClearAllMatchNotifs ]]
    for v569, v570 in v568.MatchNotifications do
        v568.MatchNotifications[v569] = nil;
        v570:Destroy();
    end;
end;
local function _() --[[ Line: 2784 ]] --[[ Name: setProperFrameHolderSizeForMatchNotifs ]]

end;
v0.MatchNotif = function(v572, v573, v574, v575, v576) --[[ Line: 2797 ]] --[[ Name: MatchNotif ]]
    -- upvalues: v21 (copy), l_TweenService_0 (copy), v567 (copy), l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy)
    local v577 = nil;
    if #v574 == 0 and #v575 == 0 then
        v577 = v572.MatchNotifications[v573];
        v572.MatchNotifications[v573] = nil;
        if v577 then
            if v21.Cache.InShootingRange then
                v577:Destroy();
            else
                v577:SetAttribute("Destroying", true);
                v577.Join.Visible = false;
                l_TweenService_0:Create(v577.UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.In), {
                    Scale = 0
                }):Play();
                task.delay(0.3, function() --[[ Line: 2814 ]]
                    -- upvalues: v577 (ref)
                    v577:Destroy();
                end);
            end;
        end;
    else
        v577 = v572.MatchNotifications[v573];
        local v578 = false;
        local l_Value_0 = v573.Configuration.MinPlayersEach.Value;
        if not v577 then
            local v580 = v567[l_Value_0] or 26;
            local v581 = l_ReplicatedStorage_0.Assets.UI._Templates.Lobby.MatchNotification:Clone();
            v581.Name = v573.Name;
            v581.Title.Text = ("DUEL (%*v%*)"):format(l_Value_0, l_Value_0);
            local l_PlayerA_0 = v581.Players.PlayerA;
            local l_PlayerB_0 = v581.Players.PlayerB;
            if v572.MatchNotifsHidden then
                v581.Visible = false;
            end;
            for v584 = 1, l_Value_0 do
                local function _(v585) --[[ Line: 2837 ]] --[[ Name: cl ]]
                    -- upvalues: v580 (copy), v584 (copy)
                    local v586 = v585:Clone();
                    v586.Size = UDim2.fromOffset(v580, v580);
                    v586.Name = v585.Name .. tostring(v584);
                    v586.Image = "";
                    v586.Visible = true;
                    v586.Parent = v585.Parent;
                end;
                local v588 = l_PlayerA_0:Clone();
                v588.Size = UDim2.fromOffset(v580, v580);
                v588.Name = l_PlayerA_0.Name .. tostring(v584);
                v588.Image = "";
                v588.Visible = true;
                v588.Parent = l_PlayerA_0.Parent;
                v588 = l_PlayerB_0:Clone();
                v588.Size = UDim2.fromOffset(v580, v580);
                v588.Name = l_PlayerB_0.Name .. tostring(v584);
                v588.Image = "";
                v588.Visible = true;
                v588.Parent = l_PlayerB_0.Parent;
            end;
            l_PlayerA_0:Destroy();
            l_PlayerB_0:Destroy();
            if v576 then
                v581.Join.Visible = false;
            end;
            v577 = v581;
            v578 = true;
        end;
        for v589 = 1, l_Value_0 do
            local v590 = v577.Players[("PlayerA%*"):format(v589)];
            local v591 = v577.Players[("PlayerB%*"):format(v589)];
            local function _(v592, v593) --[[ Line: 2866 ]] --[[ Name: check ]]
                v592.Image = v593 and ("rbxthumb://type=AvatarHeadShot&id=%*&w=100&h=100"):format(v593.CharacterAppearanceId) or "";
            end;
            local v595 = v574[v589];
            v590.Image = v595 and ("rbxthumb://type=AvatarHeadShot&id=%*&w=100&h=100"):format(v595.CharacterAppearanceId) or "";
            v595 = v575[v589];
            v591.Image = v595 and ("rbxthumb://type=AvatarHeadShot&id=%*&w=100&h=100"):format(v595.CharacterAppearanceId) or "";
        end;
        v577.Amount.Text = tostring(#v574 + #v575) .. "/" .. tostring(l_Value_0 * 2);
        v572:InitializeButton(v577.Join, function() --[[ Line: 2876 ]]
            -- upvalues: l_LocalPlayer_0 (ref), v573 (copy)
            local l_Character_1 = l_LocalPlayer_0.Character;
            if l_Character_1 then
                local l_Humanoid_1 = l_Character_1:FindFirstChild("Humanoid");
                local l_HumanoidRootPart_0 = l_Character_1:FindFirstChild("HumanoidRootPart");
                if l_Humanoid_1 and l_Humanoid_1.Health > 0 and l_HumanoidRootPart_0 then
                    l_Character_1:PivotTo(v573.Scriptables.TeleportCF.CFrame);
                end;
            end;
        end, true);
        if v578 then
            v577.Name = v573.Name;
            if not v21.Cache.InShootingRange then
                v577.UIScale.Scale = 0;
                l_TweenService_0:Create(v577.UIScale, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
            end;
            v577.Parent = v572.LobbyUI.RightSideInfo.ScrollingFrame;
            v572.MatchNotifications[v573] = v577;
        end;
    end;
end;
v0.UpdateResolution = function(v599) --[[ Line: 2906 ]] --[[ Name: UpdateResolution ]]
    -- upvalues: v17 (copy)
    local v600 = workspace.CurrentCamera.ViewportSize.Y / 767 * (v17.Settings.UIScale or 1);
    v599.MainUI._RESOLUTION.Scale = v600;
    v599.InGameUI._RESOLUTION.Scale = v600;
    v599.MapVoteUI._RESOLUTION.Scale = v600;
    v599.LobbyUI._RESOLUTION.Scale = v600;
    v599.MenuUI._RESOLUTION.Scale = v600;
    v599.LoadingUI._RESOLUTION.Scale = v600;
end;
local v601 = 0;
local v602 = nil;
local v603 = 0;
local function v610(v604, v605) --[[ Line: 2927 ]] --[[ Name: lowHealthEffect ]]
    -- upvalues: v602 (ref), l_SoundService_0 (copy), l_TweenService_0 (copy), v603 (ref)
    if v602 then
        v602:Cancel();
        v602 = nil;
    end;
    if v604 then
        if not v605 then
            l_SoundService_0.Game.Local.TakingDamage.LowHealthStinger:Play();
        end;
        l_SoundService_0.Game.Local.TakingDamage.LowHealth.Volume = 1;
        if not l_SoundService_0.Game.Local.TakingDamage.LowHealth.IsPlaying then
            l_SoundService_0.Game.Local.TakingDamage.LowHealth:Play();
        end;
        if workspace.CurrentCamera:FindFirstChild("LowHealthCC") then
            return;
        else
            local l_ColorCorrectionEffect_0 = Instance.new("ColorCorrectionEffect");
            l_ColorCorrectionEffect_0.Name = "LowHealthCC";
            l_ColorCorrectionEffect_0.Parent = workspace.CurrentCamera;
            l_TweenService_0:Create(l_ColorCorrectionEffect_0, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Brightness = -0.02, 
                Contrast = 0.03, 
                Saturation = -0.1, 
                TintColor = Color3.fromRGB(255, 216, 216)
            }):Play();
            return;
        end;
    else
        v603 = v603 + 1;
        local l_v603_0 = v603;
        v602 = l_TweenService_0:Create(l_SoundService_0.Game.Local.TakingDamage.LowHealth, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            Volume = 0
        });
        v602:Play();
        task.delay(0.5, function() --[[ Line: 2965 ]]
            -- upvalues: l_v603_0 (copy), v603 (ref), v602 (ref), l_SoundService_0 (ref)
            if l_v603_0 ~= v603 or v602 == nil then
                return;
            else
                l_SoundService_0.Game.Local.TakingDamage.LowHealth:Stop();
                return;
            end;
        end);
        for _, v609 in pairs(workspace.CurrentCamera:GetChildren()) do
            if v609.Name == "LowHealthCC" then
                v609.Name = "removing";
                l_TweenService_0:Create(v609, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Brightness = 0, 
                    TintColor = Color3.fromRGB(255, 255, 255), 
                    Saturation = 0, 
                    Contrast = 0
                }):Play();
                task.delay(0.45, function() --[[ Line: 2981 ]]
                    -- upvalues: v609 (copy)
                    if v609 and v609.Parent then
                        v609:Destroy();
                    end;
                end);
            end;
        end;
        return;
    end;
end;
v0.Hurt = function(v611, v612, v613) --[[ Line: 2989 ]] --[[ Name: Hurt ]]
    -- upvalues: v601 (ref), l_SoundService_0 (copy), l_TweenService_0 (copy), v610 (copy)
    local v614 = v612 <= 0;
    v601 = v601 + 1;
    local l_v601_0 = v601;
    if not v613 then
        l_SoundService_0.Game.Local.TakingDamage.TakeDamage:Play();
        if v614 then
            l_SoundService_0.Game.Local.TakingDamage.DeathBlow:Play();
            task.delay(0.05, function() --[[ Line: 2999 ]]
                -- upvalues: l_SoundService_0 (ref)
                l_SoundService_0.Game.Local.TakingDamage.Death:Play();
            end);
        end;
        task.spawn(function() --[[ Line: 3004 ]]
            -- upvalues: l_TweenService_0 (ref), v614 (copy), v611 (copy), l_v601_0 (copy), v601 (ref)
            local l_ColorCorrectionEffect_1 = Instance.new("ColorCorrectionEffect");
            l_ColorCorrectionEffect_1.Name = "HurtCC";
            l_ColorCorrectionEffect_1.Parent = workspace.CurrentCamera;
            local v617 = TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            local v618 = TweenInfo.new(0.45, Enum.EasingStyle.Linear, Enum.EasingDirection.In);
            l_TweenService_0:Create(l_ColorCorrectionEffect_1, v617, {
                Brightness = v614 and -0.1 or -0.02, 
                Contrast = v614 and 0.2 or 0.03, 
                Saturation = v614 and -1 or -0.1, 
                TintColor = v614 and Color3.fromRGB(255, 147, 147) or Color3.fromRGB(255, 216, 216)
            }):Play();
            l_TweenService_0:Create(v611.InGameUI.Overlays.Hurt, v617, {
                ImageTransparency = v614 and 0 or 0.25
            }):Play();
            task.wait(0.2);
            l_TweenService_0:Create(l_ColorCorrectionEffect_1, v618, {
                Brightness = 0, 
                Contrast = 0, 
                Saturation = 0, 
                TintColor = Color3.fromRGB(255, 255, 255)
            }):Play();
            task.delay(0.45, function() --[[ Line: 3037 ]]
                -- upvalues: l_ColorCorrectionEffect_1 (copy)
                l_ColorCorrectionEffect_1:Destroy();
            end);
            if l_v601_0 ~= v601 then
                return;
            else
                l_TweenService_0:Create(v611.InGameUI.Overlays.Hurt, v618, {
                    ImageTransparency = 1
                }):Play();
                return;
            end;
        end);
    end;
    if not v614 and v612 < 35 then
        v610(true, v613);
        return;
    else
        v610(false, v613);
        return;
    end;
end;
v0.HurtCheck = function(_, v620) --[[ Line: 3059 ]] --[[ Name: HurtCheck ]]
    -- upvalues: v610 (copy)
    if v620 > 35 or v620 <= 0 then
        v610(false, false);
    end;
end;
v0.AddKillfeed = function(v621, v622, v623, v624, v625, v626, v627) --[[ Line: 3065 ]] --[[ Name: AddKillfeed ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_TextService_0 (copy), v61 (copy), v22 (copy), l_RunService_0 (copy), v24 (copy), l_TweenService_0 (copy)
    local v628 = l_ReplicatedStorage_0.Assets.UI._Templates.KillFeed.KillfeedObject:Clone();
    if v626 then
        local l_BackgroundColor3_0 = v628.Assailant.BackgroundColor3;
        local l_BackgroundColor3_1 = v628.Victim.BackgroundColor3;
        v628.Assailant.BackgroundColor3 = l_BackgroundColor3_1;
        v628.Victim.BackgroundColor3 = l_BackgroundColor3_0;
    end;
    v628.Assailant.Text = string.upper(v622);
    v628.Victim.Text = string.upper(v623);
    local l_l_TextService_0_TextSize_0 = l_TextService_0:GetTextSize(string.upper(v622), v628.Assailant.TextSize, v628.Assailant.Font, v61(v628.Assailant.Size));
    local l_l_TextService_0_TextSize_1 = l_TextService_0:GetTextSize(string.upper(v623), v628.Victim.TextSize, v628.Victim.Font, v61(v628.Victim.Size));
    v628.Assailant.Size = UDim2.new(0, l_l_TextService_0_TextSize_0.X + 8, 0, l_l_TextService_0_TextSize_0.Y + 2);
    v628.Victim.Size = UDim2.new(0, l_l_TextService_0_TextSize_1.X + 8, 0, l_l_TextService_0_TextSize_1.Y + 2);
    v628.WeaponIcon.Icon.Image = v624;
    v628.WeaponIcon.IconBG.Image = v624;
    v628.WeaponIcon.UIGradient.Color = v22.RaritiesConfig[v22.Rarities[v627]].UIBtn_ColorGradient;
    if v625 then
        for _, v634 in pairs(v625) do
            v628[v634].Visible = true;
        end;
    end;
    v628.UIGradient.Transparency = NumberSequence.new(1);
    v628.Parent = v621.InGameUI.MidLeft.Killfeed;
    task.defer(function() --[[ Line: 3109 ]]
        -- upvalues: l_RunService_0 (ref), v24 (ref), v628 (copy), l_TweenService_0 (ref)
        local _ = l_RunService_0.RenderStepped:Wait();
        v24(v628.UIGradient, 0.45, 0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        task.wait(3.9);
        l_TweenService_0:Create(v628, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            GroupTransparency = 1
        }):Play();
        task.wait(0.65);
        v628:Destroy();
    end);
end;
v0.VoteMap = function(v636, v637) --[[ Line: 3123 ]] --[[ Name: VoteMap ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy)
    l_ReplicatedStorage_0.Remotes.Match.MapVoting.VoteMap:FireServer(v637, v636.CurMapVoteId);
    v636:PlayerVotedMap(l_LocalPlayer_0, v637);
end;
local v638 = v15.new();
v0.DoLoadingUI = function(v639, v640, v641) --[[ Line: 3130 ]] --[[ Name: DoLoadingUI ]]
    -- upvalues: v638 (copy), l_TweenService_0 (copy), v39 (copy)
    v638:CleanUp();
    if v641 == "map" then
        return;
    else
        local l_Loading_0 = v639.LoadingUI.Loading;
        local l_GameLoading_0 = l_Loading_0.GameLoading;
        local l_MapLoading_0 = l_Loading_0.MapLoading;
        local v645 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.In);
        l_GameLoading_0.Visible = v641 == "teleport";
        l_MapLoading_0.Visible = false;
        l_GameLoading_0.BackgroundTransparency = 1;
        l_GameLoading_0.BackgroundTransparency = v640 and 1 or 0;
        l_GameLoading_0.Holder.Logo.ImageTransparency = v640 and 1 or 0;
        l_TweenService_0:Create(l_GameLoading_0, v645, {
            BackgroundTransparency = v640 and 0 or 1
        }):Play();
        l_TweenService_0:Create(l_GameLoading_0.Holder.Logo, v645, {
            ImageTransparency = v640 and 0 or 1
        }):Play();
        if v640 then
            v638:GiveTask(v39({
                l_GameLoading_0.Holder.LoadingHolder.LoadingIcon
            }));
            v638:GiveTask(task.spawn(function() --[[ Line: 3154 ]]
                -- upvalues: l_GameLoading_0 (copy)
                while true do
                    for v646 = 1, 3 do
                        l_GameLoading_0.Holder.LoadingHolder.mText.Text = ("LOADING%*"):format((string.rep(".", v646)));
                        task.wait(0.36);
                    end;
                end;
            end));
            l_Loading_0.Visible = true;
            return;
        else
            v638:GiveTask(task.delay(1, function() --[[ Line: 3166 ]]
                -- upvalues: l_Loading_0 (copy)
                l_Loading_0.Visible = false;
            end));
            return;
        end;
    end;
end;
v0.UpdatePlayerIngameUI_Viewport = function(_, v648, v649) --[[ Line: 3172 ]] --[[ Name: UpdatePlayerIngameUI_Viewport ]]
    -- upvalues: l_TweenService_0 (copy)
    if v649 == "dead/online" then
        l_TweenService_0:Create(v648, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Ambient = Color3.fromRGB(0, 0, 0), 
            ImageColor3 = Color3.fromRGB(91, 91, 91)
        }):Play();
        return;
    elseif v649 == "offline" then
        v648.Platform.Text = utf8.char(10060);
        l_TweenService_0:Create(v648, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            ImageTransparency = 0.35, 
            ImageColor3 = Color3.fromRGB(0, 0, 0)
        }):Play();
        return;
    else
        if v649 == "alive/online" then
            l_TweenService_0:Create(v648, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Ambient = Color3.fromRGB(195, 195, 195), 
                ImageColor3 = Color3.fromRGB(255, 255, 255)
            }):Play();
        end;
        return;
    end;
end;
v0.UpdatePlayerIngameUI = function(v650, v651, v652) --[[ Line: 3184 ]] --[[ Name: UpdatePlayerIngameUI ]]
    local v653 = v650.InGameUI.Top.TopInfo.MyTeam:FindFirstChild((tostring(v651))) or v650.InGameUI.Top.TopInfo.EnemyTeam:FindFirstChild((tostring(v651)));
    local v654 = v650.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam:FindFirstChild((tostring(v651))) or v650.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam:FindFirstChild((tostring(v651)));
    if v653 then
        v650:UpdatePlayerIngameUI_Viewport(v653, v652);
    end;
    if v654 then
        v650:UpdatePlayerIngameUI_Viewport(v654, v652);
    end;
end;
v0.UpdatePlayerPing = function(v655, v656, v657) --[[ Line: 3197 ]] --[[ Name: UpdatePlayerPing ]]
    -- upvalues: v182 (copy)
    local l_FirstChild_2 = v655.MenuUI.IngameLeaderboard.LeaderboardHolder.Container:FindFirstChild((tostring(v656)));
    if not l_FirstChild_2 then
        return;
    else
        local v659 = v182[0];
        local v660 = -1;
        for v661, v662 in pairs(v182) do
            if v661 < v657 and v660 < v661 then
                v660 = v661;
                v659 = v662;
            end;
        end;
        l_FirstChild_2.Info.Ping.Holder:SetAttribute("p", v657);
        l_FirstChild_2.Info.Ping.Holder.Icon.Image = v659.icon;
        l_FirstChild_2.Info.Ping.Holder.UIStroke.Color = v659.col;
        return;
    end;
end;
v0.UpdateMatchLeaderboardPlayer = function(v663, v664, v665, v666, v667) --[[ Line: 3219 ]] --[[ Name: UpdateMatchLeaderboardPlayer ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    local l_FirstChild_3 = v663.MenuUI.IngameLeaderboard.LeaderboardHolder.Container:FindFirstChild((tostring(v664.UserId)));
    if not l_FirstChild_3 then
        return;
    elseif v665 == "set-dead" or v665 == "set-alive" then
        l_FirstChild_3.BackgroundTransparency = v665 == "set-dead" and 0.8 or 0.5;
        return;
    elseif v665 == "set-offline" then
        l_FirstChild_3:Destroy();
        return;
    elseif v665 == "kd" then
        l_FirstChild_3.Info.KD.Text = string.format("%d / %d", v666, v667);
        if v664 == l_LocalPlayer_0 then
            v663.MenuUI.IngameLeaderboard.LeaderboardHolder.MatchStats.Deaths.Text = string.gsub(v663.MenuUI.IngameLeaderboard.LeaderboardHolder.MatchStats.Deaths.Text, "%d+", (tostring(v667)));
        end;
        local v669 = {};
        table.insert(v669, {
            l_FirstChild_3, 
            v666 / v667
        });
        for _, v671 in pairs(v663.MenuUI.IngameLeaderboard.LeaderboardHolder.Container:GetChildren()) do
            if v671 ~= l_FirstChild_3 and v671:IsA("Frame") and v671:FindFirstChild("Info") then
                local v672 = {};
                string.gsub(v671.Info.KD.Text, "%d+", function(v673) --[[ Line: 3252 ]]
                    -- upvalues: v672 (copy)
                    table.insert(v672, (tonumber(v673)));
                    return v673;
                end);
                table.insert(v669, {
                    v671, 
                    v672[1] / v672[2]
                });
            end;
        end;
        table.sort(v669, function(v674, v675) --[[ Line: 3260 ]]
            return v674[2] > v675[2];
        end);
        for v676, v677 in ipairs(v669) do
            v677[1].LayoutOrder = v676;
        end;
        return;
    else
        if v665 == "ping" then

        end;
        return;
    end;
end;
v0.SetupMatchLeaderboard = function(v678, v679, v680, v681, v682) --[[ Line: 3272 ]] --[[ Name: SetupMatchLeaderboard ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v17 (copy), v19 (copy), l_LocalPlayer_0 (copy)
    local v683 = 0;
    local function v690(v684, v685, _, v687) --[[ Line: 3274 ]] --[[ Name: add ]]
        -- upvalues: v683 (ref), l_ReplicatedStorage_0 (ref), v678 (copy)
        v683 = v683 + 1;
        local v688 = l_ReplicatedStorage_0.Assets.UI._Templates.Leaderboard.Player:Clone();
        v688.Icon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=48&h=48"):format(v684.CharacterAppearanceId);
        v688.Info.Device.Text = v685;
        v688.Info.Username.Text = string.upper(v684.Name) .. (v684.HasVerifiedBadge and utf8.char(57344) or "");
        v688.BackgroundColor3 = v687;
        v688.Name = tostring(v684.UserId);
        v688.LayoutOrder = v683;
        local l_Holder_0 = v688.Info.Ping.Holder;
        l_Holder_0.MouseEnter:Connect(function() --[[ Line: 3288 ]]
            -- upvalues: v678 (ref), l_Holder_0 (copy)
            if v678.CurrentPingIconHovering == l_Holder_0 then
                return;
            else
                v678:PingHover(l_Holder_0);
                return;
            end;
        end);
        l_Holder_0.MouseLeave:Connect(function() --[[ Line: 3296 ]]
            -- upvalues: v678 (ref)
            v678.CurrentPingIconHovering = nil;
        end);
        v688.Parent = v678.MenuUI.IngameLeaderboard.LeaderboardHolder.Container;
    end;
    v678.MenuUI.IngameLeaderboard.LeaderboardHolder.Info.MapName.Text = string.upper(v681);
    v678.MenuUI.IngameLeaderboard.LeaderboardHolder.Info.Gamemode.Text = v682;
    for _, v692 in pairs(v678.MenuUI.IngameLeaderboard.LeaderboardHolder.MatchStats:GetChildren()) do
        if v692:IsA("TextLabel") then
            v692.Text = string.gsub(v692.Text, "%d+", function(v693) --[[ Line: 3309 ]]
                if v693 == "360" then
                    return v693;
                else
                    return "0";
                end;
            end);
        end;
    end;
    for _, v695 in pairs(v678.MenuUI.IngameLeaderboard.LeaderboardHolder.Container:GetChildren()) do
        if v695:IsA("Frame") then
            v695:Destroy();
        end;
    end;
    local v696 = v17.GetPlatform();
    local v697 = nil;
    for _, v699 in pairs(v19.Constants.PlatformEmojis) do
        if v699.name == v696 then
            v697 = v699.emoji;
            break;
        end;
    end;
    local function v704(v700, v701) --[[ Line: 3331 ]] --[[ Name: parse ]]
        -- upvalues: v690 (copy), v19 (ref), l_LocalPlayer_0 (ref)
        for _, v703 in pairs(v700) do
            if v703.pl then
                v690(v703.pl, v19.Constants.PlatformEmojis[buffer.readu8(v703.pt, 0)].emoji, v703.ab, v703.pl == l_LocalPlayer_0 and Color3.fromRGB(208, 208, 208) or v701);
            end;
        end;
    end;
    v704(v679, Color3.fromRGB(30, 223, 75));
    v704(v680, Color3.fromRGB(214, 71, 55));
end;
v0.UpdateHealthbar = function(v705, v706, v707) --[[ Line: 3342 ]] --[[ Name: UpdateHealthbar ]]
    -- upvalues: l_TweenService_0 (copy)
    local v708 = UDim2.fromScale(v706 / 100, 1);
    if v707 then
        v705.InGameUI.Bottom.HealthBar.Bar.Size = v708;
        v705.InGameUI.Bottom.HealthBar.DamageBar.Size = v708;
        return;
    else
        l_TweenService_0:Create(v705.InGameUI.Bottom.HealthBar.Bar, TweenInfo.new(0.1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = v708
        }):Play();
        l_TweenService_0:Create(v705.InGameUI.Bottom.HealthBar.DamageBar, TweenInfo.new(1.15, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
            Size = v708
        }):Play();
        return;
    end;
end;
v0.UpdateMatchPlayerStat = function(v709, v710, v711, v712) --[[ Line: 3355 ]] --[[ Name: UpdateMatchPlayerStat ]]
    local v713 = v709.InGameUI.Top.TopInfo.MyTeam:FindFirstChild((tostring(v710.UserId))) or v709.InGameUI.Top.TopInfo.EnemyTeam:FindFirstChild((tostring(v710.UserId)));
    if not v713 then
        return;
    else
        if v711 == "TotalKills" then
            v713.Kills.Visible = v712 > 0;
            v713.Kills.Text = tostring(v712);
        end;
        return;
    end;
end;
local v714 = v15.new();
v0.UpdateSpectateUI = function(v715, v716, v717) --[[ Line: 3370 ]] --[[ Name: UpdateSpectateUI ]]
    -- upvalues: v714 (copy), l_ContextActionService_0 (copy), l_UserInputService_0 (copy), l_ReplicatedStorage_0 (copy), v16 (copy), l_TweenService_0 (copy)
    local function v718() --[[ Line: 3371 ]] --[[ Name: get_name_text ]]
        -- upvalues: v716 (copy)
        if v716 == nil then
            return "";
        elseif typeof(v716) == "string" then
            return string.upper(v716);
        else
            return string.upper(v716.Name) .. (v716.HasVerifiedBadge and utf8.char(57344) or "");
        end;
    end;
    if v717 and v716 then
        v715.InGameUI.Spectate.SpectateHolder.Username.Text = v718();
        return;
    else
        v714:CleanUp();
        l_ContextActionService_0:UnbindAction("SpectateNext");
        l_ContextActionService_0:UnbindAction("SpectatePrevious");
        l_ContextActionService_0:UnbindAction("ToggleFreecam");
        if not v716 then
            v715.InGameUI.Spectate.Visible = false;
            v715:CheckMobileControlsShouldBeVisible();
            return;
        else
            local v719 = l_UserInputService_0.GamepadEnabled and "controller" or (not l_UserInputService_0.TouchEnabled or l_UserInputService_0.KeyboardEnabled) and "desktop" or "mobile";
            v715.InGameUI.Spectate.ControllerButton_Forward.Visible = v719 == "controller";
            v715.InGameUI.Spectate.ControllerButton_Backward.Visible = v719 == "controller";
            v715.InGameUI.Spectate.MobileButton_Forward.Visible = v719 == "mobile";
            v715.InGameUI.Spectate.MobileButton_Previous.Visible = v719 == "mobile";
            v715.InGameUI.Spectate.PCButton_Forward.Visible = v719 == "desktop";
            v715.InGameUI.Spectate.PCButton_Previous.Visible = v719 == "desktop";
            v715.InGameUI.BottomLeft.Freecam.PCButton_Freecam.Visible = v719 == "desktop";
            if v719 ~= "mobile" then
                l_ContextActionService_0:BindAction("SpectateNext", function(_, v721) --[[ Line: 3413 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref)
                    if v721 ~= Enum.UserInputState.Begin then
                        return;
                    else
                        l_ReplicatedStorage_0.Modules.Controllers.SpectateController.Event:Fire("n");
                        return;
                    end;
                end, false, table.unpack(v16.SpectateNext));
                l_ContextActionService_0:BindAction("SpectatePrevious", function(_, v723) --[[ Line: 3423 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref)
                    if v723 ~= Enum.UserInputState.Begin then
                        return;
                    else
                        l_ReplicatedStorage_0.Modules.Controllers.SpectateController.Event:Fire("p");
                        return;
                    end;
                end, false, table.unpack(v16.SpectatePrevious));
                l_ContextActionService_0:BindAction("ToggleFreecam", function(_, v725) --[[ Line: 3433 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref)
                    if v725 ~= Enum.UserInputState.Begin then
                        return;
                    else
                        l_ReplicatedStorage_0.Modules.Controllers.SpectateController.Event:Fire("fc");
                        return;
                    end;
                end, false, table.unpack(v16.SpectateFreecam));
            else
                v714:GiveTask(v715.InGameUI.Spectate.MobileButton_Forward.MouseButton1Down:Connect(function() --[[ Line: 3443 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref)
                    l_ReplicatedStorage_0.Modules.Controllers.SpectateController.Event:Fire("n");
                end));
                v714:GiveTask(v715.InGameUI.Spectate.MobileButton_Previous.MouseButton1Down:Connect(function() --[[ Line: 3447 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref)
                    l_ReplicatedStorage_0.Modules.Controllers.SpectateController.Event:Fire("p");
                end));
            end;
            v714:GiveTask(v715.InGameUI.BottomLeft.Freecam.MouseButton1Down:Connect(function() --[[ Line: 3453 ]]
                -- upvalues: l_ReplicatedStorage_0 (ref)
                l_ReplicatedStorage_0.Modules.Controllers.SpectateController.Event:Fire("fc");
            end));
            v715.InGameUI.Spectate.SpectateHolder.Username.Text = v718();
            v715.InGameUI.Spectate.SpectateHolder.Notice.TextTransparency = 0;
            v715.InGameUI.Spectate.SpectateHolder.Notice.UIStroke.Transparency = 0.35;
            v715.InGameUI.Spectate.Visible = true;
            task.delay(3, function() --[[ Line: 3461 ]]
                -- upvalues: l_TweenService_0 (ref), v715 (copy)
                l_TweenService_0:Create(v715.InGameUI.Spectate.SpectateHolder.Notice, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    TextTransparency = 1
                }):Play();
                l_TweenService_0:Create(v715.InGameUI.Spectate.SpectateHolder.Notice.UIStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                    Transparency = 1
                }):Play();
            end);
            v715:CheckMobileControlsShouldBeVisible();
            return;
        end;
    end;
end;
v0.ResetIngameUI = function(v726) --[[ Line: 3469 ]] --[[ Name: ResetIngameUI ]]
    -- upvalues: v38 (copy), v17 (copy)
    v726.LobbyUI.Enabled = false;
    v38(v726.InGameUI.Top.TopInfo.EnemyTeam.Wins.mText, "0");
    v38(v726.InGameUI.Top.TopInfo.MyTeam.Wins.mText, "0");
    v726.InGameUI.Top.Visible = true;
    v726.InGameUI.Enabled = not v17.Settings.HUDDisabled;
end;
v0.UpdateTimerIngameUI = function(v727, v728) --[[ Line: 3480 ]] --[[ Name: UpdateTimerIngameUI ]]
    v727.InGameUI.Top.TopInfo.Info.Timer.Text = tostring((math.floor(v728 / 60))) .. ":" .. string.format("%02i", v728 % 60);
end;
local v729 = 0;
local v730 = {};
v0.TimerCountdown = function(_, v732, v733) --[[ Line: 3487 ]] --[[ Name: TimerCountdown ]]
    -- upvalues: v729 (ref), v730 (copy), l_SoundService_0 (copy), l_TweenService_0 (copy)
    v729 = v729 + 1;
    local l_v729_0 = v729;
    for _, v736 in pairs(v730) do
        v736:Cancel();
    end;
    table.clear(v730);
    l_SoundService_0.Game.Local.Notifications.CountdownTick:Play();
    v732.BackgroundTransparency = 0.35;
    v732.UIScale.Scale = 0;
    v732.UIStroke.Transparency = 0;
    v732.Count.Text = tostring(v733);
    v732.Count.Visible = false;
    v732.Visible = true;
    local v737 = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
    local v738 = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.In);
    local v739 = l_TweenService_0:Create(v732.UIScale, v737, {
        Scale = 1
    });
    table.insert(v730, v739);
    v739:Play();
    task.wait(0.3);
    if l_v729_0 ~= v729 then
        return;
    else
        for v740 = 1, 7 do
            if l_v729_0 ~= v729 then
                return;
            else
                v732.Count.Visible = v740 % 2 == 1;
                task.wait(0.05714285714285715);
            end;
        end;
        local v741 = l_TweenService_0:Create(v732.UIStroke, v738, {
            Transparency = 1
        });
        table.insert(v730, v741);
        v741:Play();
        local v742 = l_TweenService_0:Create(v732, v738, {
            BackgroundTransparency = 1
        });
        table.insert(v730, v742);
        v742:Play();
        task.wait(0.3);
        if l_v729_0 ~= v729 then
            return;
        else
            v732.Visible = false;
            return;
        end;
    end;
end;
v0.ShowIngameTimerCountdownNumber = function(v743, v744) --[[ Line: 3546 ]] --[[ Name: ShowIngameTimerCountdownNumber ]]
    v743:TimerCountdown(v743.InGameUI.Top.Countdown, v744);
end;
v0.FadeTransition = function(v745, v746, v747, v748) --[[ Line: 3550 ]] --[[ Name: FadeTransition ]]
    -- upvalues: l_TweenService_0 (copy)
    if not v748 then
        v745.UniversalFadeTransition.FadeTransition.Transparency = v747;
        return;
    else
        v745.UniversalFadeTransition.FadeTransition.Transparency = v746;
        l_TweenService_0:Create(v745.UniversalFadeTransition.FadeTransition, v748, {
            BackgroundTransparency = v747
        }):Play();
        return;
    end;
end;
v0.UpdateWinsIngameUIForTeam = function(v749, v750, v751) --[[ Line: 3560 ]] --[[ Name: UpdateWinsIngameUIForTeam ]]
    -- upvalues: v38 (copy), l_TweenService_0 (copy)
    v38(v749.InGameUI.Top.TopInfo[v750].Wins.mText, (tostring(v751)));
    v749.InGameUI.Top.TopInfo[v750].Wins.mText.Text = tostring(v751);
    v749.InGameUI.Top.TopInfo[v750].Wins.mText.TextColor3 = Color3.fromRGB(255, 255, 255);
    l_TweenService_0:Create(v749.InGameUI.Top.TopInfo[v750].Wins.mText, TweenInfo.new(2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
        TextColor3 = v750 == "MyTeam" and Color3.fromRGB(30, 223, 75) or Color3.fromRGB(214, 71, 55)
    }):Play();
end;
v0.SetupMatchPlayers = function(v752, v753) --[[ Line: 3568 ]] --[[ Name: SetupMatchPlayers ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v19 (copy), v41 (copy), l_Players_0 (copy)
    local function v757(v754) --[[ Line: 3569 ]] --[[ Name: clear ]]
        for _, v756 in pairs(v754:GetChildren()) do
            if v756:IsA("ViewportFrame") then
                v756:Destroy();
            end;
        end;
    end;
    v757(v752.InGameUI.Top.TopInfo.EnemyTeam);
    v757(v752.InGameUI.Top.TopInfo.MyTeam);
    v757(v752.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam);
    v757(v752.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam);
    local v758 = {};
    local function v766(v759, v760, v761) --[[ Line: 3582 ]] --[[ Name: addToTeamUI ]]
        -- upvalues: l_ReplicatedStorage_0 (ref), v19 (ref), v752 (copy), v758 (copy), v41 (ref), l_Players_0 (ref)
        local v762 = nil;
        local l_pl_0 = v759.pl;
        v762 = if v760 == "my" then l_ReplicatedStorage_0.Assets.UI._Templates.ViewportFrames.TeamDisplay.MyTeamPlayer:Clone() else l_ReplicatedStorage_0.Assets.UI._Templates.ViewportFrames.TeamDisplay.EnemyTeamPlayer:Clone();
        v762.Name = tostring(v759.u);
        v762.LayoutOrder = v761;
        if l_pl_0 then
            v762.Level.Text = tostring(l_pl_0:GetAttribute("Level") or 1);
        else
            v762.Level.Text = "?";
        end;
        v762.Platform.Text = v19.Constants.PlatformEmojis[buffer.readu8(v759.pt, 0)].emoji;
        v762.Parent = v760 == "my" and v752.InGameUI.Top.TopInfo.MyTeam or v752.InGameUI.Top.TopInfo.EnemyTeam;
        if not l_pl_0 or not l_pl_0.Parent then
            v752:UpdatePlayerIngameUI_Viewport(v762, "offline");
        end;
        local v764 = v762:Clone();
        v764.Parent = v760 == "my" and v752.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam or v752.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam;
        task.defer(function() --[[ Line: 3611 ]]
            -- upvalues: v758 (ref), v759 (copy), v41 (ref), l_Players_0 (ref), v762 (ref), v764 (copy)
            local v765 = nil;
            if v758[v759.u] then
                v765 = v758[v759.u];
            elseif v759.pl and v758[v759.pl.CharacterAppearanceId] then
                v765 = v758[v759.pl.CharacterAppearanceId];
            end;
            if not v765 then
                if v41 then
                    if v759.pl then
                        v765 = l_Players_0:GetHumanoidDescriptionFromUserId(v759.pl.CharacterAppearanceId);
                        v758[v759.pl.CharacterAppearanceId] = v765;
                    end;
                else
                    v765 = l_Players_0:GetHumanoidDescriptionFromUserId(v759.u);
                    v758[v759.u] = v765;
                end;
            end;
            if v765 then
                v762.WorldModel.Player.Humanoid:ApplyDescriptionReset(v765);
                v764.WorldModel.Player.Humanoid:ApplyDescriptionReset(v765);
            end;
        end);
    end;
    for v767, v768 in pairs(v753[1]) do
        v766(v768, "my", v767);
    end;
    for v769, v770 in pairs(v753[2]) do
        v766(v770, "enemy", v769);
    end;
end;
local function v776() --[[ Line: 3648 ]] --[[ Name: doScopeTilting ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_RunService_0 (copy), v0 (copy)
    local l_Character_2 = l_LocalPlayer_0.Character;
    local v772 = l_Character_2 and l_Character_2:FindFirstChild("Humanoid");
    local v773 = l_Character_2 and l_Character_2:FindFirstChild("HumanoidRootPart");
    if not l_Character_2 or not v772 or not v773 then
        return;
    else
        l_RunService_0:BindToRenderStep("ScopeTilt", Enum.RenderPriority.Character.Value + 4, function(v774) --[[ Line: 3657 ]]
            -- upvalues: l_Character_2 (copy), v772 (copy), v773 (copy), v0 (ref)
            if not l_Character_2 or not l_Character_2.Parent or not v772 or v772.Health <= 0 or not v773 then
                return;
            else
                local v775 = v772.MoveDirection.Magnitude < 0.3 and 0 or v773.CFrame.RightVector:Dot(v772.MoveDirection);
                v0.MainUI.Scope.Holder.Reticle.Default.Rotation = math.lerp(v0.MainUI.Scope.Holder.Reticle.Default.Rotation, v775 * 2.5, v774 * 9);
                return;
            end;
        end);
        return;
    end;
end;
v0.Scope = function(v777, v778) --[[ Line: 3666 ]] --[[ Name: Scope ]]
    -- upvalues: v0 (copy), l_RunService_0 (copy), l_TweenService_0 (copy), v17 (copy), v776 (copy), l_SoundService_0 (copy)
    if v0.ScopedIn == v778 then
        return;
    else
        l_RunService_0:UnbindFromRenderStep("ScopeTilt");
        v777.ScopedIn = v778;
        if v777.ScopedIn then
            local l_BlurEffect_0 = Instance.new("BlurEffect");
            l_BlurEffect_0.Size = 5;
            l_BlurEffect_0.Parent = workspace.CurrentCamera;
            task.defer(function() --[[ Line: 3680 ]]
                -- upvalues: l_TweenService_0 (ref), l_BlurEffect_0 (copy)
                l_TweenService_0:Create(l_BlurEffect_0, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    Size = 0
                }):Play();
                task.wait(0.5);
                if l_BlurEffect_0 and l_BlurEffect_0.Parent then
                    l_BlurEffect_0:Destroy();
                end;
            end);
            v777.MainUI.Scope.Holder.Reticle.Default.Rotation = 0;
            v777.MainUI.Scope.Visible = true;
            if not v17.Settings.ScopeTiltDisabled then
                v776();
                return;
            end;
        else
            v777.MainUI.Scope.Visible = false;
            l_SoundService_0.Game.Local.Notifications.ToggleOut:Play();
        end;
        return;
    end;
end;
v0.AddNewKillNotif = function(v780, v781, v782, v783) --[[ Line: 3704 ]] --[[ Name: AddNewKillNotif ]]
    -- upvalues: l_EliminationRewards_0 (copy), l_ReplicatedStorage_0 (copy), v38 (copy), v24 (copy), l_TweenService_0 (copy), v0 (copy)
    local v784 = typeof(v781) == "string" and v781 or v781.DisplayName;
    v782 = v782 or {};
    table.insert(v782, 1, {
        "[ +" .. (v783 and "0" or l_EliminationRewards_0[0].XPReward) .. " XP ] KILL", 
        -1
    });
    local v785 = nil;
    local v786 = nil;
    local v787 = nil;
    v785 = l_ReplicatedStorage_0.Assets.UI._Templates.Elimination.Eliminated2:Clone();
    v786 = v785.Holder.BGEffect;
    v787 = v785.Holder.mText;
    v38(v787, "KILLED " .. v784);
    v785.UIGradient.Transparency = NumberSequence.new(1);
    v785.Parent = v780.InGameUI.KillNotifications.Notifications;
    task.defer(v24, v785.UIGradient, 1.4, 0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
    v786.BackgroundTransparency = 0;
    l_TweenService_0:Create(v786, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.65
    }):Play();
    task.delay(0.3, function() --[[ Line: 3735 ]]
        -- upvalues: l_TweenService_0 (ref), v786 (ref)
        l_TweenService_0:Create(v786, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
    end);
    v780.InGameUI.KillNotifications.UIScale.Scale = 1.36;
    l_TweenService_0:Create(v780.InGameUI.KillNotifications.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    local v788 = nil;
    local v789 = TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    if typeof(v781) ~= "string" then
        v788 = l_ReplicatedStorage_0.Assets.UI._Templates.Elimination.Icon:Clone();
        v788.Image.AnchorPoint = Vector2.new(1, 0.5);
        v788.GroupTransparency = 1;
        v788.Image.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=48&h=48"):format(v781.UserId);
        v788.Parent = v0.InGameUI.KillNotifications.KillIcons;
        l_TweenService_0:Create(v788, v789, {
            GroupTransparency = 0
        }):Play();
        l_TweenService_0:Create(v788.Image, v789, {
            AnchorPoint = Vector2.new(0.5, 0.5)
        }):Play();
    end;
    local v790 = {};
    v780.MenuUI.IngameLeaderboard.LeaderboardHolder.MatchStats.Kills.Text = string.gsub(v780.MenuUI.IngameLeaderboard.LeaderboardHolder.MatchStats.Kills.Text, "%d+", function(v791) --[[ Line: 3765 ]]
        return (tostring(tonumber(v791) + 1));
    end);
    for _, v793 in pairs(v782) do
        local v794 = v793[1];
        local v795 = false;
        if v793[2] ~= -1 then
            v795 = v780.MenuUI.IngameLeaderboard.LeaderboardHolder.MatchStats:FindFirstChild(l_EliminationRewards_0[v793[2]].LeaderboardTextLabelName);
        end;
        if v795 then
            v795.Text = string.gsub(v795.Text, "%d+", function(v796) --[[ Line: 3778 ]]
                if v796 == "360" then
                    return v796;
                else
                    return (tostring(tonumber(v796) + 1));
                end;
            end);
        end;
        if v793[2] ~= 7 then
            local v797 = l_ReplicatedStorage_0.Assets.UI._Templates.Elimination.Notif:Clone();
            v38(v797.Holder.mText, v794);
            v797.GroupTransparency = 1;
            v797.LayoutOrder = 1;
            v797.Holder.Position = UDim2.fromScale(0, -1);
            v797.Holder.Icon.Icon.Image = l_EliminationRewards_0[v793[2] == -1 and 0 or v793[2]].Icon;
            v797.Holder.Icon.BG.Image = v797.Holder.Icon.Icon.Image;
            v797.Parent = v0.InGameUI.KillNotifications.Notifications;
            l_TweenService_0:Create(v797, v789, {
                GroupTransparency = 0
            }):Play();
            l_TweenService_0:Create(v797.Holder, v789, {
                Position = UDim2.fromScale(0, 0)
            }):Play();
            table.insert(v790, v797);
        end;
    end;
    task.delay(4, function() --[[ Line: 3804 ]]
        -- upvalues: v790 (copy), v785 (ref), v788 (ref), l_TweenService_0 (ref), v789 (copy)
        for _ = 1, 4 do
            for _, v800 in pairs(v790) do
                v800.Holder.Visible = not v800.Holder.Visible;
            end;
            v785.Holder.Visible = not v785.Holder.Visible;
            task.wait(0.05);
        end;
        for _, v802 in pairs(v790) do
            v802:Destroy();
        end;
        v785:Destroy();
        if v788 then
            l_TweenService_0:Create(v788, v789, {
                GroupTransparency = 1
            }):Play();
            l_TweenService_0:Create(v788.Image, v789, {
                AnchorPoint = Vector2.new(0.5, 0)
            }):Play();
            task.wait(v789.Time);
            v788:Destroy();
        end;
    end);
end;
v0.ErrorText = function(v803, v804) --[[ Line: 3840 ]] --[[ Name: ErrorText ]]
    -- upvalues: l_SoundService_0 (copy), l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy)
    l_SoundService_0.Game.Local.Menu.UI.Error:Play();
    local v805 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.ErrorText:Clone();
    v805.Text = string.upper(v804) or "UNKNOWN ERROR";
    v805.Parent = v803.MainUI;
    task.delay(3, function() --[[ Line: 3848 ]]
        -- upvalues: l_TweenService_0 (ref), v805 (copy)
        l_TweenService_0:Create(v805, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            TextTransparency = 1
        }):Play();
        l_TweenService_0:Create(v805.UIStroke, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
    end);
end;
v0.PlayerVotedMap = function(v806, v807, v808, v809) --[[ Line: 3854 ]] --[[ Name: PlayerVotedMap ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy), l_TweenService_0 (copy)
    local v812 = (function() --[[ Line: 3855 ]]
        -- upvalues: v806 (copy), v807 (copy)
        for v810 = 1, 3 do
            local l_FirstChild_4 = v806.MapVoteUI.MapVote.VoteHolder.Container["Map" .. tostring(v810)].VotingHolder:FindFirstChild(v807.UserId);
            if l_FirstChild_4 then
                return l_FirstChild_4;
            end;
        end;
    end)();
    if not v812 then
        v812 = l_ReplicatedStorage_0.Assets.UI._Templates.MapVoting.PlrIcon:Clone();
        v812.Name = tostring(v807.UserId);
        v812.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=48&h=48"):format(v807.UserId);
    end;
    if v809 then
        v812.BackgroundColor3 = Color3.fromRGB(214, 71, 55);
        v812.UIStroke.Color = Color3.fromRGB(213, 52, 17);
    end;
    v812.Parent = v806.MapVoteUI.MapVote.VoteHolder.Container["Map" .. tostring(v808)].VotingHolder;
    if v807 == l_LocalPlayer_0 then
        for v813 = 1, 3 do
            local v814 = v806.MapVoteUI.MapVote.VoteHolder.Container["Map" .. tostring(v813)];
            local l_SelectionStroke_0 = v814.SelectionStroke;
            if v813 == v808 then
                local v816 = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                l_TweenService_0:Create(l_SelectionStroke_0, v816, {
                    Transparency = 0
                }):Play();
                l_TweenService_0:Create(v814, v816, {
                    ImageColor3 = Color3.fromRGB(178, 221, 175)
                }):Play();
            else
                local v817 = TweenInfo.new(1.0E-6, Enum.EasingStyle.Linear, Enum.EasingDirection.In);
                l_TweenService_0:Create(l_SelectionStroke_0, v817, {
                    Transparency = 1
                }):Play();
                l_TweenService_0:Create(v814, v817, {
                    ImageColor3 = Color3.fromRGB(255, 255, 255)
                }):Play();
            end;
        end;
    end;
end;
local function v824(v818, v819) --[[ Line: 3896 ]] --[[ Name: playRandomMatchSong ]]
    -- upvalues: l_TweenService_0 (copy)
    v819 = v819 or false;
    if not v818 or #v818:GetChildren() == 0 then
        return;
    else
        local l_v818_Children_0 = v818:GetChildren();
        local v821 = l_v818_Children_0[math.random(1, #l_v818_Children_0)];
        if not v821:IsA("Sound") then
            return;
        else
            local v822 = l_TweenService_0:Create(v821, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Volume = 0.3
            });
            v821:Stop();
            v821.Volume = 0;
            v821:Play();
            v822:Play();
            if not v819 then
                local v823 = l_TweenService_0:Create(v821, TweenInfo.new(8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 5.5), {
                    Volume = 0
                });
                v822.Completed:Once(function() --[[ Line: 3915 ]]
                    -- upvalues: v823 (copy)
                    v823:Play();
                end);
                v823.Completed:Once(function() --[[ Line: 3919 ]]
                    -- upvalues: v821 (copy)
                    v821:Stop();
                end);
            end;
            return;
        end;
    end;
end;
v0.SelectItemsForInput = function(v825, v826, v827, _, v829) --[[ Line: 3925 ]] --[[ Name: SelectItemsForInput ]]
    -- upvalues: v198 (ref), v192 (copy), v193 (ref), v30 (copy), v21 (copy), v22 (copy), v15 (copy), v0 (copy), v38 (copy)
    if v827 then
        v198 = v827;
    else
        table.clear(v198);
    end;
    table.clear(v192);
    v193 = v826;
    v825.TradingInventoryPages = v30.new(50, v21.Data.Inventory);
    v825.TradingInventoryPages:AddCustomFilter(function(v830) --[[ Line: 3936 ]]
        -- upvalues: v22 (ref)
        if v830.CATEGORY == "Skin" and (not v22.Skins[v830.Skin] or v22.Skins[v830.Skin].Rarity == 1) then
            return false;
        else
            return true;
        end;
    end);
    local v831 = v15.new();
    v825.TradingInventoryPages:Reset();
    local v832 = false;
    local l_Contents_1 = v825.MenuUI.ItemInputSelection.Bottom.Items.Contents;
    local function v842() --[[ Line: 3953 ]] --[[ Name: nextPage ]]
        -- upvalues: v832 (ref), v825 (copy), l_Contents_1 (copy), v198 (ref), v0 (ref), v192 (ref), v38 (ref), v193 (ref)
        if v832 or v825.TradingInventoryPages.LastPageReached then
            return;
        else
            v832 = true;
            local v834 = v825.TradingInventoryPages.CurrentPage * v825.TradingInventoryPages.ItemsPerPage;
            local l_CurrentPage_1 = v825.TradingInventoryPages:GetCurrentPage(v825.ItemSorterOptions[v825.ItemVariables.ItemSorting], v825.ItemVariables.ItemFilter, v825.ItemVariables.ItemSearchQuery);
            for v836, v837 in pairs(l_CurrentPage_1) do
                if not l_Contents_1:FindFirstChild(v837.UID) and not table.find(v198, v837.UID) and not v837.Untradable then
                    local v838 = nil;
                    local v839;
                    do
                        local l_v838_0 = v838;
                        l_v838_0 = v0:CreateUIItemButton(v837.CATEGORY, v837, false, function() --[[ Line: 892 ]]
                            -- upvalues: v192 (ref), v837 (copy), l_v838_0 (ref), v38 (ref), v0 (ref), v193 (ref)
                            local v841 = table.find(v192, v837.UID);
                            if v841 then
                                table.remove(v192, v841);
                                l_v838_0.SelectedForTrade.Visible = false;
                                v38(v0.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (%*/%*)"):format(tostring(#v192), (tostring(v193)))));
                                return;
                            elseif #v192 >= v193 then
                                return;
                            else
                                table.insert(v192, v837.UID);
                                l_v838_0.SelectedForTrade.Visible = true;
                                v38(v0.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (%*/%*)"):format(tostring(#v192), (tostring(v193)))));
                                return;
                            end;
                        end);
                        if table.find(v192, v837.UID) then
                            l_v838_0.SelectedForTrade.Visible = true;
                        end;
                        v839 = l_v838_0;
                    end;
                    v839.LayoutOrder = v834 + v836;
                    v839.Parent = l_Contents_1;
                end;
            end;
            v832 = false;
            return;
        end;
    end;
    v831:GiveTask(l_Contents_1:GetPropertyChangedSignal("CanvasPosition"):Connect(function() --[[ Line: 3977 ]]
        -- upvalues: l_Contents_1 (copy), v842 (copy)
        local l_CanvasPosition_0 = l_Contents_1.CanvasPosition;
        local l_AbsoluteCanvasSize_0 = l_Contents_1.AbsoluteCanvasSize;
        local l_AbsoluteWindowSize_0 = l_Contents_1.AbsoluteWindowSize;
        if l_CanvasPosition_0.Y >= (l_AbsoluteCanvasSize_0.Y - l_AbsoluteWindowSize_0.Y) * 0.98 then
            v842();
        end;
    end));
    for _, v847 in pairs(v825.MenuUI.ItemInputSelection.Bottom.Items.Contents:GetChildren()) do
        if v847:IsA("TextButton") then
            v847:Destroy();
        end;
    end;
    v38(v825.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.mText, (("OFFER (0/%*)"):format((tostring(v826)))));
    v825.MenuUI.ItemInputSelection.Visible = true;
    v831:GiveTask(v825.MenuUI.ItemInputSelection.Bottom.Items.Buttons.Offer.MouseButton1Down:Connect(function() --[[ Line: 3995 ]]
        -- upvalues: v829 (copy), v192 (ref), v831 (copy)
        if v829 then
            v829(v192);
        end;
        v831:CleanUp();
    end));
    v831:GiveTask(v825.MenuUI.ItemInputSelection.Top.Close.MouseButton1Down:Connect(function() --[[ Line: 4003 ]]
        -- upvalues: v829 (copy), v831 (copy)
        if v829 then
            v829();
        end;
        v831:CleanUp();
    end));
    v831:GiveTask(function() --[[ Line: 4011 ]]
        -- upvalues: v825 (copy), v192 (ref), l_Contents_1 (copy)
        v825.MenuUI.ItemInputSelection.Visible = false;
        table.clear(v192);
        for _, v849 in pairs(l_Contents_1:GetChildren()) do
            if v849:IsA("GuiButton") then
                v849:Destroy();
            end;
        end;
        v825.TradingInventoryPages = nil;
    end);
    v842();
    return v831;
end;
v0.EnableMapVoteUI = function(v850, v851, v852, v853, v854, v855, v856, v857, v858) --[[ Line: 4030 ]] --[[ Name: EnableMapVoteUI ]]
    -- upvalues: l_RunService_0 (copy), v0 (copy), v18 (copy), l_ReplicatedStorage_0 (copy), l_TweenService_0 (copy), v824 (copy), l_Music_0 (copy), v67 (copy), v19 (copy), l_Players_0 (copy)
    v851 = v851 == nil or v851;
    v850:CheckMobileControlsShouldBeVisible();
    l_RunService_0:UnbindFromRenderStep("map_voting_ui_cnt_dwn");
    if not v851 then
        for _, v860 in pairs(workspace.CurrentCamera:GetChildren()) do
            if v860.Name == "map_vote_blur" then
                v860:Destroy();
            end;
        end;
        local function v862() --[[ Line: 4042 ]] --[[ Name: hide ]]
            -- upvalues: v850 (copy)
            v850.MapVoteUI.Enabled = false;
            v850.MapVoteUI.MapVote.Visible = false;
            for v861 = 1, 3 do
                v850.MapVoteUI.MapVote.VoteHolder.Container["Map" .. tostring(v861)].ImageColor3 = Color3.fromRGB(255, 255, 255);
            end;
        end;
        if v852 then
            v862();
            return;
        else
            v0:FadeTransition(1, 0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut));
            task.delay(0.25, v862);
            return;
        end;
    elseif not v852 or not v853 or not v854 or not v855 or not v856 or not v857 then
        return;
    else
        v850.CurMapVoteId = v858;
        local l_BlurEffect_1 = Instance.new("BlurEffect");
        l_BlurEffect_1.Name = "map_vote_blur";
        l_BlurEffect_1.Size = 0;
        l_BlurEffect_1.Parent = workspace.CurrentCamera;
        for v864 = 1, 3 do
            local v865 = v852[v864];
            local v866 = v850.MapVoteUI.MapVote.VoteHolder.Container["Map" .. tostring(v864)];
            local v867 = v18[v865];
            if not v867 then
                warn("UIController::Could not find map config for map " .. v865 .. "! Aborting map vote.");
                return;
            else
                v866.SelectionStroke.Transparency = 1;
                v866.Image = v867.mapIcon;
                v866.WIP.Visible = v867.mapWIP;
                v866.MapName.Text = string.upper(v867.mapName);
                for _, v869 in pairs(v866.VotingHolder:GetChildren()) do
                    if v869:IsA("ImageLabel") then
                        v869:Destroy();
                    end;
                end;
            end;
        end;
        v850.MapVoteUI.MapVote.VoteHolder.UnrankedNotice.Visible = l_ReplicatedStorage_0.Variables.SvStatsSavingDisabled.Value;
        local function _() --[[ Line: 4095 ]] --[[ Name: getCntdwnVal ]]
            -- upvalues: v857 (copy), v856 (copy)
            return (math.max(v857 - math.floor(workspace:GetServerTimeNow() - v856), 0));
        end;
        v850.MapVoteUI.MapVote.VoteHolder.Timer.Text = tostring((math.max(v857 - math.floor(workspace:GetServerTimeNow() - v856), 0)));
        v850.MapVoteUI.MapVote.VoteHolder.MatchInfo.Info.Mode.Text = v853 and string.upper(v853) or "%MODE_NOT_FOUND%";
        local function v874(v871) --[[ Line: 4102 ]] --[[ Name: flush ]]
            for _, v873 in pairs(v871:GetChildren()) do
                if v873:IsA("ViewportFrame") then
                    v873:Destroy();
                end;
            end;
        end;
        v874(v850.MapVoteUI.MapVote.VoteHolder.MatchInfo.EnemyTeam);
        v874(v850.MapVoteUI.MapVote.VoteHolder.MatchInfo.MyTeam);
        v850.MapVoteUI.MapVote.Visible = true;
        v850.MapVoteUI.MapVote.GroupTransparency = 0;
        v850.MapVoteUI.Enabled = true;
        local v875 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        l_TweenService_0:Create(l_BlurEffect_1, v875, {
            Size = 30
        }):Play();
        v850:FadeTransition(0, 1, v875);
        v824(l_Music_0.InGame.Start);
        l_RunService_0:BindToRenderStep("map_voting_ui_cnt_dwn", Enum.RenderPriority.Last.Value, function() --[[ Line: 4120 ]]
            -- upvalues: v857 (copy), v856 (copy), v850 (copy), l_RunService_0 (ref), v0 (ref)
            local v876 = math.max(v857 - math.floor(workspace:GetServerTimeNow() - v856), 0);
            v850.MapVoteUI.MapVote.VoteHolder.Timer.Text = tostring(v876);
            if v876 == 0 then
                l_RunService_0:UnbindFromRenderStep("map_voting_ui_cnt_dwn");
                v0:EnableMapVoteUI(false);
            end;
        end);
        local function v885(v877, v878, v879) --[[ Line: 4129 ]] --[[ Name: collect ]]
            -- upvalues: v67 (ref), v19 (ref), l_RunService_0 (ref), l_Players_0 (ref)
            for v880, v881 in pairs(v877) do
                local v882 = nil;
                local v883 = v878:Clone();
                v883.Name = tostring(v881.UserId);
                v883.Level.Text = v67(v881:GetAttribute("Level") or 1);
                v883.Platform.Text = v19.Constants.PlatformEmojis[v881:GetAttribute("Platform") or 1].emoji;
                v883.LayoutOrder = v880;
                v883.Parent = v879;
                do
                    local l_v882_0 = v882;
                    task.defer(function() --[[ Line: 4140 ]]
                        -- upvalues: l_RunService_0 (ref), l_v882_0 (ref), l_Players_0 (ref), v881 (copy), v883 (copy)
                        if l_RunService_0:IsStudio() then
                            l_v882_0 = l_Players_0:GetHumanoidDescriptionFromUserId(v881.CharacterAppearanceId);
                        else
                            l_v882_0 = l_Players_0:GetHumanoidDescriptionFromUserId(v881.UserId);
                        end;
                        if l_v882_0 then
                            v883.WorldModel.Player.Humanoid:ApplyDescriptionReset(l_v882_0);
                        end;
                    end);
                end;
            end;
        end;
        task.spawn(v885, v854, l_ReplicatedStorage_0.Assets.UI._Templates.MapVoting.MyTeamPlayer, v850.MapVoteUI.MapVote.VoteHolder.MatchInfo.MyTeam);
        task.spawn(v885, v855, l_ReplicatedStorage_0.Assets.UI._Templates.MapVoting.EnemyTeamPlayer, v850.MapVoteUI.MapVote.VoteHolder.MatchInfo.EnemyTeam);
        return;
    end;
end;
v0.ConcludeRound = function(v886, v887, v888, v889, v890, v891) --[[ Line: 4157 ]] --[[ Name: ConcludeRound ]]
    -- upvalues: v824 (copy), l_Music_0 (copy), l_TweenService_0 (copy), v38 (copy)
    local l_Attribute_2 = v886.InGameUI.RoundEnd.Holder.Info.Status.mText:GetAttribute("UIGradientOffsetRange");
    v886.InGameUI.RoundEnd.Holder.Info.Status.mText.UIGradient.Offset = Vector2.new(l_Attribute_2.X, 0);
    v886.InGameUI.RoundEnd.BackgroundTransparency = 1;
    v886.InGameUI.RoundEnd.Visible = true;
    if v891 then
        if v889 == 6 or v890 == 6 then
            v824(l_Music_0.InGame.End.Win, true);
        else
            v824(l_Music_0.InGame.Inbetween);
        end;
    elseif v889 == 6 then
        v824(l_Music_0.InGame.End.Win, true);
    elseif v890 == 6 then
        v824(l_Music_0.InGame.End.Lose, true);
    else
        v824(l_Music_0.InGame.Inbetween);
    end;
    l_TweenService_0:Create(v886.InGameUI.RoundEnd.Holder.Info.Status.mText.UIGradient, TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {
        Offset = Vector2.new(l_Attribute_2.Y, 0)
    }):Play();
    local function v899(v893, v894) --[[ Line: 4182 ]] --[[ Name: winGoUp ]]
        -- upvalues: v38 (ref), l_TweenService_0 (ref)
        v38(v893.w1.mText, (tostring(v894 - 1)));
        v38(v893.w2.mText, (tostring(v894)));
        v893.w2.Position = UDim2.fromScale(0, -1);
        v893.w1.Position = UDim2.fromScale(0, 0);
        local v895 = TweenInfo.new(0.85, Enum.EasingStyle.Exponential, Enum.EasingDirection.In);
        l_TweenService_0:Create(v893.w1, v895, {
            Position = UDim2.fromScale(0, 1)
        }):Play();
        l_TweenService_0:Create(v893.w2, v895, {
            Position = UDim2.fromScale(0, 0)
        }):Play();
        task.wait(v895.Time);
        local l_TextColor3_0 = v893.w1.mText.TextColor3;
        v893.w2.mText.TextColor3 = Color3.fromRGB(255, 255, 255);
        l_TweenService_0:Create(v893.w2.mText, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
            TextColor3 = l_TextColor3_0
        }):Play();
        local v897 = TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v898 = TweenInfo.new(0.315, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        l_TweenService_0:Create(v893.Parent, v897, {
            AnchorPoint = Vector2.new(v893.Parent.AnchorPoint.X, 0.35)
        }):Play();
        task.wait(v897.Time);
        l_TweenService_0:Create(v893.Parent, v898, {
            AnchorPoint = Vector2.new(v893.Parent.AnchorPoint.X, 0.5)
        }):Play();
        task.wait(1.5);
    end;
    l_TweenService_0:Create(v886.InGameUI.RoundEnd, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.35
    }):Play();
    local v900 = "ROUND " .. tostring(v888);
    if v891 then
        v886.InGameUI.RoundEnd.Holder.Info.Round.Visible = false;
        v886.InGameUI.RoundEnd.Holder.Info.Status.Visible = false;
        v886.InGameUI.RoundEnd.Holder.Info.RoundSpectate.Visible = true;
        v38(v886.InGameUI.RoundEnd.Holder.Info.RoundSpectate.mText, v900);
    else
        v886.InGameUI.RoundEnd.Holder.Info.Round.Visible = true;
        v886.InGameUI.RoundEnd.Holder.Info.Status.Visible = true;
        v886.InGameUI.RoundEnd.Holder.Info.RoundSpectate.Visible = false;
        v38(v886.InGameUI.RoundEnd.Holder.Info.Round.mText, v900);
    end;
    v38(v886.InGameUI.RoundEnd.Holder.Info.Status.mText, string.upper(v887));
    if v887 == "win" then
        v886.InGameUI.RoundEnd.Holder.Info.Status.mText.TextColor3 = v886.InGameUI.RoundEnd.Holder.Info.Status.mText:GetAttribute("WinColor");
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam.Wins.w1.mText, (tostring(v890)));
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam.Wins.w2.mText, (tostring(v890)));
        v899(v886.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam.Wins, v889);
    elseif v887 == "loss" then
        v886.InGameUI.RoundEnd.Holder.Info.Status.mText.TextColor3 = v886.InGameUI.RoundEnd.Holder.Info.Status.mText:GetAttribute("LossColor");
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam.Wins.w1.mText, (tostring(v889)));
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam.Wins.w2.mText, (tostring(v889)));
        v899(v886.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam.Wins, v890);
    else
        v886.InGameUI.RoundEnd.Holder.Info.Status.mText.TextColor3 = Color3.fromRGB(127, 127, 127);
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam.Wins.w1.mText, (tostring(v890)));
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.EnemyTeam.Wins.w2.mText, (tostring(v889)));
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam.Wins.w1.mText, (tostring(v889)));
        v38(v886.InGameUI.RoundEnd.Holder.TeamHolder.MyTeam.Wins.w2.mText, (tostring(v889)));
        task.wait(1.8);
    end;
    task.wait(1.75);
    v886.InGameUI.RoundEnd.Visible = false;
end;
local _ = {
    Crates = function(v901) --[[ Line: 4258 ]]
        return v901.CATEGORY == "Case";
    end, 
    Knives = function(v902) --[[ Line: 4261 ]]
        -- upvalues: v22 (copy)
        if v902.CATEGORY ~= "Skin" then
            return false;
        else
            local v903 = v22.Skins[v902.Skin];
            if not v903 then
                return false;
            else
                return v903.WeaponType == "Knife";
            end;
        end;
    end, 
    Snipers = function(v904) --[[ Line: 4270 ]]
        -- upvalues: v22 (copy)
        if v904.CATEGORY ~= "Skin" then
            return false;
        else
            local v905 = v22.Skins[v904.Skin];
            if not v905 then
                return false;
            else
                return v905.WeaponType == "Gun";
            end;
        end;
    end
};
v0.SetupTradeUI = function(v907, v908) --[[ Line: 4281 ]] --[[ Name: SetupTradeUI ]]
    -- upvalues: v67 (copy), l_LocalPlayer_0 (copy)
    local function v911(v909, v910) --[[ Line: 4282 ]] --[[ Name: setupInfoFrame ]]
        -- upvalues: v67 (ref)
        v910.DisplayName.Text = string.upper(v909.DisplayName) .. (v909.HasVerifiedBadge and utf8.char(57344) or "");
        v910.Username.Text = "@" .. string.upper(v909.Name);
        v910.TradeAmount.Text = "0 / 12";
        v910.PlayerIcon.Level.Value.Text = v67((v909:GetAttribute("Level")));
        v910.PlayerIcon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v909.CharacterAppearanceId);
    end;
    local function v915(v912) --[[ Line: 4290 ]] --[[ Name: clearItemsFrame ]]
        for _, v914 in pairs(v912:GetChildren()) do
            if v914:IsA("TextButton") and v914.Name ~= "AddItem" then
                v914:Destroy();
            end;
        end;
    end;
    v915(v907.MenuUI.TradingPlayer.Holder.Bottom.Items.YourItems.Items);
    v915(v907.MenuUI.TradingPlayer.Holder.Bottom.Items.TheirItems.Items);
    v911(l_LocalPlayer_0, v907.MenuUI.TradingPlayer.Holder.Bottom.Items.YourInfo);
    v911(v908, v907.MenuUI.TradingPlayer.Holder.Bottom.Items.TheirInfo);
end;
v0.CreateGroupedSkinPreviewFrame = function(_, v917, v918) --[[ Line: 4303 ]] --[[ Name: CreateGroupedSkinPreviewFrame ]]
    -- upvalues: v22 (copy), l_ReplicatedStorage_0 (copy)
    local v919 = v918[math.random(1, #v918)];
    local v920 = v22.Skins[v919] and v22.Skins[v919].ImageID;
    if v920 then
        local v921 = l_ReplicatedStorage_0.Assets.UI._Templates.Store.GroupedSkinPreviewFrame:Clone();
        v921.UIGradient.Color = v22.RaritiesConfig[v22.Rarities[v917]].UIBtn_ColorGradient;
        v921.Icon.Image = v920;
        return v921;
    else
        warn("Can not add knife skin preview for knife skin " .. v919 .. " because no image id was found.");
        return nil;
    end;
end;
v0.CreateSkinPreviewFrame = function(_, v923) --[[ Line: 4321 ]] --[[ Name: CreateSkinPreviewFrame ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v22 (copy)
    local v924 = l_ReplicatedStorage_0.Assets.UI._Templates.Store.SkinPreviewFrame:Clone();
    v924.UIGradient.Color = v22.RaritiesConfig[v22.Rarities[v923.Rarity]].UIBtn_ColorGradient;
    v924.Icon.Image = v923.ImageID;
    v924.IconBG.Image = v923.ImageID;
    return v924;
end;
v0.SetSkinUIButtonAppearance = function(_, v926, v927) --[[ Line: 4331 ]] --[[ Name: SetSkinUIButtonAppearance ]]
    -- upvalues: v22 (copy), l_ReplicatedStorage_0 (copy), v21 (copy), v38 (copy)
    local v928 = v22.Skins[v927.Skin];
    local l_v22_SkinCondition_0 = v22:GetSkinCondition(v927);
    local v930 = v22.Rarities[v928.Rarity];
    local l_UIBtn_ColorGradient_0 = v22.RaritiesConfig[v930].UIBtn_ColorGradient;
    v926.UIGradient.Color = l_UIBtn_ColorGradient_0;
    local v932 = v927.FragTrakr ~= nil;
    local v933 = (v927.KillEffect or v927.UnusualTracer) ~= nil;
    local v934 = nil;
    if v932 and v933 then
        v934 = l_ReplicatedStorage_0.Assets.UI._Templates.Gradients.Skins.FX_And_FT;
    elseif v932 then
        v934 = l_ReplicatedStorage_0.Assets.UI._Templates.Gradients.Skins.FT;
    elseif v933 then
        v934 = l_ReplicatedStorage_0.Assets.UI._Templates.Gradients.Skins.FX;
    end;
    for _, v936 in pairs(v926:GetChildren()) do
        if v936:IsA("UIStroke") then
            v936:Destroy();
        end;
    end;
    if v934 then
        v934:Clone().Parent = v926;
    end;
    v926.Icon.Image = v928.ImageID;
    v926.IconBG.Image = v928.ImageID;
    if v926:FindFirstChild("Equipped") then
        local l_Equipped_0 = v926.Equipped;
        local v938 = true;
        if v21.Data.EquippedGunSkinUID ~= v927.UID then
            v938 = v21.Data.EquippedKnifeSkinUID == v927.UID;
        end;
        l_Equipped_0.Visible = v938;
    end;
    if v927.Float == -1 then
        v926.Info.Wear.Visible = false;
    else
        v38(v926.Info.Wear.mText, v22.SkinConditionAbbreviations[l_v22_SkinCondition_0]);
    end;
    if v927.FragTrakr then
        v926.Info.FT.Visible = true;
    else
        v926.Info.FT.Visible = false;
    end;
    if v927.UnusualTracer or v927.KillEffect then
        v926.Info.Effect.Visible = true;
    else
        v926.Info.Effect.Visible = false;
    end;
    v926.Info.Festive.Visible = v927.Festive == true;
end;
v0.SetFilterBtnActive = function(_, v940, v941) --[[ Line: 4390 ]] --[[ Name: SetFilterBtnActive ]]
    v940.BackgroundColor3 = v941 and Color3.fromRGB(83, 165, 78) or Color3.fromRGB(219, 221, 227);
    v940.mText.TextColor3 = v941 and Color3.fromRGB(179, 255, 175) or Color3.fromRGB(235, 237, 244);
end;
local v942 = Vector2.new(3, 4);
local v943 = v15.new();
v0.KillCurrentHover = function(_) --[[ Line: 4398 ]] --[[ Name: KillCurrentHover ]]
    -- upvalues: v943 (copy)
    v943:CleanUp();
end;
v0.Hover = function(v945, v946, _) --[[ Line: 4402 ]] --[[ Name: Hover ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v22 (copy), l_UserInputService_0 (copy), v942 (copy), v78 (copy), v191 (copy), v67 (copy), l_TextService_0 (copy), v26 (copy), v38 (copy), v943 (copy)
    local v948 = l_ReplicatedStorage_0.Assets.UI._Templates.Inventory.HoverUI:Clone();
    local l_UIBtn_ColorGradient_1 = v22.RaritiesConfig.Common.UIBtn_ColorGradient;
    local v950 = ColorSequence.new(Color3.fromRGB(36, 36, 36));
    local v951 = nil;
    local function _() --[[ Line: 4410 ]] --[[ Name: update ]]
        -- upvalues: v948 (copy), l_UserInputService_0 (ref), v942 (ref)
        local l_AbsoluteContentSize_0 = v948.UIListLayout.AbsoluteContentSize;
        v948.Size = UDim2.fromOffset(l_AbsoluteContentSize_0.X, l_AbsoluteContentSize_0.Y + 11);
        local l_l_UserInputService_0_MouseLocation_0 = l_UserInputService_0:GetMouseLocation();
        v948.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_0.X + v942.X, l_l_UserInputService_0_MouseLocation_0.Y + v942.Y);
    end;
    if v946.CATEGORY == "Skin" then
        local v955 = v22.Skins[v946.Skin];
        v951 = v22:GetFullSkinName(v946, false);
        local v956 = v22.RaritiesConfig[v22.Rarities[v955.Rarity]];
        l_UIBtn_ColorGradient_1 = v956.UIBtn_ColorGradient;
        v950 = v956.UIStroke_ColorGradient or v950;
        if v946.KillEffect or v946.UnusualTracer then
            v948.FX.FXText.Text = v78(v946);
        else
            v948.FX.Visible = false;
        end;
        local l_v191_ItemByIdentifier_0 = v191:GetItemByIdentifier(v946.Skin);
        do
            local l_l_v191_ItemByIdentifier_0_0 = l_v191_ItemByIdentifier_0;
            local function _() --[[ Line: 4437 ]] --[[ Name: setLabel ]]
                -- upvalues: v948 (copy), v67 (ref), l_l_v191_ItemByIdentifier_0_0 (ref), l_UserInputService_0 (ref), v942 (ref)
                v948.Exist.Text = ("<font color=\"rgb(34, 255, 86)\">%*</font> EXIST"):format((v67(l_l_v191_ItemByIdentifier_0_0)));
                v948.Exist.Visible = l_l_v191_ItemByIdentifier_0_0 ~= -1;
                local l_AbsoluteContentSize_1 = v948.UIListLayout.AbsoluteContentSize;
                v948.Size = UDim2.fromOffset(l_AbsoluteContentSize_1.X, l_AbsoluteContentSize_1.Y + 11);
                local l_l_UserInputService_0_MouseLocation_1 = l_UserInputService_0:GetMouseLocation();
                v948.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_1.X + v942.X, l_l_UserInputService_0_MouseLocation_1.Y + v942.Y);
            end;
            if not l_l_v191_ItemByIdentifier_0_0 then
                v948.Exist.Visible = false;
                task.defer(function() --[[ Line: 4447 ]]
                    -- upvalues: l_l_v191_ItemByIdentifier_0_0 (ref), l_ReplicatedStorage_0 (ref), v946 (copy), v191 (ref), v948 (copy), v67 (ref), l_UserInputService_0 (ref), v942 (ref)
                    l_l_v191_ItemByIdentifier_0_0 = l_ReplicatedStorage_0.Remotes.PlayerData.Skins.GlobalSkinIndexGetSkinCount:InvokeServer(v946.Skin);
                    if l_l_v191_ItemByIdentifier_0_0 then
                        v191:AddItem(l_l_v191_ItemByIdentifier_0_0, v946.Skin);
                        if v948 and v948.Parent then
                            v948.Exist.Text = ("<font color=\"rgb(34, 255, 86)\">%*</font> EXIST"):format((v67(l_l_v191_ItemByIdentifier_0_0)));
                            v948.Exist.Visible = l_l_v191_ItemByIdentifier_0_0 ~= -1;
                            local l_AbsoluteContentSize_2 = v948.UIListLayout.AbsoluteContentSize;
                            v948.Size = UDim2.fromOffset(l_AbsoluteContentSize_2.X, l_AbsoluteContentSize_2.Y + 11);
                            local l_l_UserInputService_0_MouseLocation_2 = l_UserInputService_0:GetMouseLocation();
                            v948.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_2.X + v942.X, l_l_UserInputService_0_MouseLocation_2.Y + v942.Y);
                        end;
                    end;
                end);
            else
                v948.Exist.Text = ("<font color=\"rgb(34, 255, 86)\">%*</font> EXIST"):format((v67(l_l_v191_ItemByIdentifier_0_0)));
                v948.Exist.Visible = l_l_v191_ItemByIdentifier_0_0 ~= -1;
                local l_AbsoluteContentSize_3 = v948.UIListLayout.AbsoluteContentSize;
                v948.Size = UDim2.fromOffset(l_AbsoluteContentSize_3.X, l_AbsoluteContentSize_3.Y + 11);
                local l_l_UserInputService_0_MouseLocation_3 = l_UserInputService_0:GetMouseLocation();
                v948.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_3.X + v942.X, l_l_UserInputService_0_MouseLocation_3.Y + v942.Y);
            end;
            v948.Rarity.UIGradient.Color = l_UIBtn_ColorGradient_1;
            v948.Rarity.RarityTxt.Text = string.upper(v22.Rarities[v955.Rarity]);
            v948.FestiveText.Visible = v946.Festive == true;
            if v955.CaseAssociation then
                v948.CaseName.Text = v955.CaseAssociation;
                local l_GetTextBoundsParams_0 = Instance.new("GetTextBoundsParams");
                l_GetTextBoundsParams_0.Text = v948.CaseName.Text;
                l_GetTextBoundsParams_0.Font = v948.CaseName.FontFace;
                l_GetTextBoundsParams_0.Size = v948.CaseName.TextSize;
                l_GetTextBoundsParams_0.Width = v948.CaseName.AbsoluteSize.X;
                l_GetTextBoundsParams_0.RichText = true;
                local l_l_TextService_0_TextBoundsAsync_0 = l_TextService_0:GetTextBoundsAsync(l_GetTextBoundsParams_0);
                v948.CaseName.Size = UDim2.fromOffset(236, math.ceil(l_l_TextService_0_TextBoundsAsync_0.Y) / 14 * 12);
            else
                v948.CaseName.Visible = false;
            end;
            if v946.FragTrakr then
                v948.Fragtrakr.Text = string.format("%s: %s", string.upper(v22.FragTrakrTypeNames[v946.FragTrakr]), (v67(v946.FragTrakrCount)));
            else
                v948.Fragtrakr.Visible = false;
                v948.FragtrakrLabel.Visible = false;
            end;
            if v946.Float ~= -1 then
                local l_v22_SkinCondition_1 = v22:GetSkinCondition(v946);
                v948.Wear.Text = string.upper(v22.SkinConditionNiceNames[l_v22_SkinCondition_1]);
            else
                v948.Wear.Visible = false;
            end;
        end;
    elseif v946.CATEGORY == "Case" then
        local v969 = v26[v946.CaseType];
        v951 = v969.NiceName;
        if v969.SubText then
            v948.CaseName.Text = v969.SubText;
        else
            v948.CaseName.Visible = false;
        end;
        v948.FX.Visible = false;
        v948.Rarity.Visible = false;
        v948.Fragtrakr.Visible = false;
        v948.FragtrakrLabel.Visible = false;
        v948.Wear.Visible = false;
        v948.Exist.Visible = false;
    end;
    v948.ItemName.mText.UIGradient.Color = l_UIBtn_ColorGradient_1;
    v948.ItemName.mText.UIStroke.UIGradient.Color = v950;
    v38(v948.ItemName.mText, v951);
    v943:GiveTask(v948);
    v943:GiveTask(l_UserInputService_0.InputChanged:Connect(function(v970, v971) --[[ Line: 4522 ]]
        -- upvalues: v943 (ref), v948 (copy), l_UserInputService_0 (ref), v942 (ref)
        if v970.UserInputType == Enum.UserInputType.MouseWheel and v971 then
            v943:CleanUp();
            return;
        else
            if v970.UserInputType == Enum.UserInputType.MouseMovement or v970.UserInputType == Enum.UserInputType.Gamepad1 or v970.UserInputType == Enum.UserInputType.Touch then
                local l_AbsoluteContentSize_4 = v948.UIListLayout.AbsoluteContentSize;
                v948.Size = UDim2.fromOffset(l_AbsoluteContentSize_4.X, l_AbsoluteContentSize_4.Y + 11);
                local l_l_UserInputService_0_MouseLocation_4 = l_UserInputService_0:GetMouseLocation();
                v948.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_4.X + v942.X, l_l_UserInputService_0_MouseLocation_4.Y + v942.Y);
            end;
            return;
        end;
    end));
    local l_AbsoluteContentSize_5 = v948.UIListLayout.AbsoluteContentSize;
    v948.Size = UDim2.fromOffset(l_AbsoluteContentSize_5.X, l_AbsoluteContentSize_5.Y + 11);
    local l_l_UserInputService_0_MouseLocation_5 = l_UserInputService_0:GetMouseLocation();
    v948.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_5.X + v942.X, l_l_UserInputService_0_MouseLocation_5.Y + v942.Y);
    v948.Parent = v945.MiscUI;
end;
v0.PingHover = function(v976, v977) --[[ Line: 4535 ]] --[[ Name: PingHover ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v182 (copy), v0 (copy), l_TextService_0 (copy), l_UserInputService_0 (copy), v942 (copy), l_RunService_0 (copy)
    if v976.CurrentPingIconHovering == v977 then
        return;
    else
        v976.CurrentPingIconHovering = v977;
        local v978 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.Ping:Clone();
        v978.Parent = v976.MiscUI;
        local l_TextSize_0 = v978.TextSize;
        local l_Font_0 = v978.Font;
        local v981 = Vector2.new(10000, 10000);
        local v982 = v977:GetAttribute("p") or -1;
        local function v988(v983) --[[ Line: 4550 ]] --[[ Name: getCol ]]
            -- upvalues: v182 (ref)
            local v984 = v182[0];
            local v985 = -1;
            for v986, v987 in pairs(v182) do
                if v986 < v983 and v985 < v986 then
                    v985 = v986;
                    v984 = v987;
                end;
            end;
            return v984.col;
        end;
        v978.TextColor3 = v982 ~= -1 and v988(v982) or Color3.fromRGB(255, 255, 255);
        local l_IngameLeaderboard_0 = v0.MenuUI.IngameLeaderboard;
        while v977.Parent and v976.CurrentPingIconHovering == v977 and l_IngameLeaderboard_0.Visible do
            local l_v977_Attribute_0 = v977:GetAttribute("p");
            if l_v977_Attribute_0 and v982 ~= l_v977_Attribute_0 then
                v978.TextColor3 = v988(l_v977_Attribute_0);
                v982 = l_v977_Attribute_0;
            end;
            v978.Text = ("%*ms"):format(l_v977_Attribute_0 and tostring(l_v977_Attribute_0) or "???");
            local _ = l_TextService_0:GetTextSize(v978.Text, l_TextSize_0, l_Font_0, v981);
            local l_l_UserInputService_0_MouseLocation_6 = l_UserInputService_0:GetMouseLocation();
            v978.Position = UDim2.fromOffset(l_l_UserInputService_0_MouseLocation_6.X + v942.X * 2, l_l_UserInputService_0_MouseLocation_6.Y + v942.Y * 2);
            l_RunService_0.Heartbeat:Wait();
        end;
        if v976.CurrentPingIconHovering == v977 then
            v976.CurrentPingIconHovering = nil;
        end;
        v978:Destroy();
        return;
    end;
end;
v0.SetCoreGuiEnabled = function(v993, v994, v995) --[[ Line: 4592 ]] --[[ Name: SetCoreGuiEnabled ]]
    -- upvalues: l_StarterGui_0 (copy)
    if not v993.BufferedCoreGuiEnabledStates[v994.Name] then
        v993.BufferedCoreGuiEnabledStates[v994.Name] = 0;
    end;
    if v995 then
        local l_BufferedCoreGuiEnabledStates_0 = v993.BufferedCoreGuiEnabledStates;
        local l_Name_1 = v994.Name;
        l_BufferedCoreGuiEnabledStates_0[l_Name_1] = l_BufferedCoreGuiEnabledStates_0[l_Name_1] + 1;
    else
        local l_BufferedCoreGuiEnabledStates_1 = v993.BufferedCoreGuiEnabledStates;
        local l_Name_2 = v994.Name;
        l_BufferedCoreGuiEnabledStates_1[l_Name_2] = l_BufferedCoreGuiEnabledStates_1[l_Name_2] - 1;
    end;
    l_StarterGui_0:SetCoreGuiEnabled(v994, v993.BufferedCoreGuiEnabledStates[v994.Name] and v993.BufferedCoreGuiEnabledStates[v994.Name] >= 0);
end;
v0.CreateUIItemButton = function(v1000, v1001, v1002, _, v1004) --[[ Line: 4605 ]] --[[ Name: CreateUIItemButton ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v15 (copy), v0 (copy), v26 (copy)
    local v1005 = l_ReplicatedStorage_0.Assets.UI._Templates.Buttons.CommonItem:Clone();
    if table.find(v1000.NewItemUIDS, v1002.UID) then
        v1005.Alert.Visible = true;
        local v1006 = false;
        local v1007 = false;
        local v1008 = v15.new();
        v0:InventoryAlertBlip(true);
        do
            local l_v1006_0, l_v1007_0 = v1006, v1007;
            v1008:GiveTask(v1005.AncestryChanged:Connect(function() --[[ Line: 4617 ]]
                -- upvalues: l_v1006_0 (ref), v1005 (copy), v1008 (copy)
                if l_v1006_0 then
                    return;
                elseif v1005.Parent then
                    return;
                else
                    v1008:CleanUp();
                    return;
                end;
            end));
            v1008:GiveTask(v1005.MouseEnter:Connect(function() --[[ Line: 4624 ]]
                -- upvalues: l_v1006_0 (ref), v1005 (copy), l_v1007_0 (ref), v1008 (copy)
                if l_v1006_0 then
                    return;
                else
                    v1005.Alert.Visible = false;
                    l_v1007_0 = true;
                    v1008:CleanUp();
                    return;
                end;
            end));
            v1008:GiveTask(function() --[[ Line: 4633 ]]
                -- upvalues: l_v1006_0 (ref), l_v1007_0 (ref), v1000 (copy), v1002 (copy), v0 (ref)
                l_v1006_0 = true;
                if l_v1007_0 then
                    local v1011 = table.find(v1000.NewItemUIDS, v1002.UID);
                    if v1011 then
                        table.remove(v1000.NewItemUIDS, v1011);
                    end;
                    v0:InventoryAlertBlip(#v1000.NewItemUIDS ~= 0);
                end;
            end);
        end;
    end;
    if v1001 == "Skin" then
        v1000:SetSkinUIButtonAppearance(v1005, v1002);
    elseif v1001 == "Case" then
        local v1012 = v26[v1002.CaseType];
        v1005.Info.Visible = false;
        v1005.Equipped.Visible = false;
        v1005.Icon.Position = UDim2.fromScale(0.5, 0.5);
        v1005.IconBG.Position = UDim2.new(0.5, 1, 0.5, 2);
        v1005.Icon.Size = UDim2.fromScale(1, 1);
        v1005.IconBG.Size = UDim2.fromScale(1, 1);
        if v1012.BGColor then
            v1005.BackgroundColor3 = v1012.BGColor;
        end;
        v1005.Icon.Image = v1012.ImageID;
        v1005.IconBG.Image = v1012.ImageID;
    end;
    local function v1013() --[[ Line: 4668 ]]
        -- upvalues: v1000 (copy), v1005 (copy), v1002 (copy)
        v1000:KillCurrentHover();
        if not v1000.HoversAllowed then
            return;
        else
            v1000.CurrentBtnHovering = v1005;
            v1000:Hover(v1002);
            return;
        end;
    end;
    local function v1014() --[[ Line: 4678 ]]
        -- upvalues: v1000 (copy), v1005 (copy)
        if v1000.CurrentBtnHovering == v1005 then
            v1000:KillCurrentHover();
        end;
    end;
    if v1004 then
        v0:InitializeButton(v1005, v1004, true, 1.08, nil, v1005.Icon, {
            menter = v1013, 
            mleave = v1014
        });
    else
        v1005.MouseEnter:Connect(v1013);
        v1005.MouseLeave:Connect(v1014);
    end;
    v1005.Name = v1002.UID;
    return v1005;
end;
v0.BindCategories = function(_, v1016, v1017, v1018) --[[ Line: 4700 ]] --[[ Name: BindCategories ]]
    -- upvalues: l_TweenService_0 (copy), v0 (copy)
    if #v1016 ~= #v1017 then
        error("UIController::Can't bind categories because the two arrays are not related.");
    end;
    local v1019 = 0;
    local v1020 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local function v1027(v1021, v1022) --[[ Line: 4709 ]] --[[ Name: changeTabPositioning ]]
        -- upvalues: v1017 (copy), l_TweenService_0 (ref), v1020 (copy)
        for v1023, v1024 in ipairs(v1017) do
            if v1023 == v1021 then
                l_TweenService_0:Create(v1024, v1020, {
                    Position = UDim2.fromScale(0.5, 0.5)
                }):Play();
            else
                local v1025 = math.abs(v1023 - v1021);
                local v1026 = UDim2.fromScale(v1023 < v1021 and -(v1025 + 0.5) or v1025 + 0.5, 0.5);
                if v1022 then
                    v1024.Position = v1026;
                else
                    l_TweenService_0:Create(v1024, v1020, {
                        Position = v1026
                    }):Play();
                end;
            end;
        end;
    end;
    v1027(1, true);
    local function v1033(v1028) --[[ Line: 4734 ]] --[[ Name: category_swapTo ]]
        -- upvalues: v1019 (ref), v1017 (copy), v1027 (copy), v1020 (copy)
        v1019 = v1019 + 1;
        local l_v1019_0 = v1019;
        local v1030 = table.find(v1017, v1028);
        if not v1030 then
            return;
        else
            v1028.Visible = true;
            v1027(v1030, false);
            task.delay(v1020.Time, function() --[[ Line: 4748 ]]
                -- upvalues: l_v1019_0 (copy), v1019 (ref), v1017 (ref), v1028 (copy)
                if l_v1019_0 ~= v1019 then
                    return;
                else
                    for _, v1032 in pairs(v1017) do
                        v1032.Visible = v1032 == v1028;
                    end;
                    return;
                end;
            end);
            return;
        end;
    end;
    for _, v1035 in pairs(v1016) do
        v0:InitializeButton(v1035, function() --[[ Line: 4760 ]]
            -- upvalues: v1016 (copy), v1035 (copy), l_TweenService_0 (ref), v1020 (copy), v1017 (copy), v1033 (copy), v1018 (copy)
            for _, v1037 in pairs(v1016) do
                if v1037 ~= v1035 then
                    v1037.mName.Visible = false;
                    v1037.mNameBG.Visible = false;
                    v1037.AutoButtonColor = true;
                    l_TweenService_0:Create(v1037, v1020, {
                        BackgroundColor3 = Color3.fromRGB(24, 24, 24)
                    }):Play();
                    l_TweenService_0:Create(v1037.ImageLabel, v1020, {
                        ImageColor3 = Color3.fromRGB(235, 237, 244)
                    }):Play();
                end;
            end;
            l_TweenService_0:Create(v1035, v1020, {
                BackgroundColor3 = Color3.fromRGB(219, 221, 227)
            }):Play();
            l_TweenService_0:Create(v1035.ImageLabel, v1020, {
                ImageColor3 = Color3.fromRGB(21, 21, 21)
            }):Play();
            v1035.mName.Visible = true;
            v1035.mNameBG.Visible = true;
            v1035.AutoButtonColor = false;
            for _, v1039 in pairs(v1017) do
                if v1039.Name == v1035.Name then
                    v1033(v1039);
                    if v1018 then
                        v1018(v1039.Name);
                    end;
                    return;
                end;
            end;
        end, false, 5, nil, v1035:FindFirstChild("ImageLabel"));
    end;
    return function(v1040) --[[ Line: 4791 ]]
        -- upvalues: v1016 (copy), l_TweenService_0 (ref), v1020 (copy), v1033 (copy), v1017 (copy), v1018 (copy)
        for _, v1042 in pairs(v1016) do
            local v1043 = v1042 ~= v1016[v1040];
            v1042.mName.Visible = not v1043;
            v1042.mNameBG.Visible = not v1043;
            v1042.AutoButtonColor = v1043;
            l_TweenService_0:Create(v1042, v1020, {
                BackgroundColor3 = v1043 and Color3.fromRGB(24, 24, 24) or Color3.fromRGB(219, 221, 227)
            }):Play();
            l_TweenService_0:Create(v1042.ImageLabel, v1020, {
                ImageColor3 = v1043 and Color3.fromRGB(235, 237, 244) or Color3.fromRGB(21, 21, 21)
            }):Play();
        end;
        v1033(v1017[v1040]);
        if v1018 then
            v1018(v1017[v1040].Name);
        end;
    end;
end;
v0.ViewCase = function(_, v1045, v1046) --[[ Line: 4810 ]] --[[ Name: ViewCase ]]
    -- upvalues: v26 (copy), v22 (copy), v0 (copy), v38 (copy), v67 (copy), v21 (copy), l_TweenService_0 (copy)
    local v1047 = v26[v1046];
    if not v1047 then
        warn("CRITICAL: UIController::Couldn't find case config for case " .. v1046);
        return;
    else
        for _, v1049 in pairs(v1045.CaseContents:GetChildren()) do
            if v1049:IsA("GuiButton") or v1049:IsA("Frame") then
                v1049:Destroy();
            end;
        end;
        local v1050 = {};
        local v1051 = {};
        local v1052 = table.create(#v22.Rarities, 0);
        local function v1064(v1053) --[[ Line: 4827 ]] --[[ Name: createFrameForSkinPreviewAndAdd ]]
            -- upvalues: v22 (ref), v1050 (copy), v1051 (copy), v1052 (copy), v0 (ref), v1045 (copy)
            local v1054 = v22.Skins[v1053];
            if not v1054 then
                warn("StoreController::ViewCase::Could not create a preview frame for skin " .. v1053 .. " because no skin data was found.");
                return;
            else
                local v1055 = {
                    CATEGORY = "Skin", 
                    ObtainedUNIXTime = 0, 
                    Skin = v1053, 
                    UID = "!", 
                    Float = -1
                };
                if v1054.Rarity == 6 or v1054.Rarity == 7 then
                    local v1056 = v1054.Rarity == 6 and v1050 or v1051;
                    if #v1056 == 0 then
                        local l_v1052_0 = v1052;
                        local l_Rarity_0 = v1054.Rarity;
                        l_v1052_0[l_Rarity_0] = l_v1052_0[l_Rarity_0] + 1;
                    end;
                    table.insert(v1056, v1053);
                    return;
                else
                    local l_v1052_1 = v1052;
                    local l_Rarity_1 = v1054.Rarity;
                    l_v1052_1[l_Rarity_1] = l_v1052_1[l_Rarity_1] + 1;
                    l_v1052_1 = v0:CreateUIItemButton("Skin", v1055, false, function(v1061, v1062) --[[ Line: 4857 ]]
                        -- upvalues: v0 (ref), v1055 (copy)
                        if v0.ModalsOpenCnt > 0 then
                            return;
                        else
                            v0:Dropdown(Vector2.new(v1061, v1062), {
                                {
                                    Name = "Inspect", 
                                    Active = true, 
                                    BGColor = Color3.fromRGB(219, 221, 227)
                                }
                            }, function(_) --[[ Line: 4871 ]]
                                -- upvalues: v0 (ref), v1055 (ref)
                                v0.MenuUI.Store.Visible = false;
                                v0:InspectSkin(v1055);
                            end);
                            return;
                        end;
                    end);
                    l_v1052_1.LayoutOrder = v1054.Rarity;
                    l_v1052_1.Parent = v1045.CaseContents;
                    return;
                end;
            end;
        end;
        local function _(v1065, v1066) --[[ Line: 4883 ]] --[[ Name: addGroupedFrame ]]
            -- upvalues: v0 (ref), v1045 (copy)
            local l_v0_GroupedSkinPreviewFrame_0 = v0:CreateGroupedSkinPreviewFrame(v1066, v1065);
            l_v0_GroupedSkinPreviewFrame_0.LayoutOrder = v1066;
            l_v0_GroupedSkinPreviewFrame_0.Parent = v1045.CaseContents;
        end;
        for _, v1070 in pairs(v1047.Contents) do
            if typeof(v1070) == "table" then
                for v1071, _ in pairs(v1070) do
                    v1064(v1071);
                end;
            else
                v1064(v1070);
            end;
        end;
        if #v1050 > 0 then
            local l_v0_GroupedSkinPreviewFrame_1 = v0:CreateGroupedSkinPreviewFrame(6, v1050);
            l_v0_GroupedSkinPreviewFrame_1.LayoutOrder = 6;
            l_v0_GroupedSkinPreviewFrame_1.Parent = v1045.CaseContents;
        end;
        if #v1051 > 0 then
            local l_v0_GroupedSkinPreviewFrame_2 = v0:CreateGroupedSkinPreviewFrame(7, v1051);
            l_v0_GroupedSkinPreviewFrame_2.LayoutOrder = 7;
            l_v0_GroupedSkinPreviewFrame_2.Parent = v1045.CaseContents;
        end;
        for v1075, v1076 in pairs(v22.Rarities) do
            local v1077 = v1047.Chance[v1075];
            if v1077 then
                local l_FirstChild_5 = v0.MenuUI.Store.Bottom.ViewCase.LeftSideInfo.Rarities:FindFirstChild(v1076);
                if l_FirstChild_5 then
                    l_FirstChild_5.Percent.Text = tostring(v1077) .. "%";
                end;
            end;
        end;
        v38(v1045.LeftSideInfo.Case.mName.mText, v1047.NiceName);
        v1045.LeftSideInfo.Case.ItemIcon.Image = v1047.ImageID;
        local l_PurchaseCoins_0 = v1045.Buttons:FindFirstChild("PurchaseCoins");
        local l_PurchasePremium_0 = v1045.Buttons:FindFirstChild("PurchasePremium");
        if l_PurchaseCoins_0 then
            l_PurchaseCoins_0.Coins.Amount.Text = v67(v1047.FreeCurrencyPrice);
            l_PurchaseCoins_0.Visible = v1047.CanBeBoughtWithFreeCurrency;
        end;
        if l_PurchasePremium_0 then
            l_PurchasePremium_0.Coins.Amount.Text = v67(v1047.PremiumCurrencyPrice);
            l_PurchasePremium_0.Visible = v1047.CanBeBoughtWithPremiumCurrency and not v21.PolicyInfo.ArePaidRandomItemsRestricted and v21.PolicyInfo.IsPaidItemTradingAllowed;
        end;
        v1045.LeftSideInfo.Case.AnchorPoint = Vector2.new(0.2, 0);
        v1045.LeftSideInfo.Case.ItemIcon.ImageTransparency = 1;
        v1045.LeftSideInfo.Case.mName.mText.TextTransparency = 1;
        v1045.LeftSideInfo.Case.mName.mTextBG.TextTransparency = 1;
        v1045.Visible = true;
        local v1081 = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
        l_TweenService_0:Create(v1045.LeftSideInfo.Case, v1081, {
            AnchorPoint = Vector2.zero
        }):Play();
        l_TweenService_0:Create(v1045.LeftSideInfo.Case.ItemIcon, v1081, {
            ImageTransparency = 0
        }):Play();
        l_TweenService_0:Create(v1045.LeftSideInfo.Case.mName.mText, v1081, {
            TextTransparency = 0
        }):Play();
        l_TweenService_0:Create(v1045.LeftSideInfo.Case.mName.mTextBG, v1081, {
            TextTransparency = 0
        }):Play();
        return;
    end;
end;
local v1082 = nil;
v0.ExitInspectingSkin = function(v1083, v1084) --[[ Line: 4958 ]] --[[ Name: ExitInspectingSkin ]]
    -- upvalues: l_SoundService_0 (copy), v0 (copy), v21 (copy), v1082 (ref), v31 (copy)
    if not v1083.SkinInspecting then
        return;
    else
        l_SoundService_0:SetListener(Enum.ListenerType.Camera);
        v1083.SkinInspecting = false;
        v0.LobbyUI.Enabled = not v21.Cache.InMatch;
        if not v21.Cache.InMatch and v1083.CurrentTab then
            v0:ChangeTab(v1083.CurrentTab, true, true, true);
        end;
        v0.MenuUI.Inspect.Visible = false;
        v1083:CheckMobileControlsShouldBeVisible();
        local function v1085() --[[ Line: 4975 ]]
            -- upvalues: v1082 (ref), v31 (ref)
            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
            workspace.CurrentCamera.CFrame = v1082;
            v31:LockFOV(false);
            v31:ApplyToGameCamera();
        end;
        if not v1084 then
            v0:QuickFade(v1085);
            return;
        else
            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
            workspace.CurrentCamera.CFrame = v1082;
            v31:LockFOV(false);
            v31:ApplyToGameCamera();
            return;
        end;
    end;
end;
v0.InspectSkin = function(v1086, v1087) --[[ Line: 4990 ]] --[[ Name: InspectSkin ]]
    -- upvalues: v21 (copy), v1082 (ref), l_SoundService_0 (copy), v22 (copy), l_ReplicatedStorage_0 (copy), l_UserInputService_0 (copy), v15 (copy), v31 (copy), v32 (copy), v33 (copy), v38 (copy), v67 (copy), l_TextService_0 (copy), v78 (copy), l_RunService_0 (copy), l_TweenService_0 (copy), l_l_LocalPlayer_0_Mouse_0 (copy)
    if v1086.SkinInspecting or not v1086.CanInspect or v21.Cache.TeleportingToShootingRange or v1086.MapVoting or v21.Cache.InMatch then
        return;
    else
        v1082 = workspace.CurrentCamera.CFrame;
        l_SoundService_0:SetListener(Enum.ListenerType.CFrame, v1082);
        v1086:KillCurrentHover();
        local v1088 = v22.Skins[v1087.Skin];
        local l_FirstChild_6 = l_ReplicatedStorage_0.Assets.SkinPreviewModels[v1088.WeaponType == "Gun" and "Firearm" or "Melee"]:FindFirstChild(v1088.OriginalTool);
        if not l_FirstChild_6 then
            return;
        else
            local l_l_UserInputService_0_LastInputType_0 = l_UserInputService_0:GetLastInputType();
            local v1091 = l_l_UserInputService_0_LastInputType_0 == Enum.UserInputType.Gamepad1;
            local v1092 = not v1091 and l_l_UserInputService_0_LastInputType_0 == Enum.UserInputType.Touch and not l_UserInputService_0.KeyboardEnabled;
            v1086.MenuUI.Inspect.Buttons._CLOSE_BTN.PCButton_Leave.Visible = not v1092 and not v1091;
            v1086.MenuUI.Inspect.Buttons._CLOSE_BTN.ControllerButton_Leave.Visible = not v1092 and v1091;
            local v1093 = v15.new();
            local l_DepthOfFieldEffect_0 = Instance.new("DepthOfFieldEffect");
            l_DepthOfFieldEffect_0.Name = "SkinInspectingDepthEffect";
            l_DepthOfFieldEffect_0.FarIntensity = 1;
            l_DepthOfFieldEffect_0.FocusDistance = 0;
            l_DepthOfFieldEffect_0.InFocusRadius = 7.855;
            l_DepthOfFieldEffect_0.NearIntensity = 1;
            l_DepthOfFieldEffect_0.Enabled = false;
            l_DepthOfFieldEffect_0.Parent = workspace.CurrentCamera;
            v1093:GiveTask(l_DepthOfFieldEffect_0);
            v1086.MenuUI.Inventory.Visible = false;
            v1086.MenuUI.OtherPlayerInventory.Visible = false;
            l_UserInputService_0.MouseIconEnabled = true;
            local l_v22_SkinCondition_2 = v22:GetSkinCondition(v1087);
            local v1096 = v22.Rarities[v1088.Rarity];
            local v1097 = workspace.InspectRange.CamPart.CFrame * CFrame.new(0, 0, 3);
            local l_CFrame_0 = workspace.InspectRange.CamPart.CFrame;
            local v1099 = workspace.InspectRange.GunPivot.CFrame * CFrame.new(0, 0, -3);
            local l_CFrame_1 = workspace.InspectRange.GunPivot.CFrame;
            local l_identity_0 = CFrame.identity;
            local _ = l_CFrame_1.Rotation;
            local v1103 = false;
            local v1104 = 0;
            v1086.SkinInspecting = true;
            v1086.LobbyUI.Enabled = false;
            v1086.MobileControls.Enabled = false;
            v1086:QuickFade(function() --[[ Line: 5051 ]]
                -- upvalues: v31 (ref), v1097 (copy), l_FirstChild_6 (ref), l_CFrame_1 (copy), v1093 (copy), v1088 (copy), l_v22_SkinCondition_2 (copy), v32 (ref), v1087 (copy), v33 (ref), v1086 (copy), v38 (ref), v22 (ref), v1096 (copy), l_ReplicatedStorage_0 (ref), v67 (ref), l_TextService_0 (ref), v78 (ref)
                v31:LockFOV(true);
                workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                workspace.CurrentCamera.CFrame = v1097;
                workspace.CurrentCamera.FieldOfView = 70;
                l_FirstChild_6 = l_FirstChild_6:Clone();
                l_FirstChild_6.Name = "SkinPreviewModel";
                l_FirstChild_6:PivotTo(l_CFrame_1);
                v1093:GiveTask(l_FirstChild_6);
                if v1088.ApplyFunc then
                    v1088.ApplyFunc(l_FirstChild_6, l_v22_SkinCondition_2);
                end;
                v32(l_FirstChild_6, v1087);
                if v1087.Festive then
                    v33(l_FirstChild_6, v1088);
                end;
                l_FirstChild_6.Parent = workspace.CurrentCamera;
                if v1088.CaseAssociation then
                    v1086.MenuUI.Inspect.TopInfo.Case.Visible = true;
                    v38(v1086.MenuUI.Inspect.TopInfo.Case.mText, string.upper(v1088.CaseAssociation));
                else
                    v1086.MenuUI.Inspect.TopInfo.Case.Visible = false;
                end;
                v38(v1086.MenuUI.Inspect.TopInfo.Info.Base.mText, v22:GetFullSkinName(v1087, true));
                v38(v1086.MenuUI.Inspect.TopInfo.Info.SkinName.mText, string.upper(v1088.NiceName));
                v38(v1086.MenuUI.Inspect.TopInfo.Rarity.mText, string.upper(v1096));
                v1086.MenuUI.Inspect.BottomInfo.Count.Visible = false;
                v1086.MenuUI.Inspect.BottomInfo.Festive.Visible = v1087.Festive == true;
                task.defer(function() --[[ Line: 5088 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref), v1087 (ref), v1086 (ref), v67 (ref)
                    local v1105 = l_ReplicatedStorage_0.Remotes.PlayerData.Skins.GlobalSkinIndexGetSkinCount:InvokeServer(v1087.Skin);
                    if not v1086.SkinInspecting then
                        return;
                    else
                        if v1105 ~= -1 then
                            v1086.MenuUI.Inspect.BottomInfo.Count.mText.Text = ("<font color=\"rgb(34, 255, 86)\">%*</font> EXIST"):format((v67(v1105)));
                            v1086.MenuUI.Inspect.BottomInfo.Count.mTextBG.Text = v67(v1105) .. " EXIST";
                            v1086.MenuUI.Inspect.BottomInfo.Count.Visible = true;
                        end;
                        return;
                    end;
                end);
                local l_Base_0 = v1086.MenuUI.Inspect.TopInfo.Info.Base;
                local l_SkinName_0 = v1086.MenuUI.Inspect.TopInfo.Info.SkinName;
                local l_TrackerInfo_0 = v1086.MenuUI.Inspect.BottomInfo.TrackerInfo;
                local l_l_TextService_0_TextSize_3 = l_TextService_0:GetTextSize(l_Base_0.mText.Text, l_Base_0.mText.TextSize, l_Base_0.mText.Font, Vector2.new(10000, l_Base_0.Size.Y.Offset));
                v1086.MenuUI.Inspect.TopInfo.Info.Base.Size = UDim2.fromOffset(l_l_TextService_0_TextSize_3.X, v1086.MenuUI.Inspect.TopInfo.Info.Base.Size.Y.Offset);
                local l_l_TextService_0_TextSize_4 = l_TextService_0:GetTextSize(l_SkinName_0.mText.Text, l_SkinName_0.mText.TextSize, l_SkinName_0.mText.Font, Vector2.new(10000, l_SkinName_0.Size.Y.Offset));
                v1086.MenuUI.Inspect.TopInfo.Info.SkinName.Size = UDim2.fromOffset(l_l_TextService_0_TextSize_4.X, v1086.MenuUI.Inspect.TopInfo.Info.Base.Size.Y.Offset);
                if v1087.FragTrakr and v1087.FragTrakrCount ~= nil then
                    l_TrackerInfo_0.Visible = true;
                    v38(v1086.MenuUI.Inspect.BottomInfo.TrackerInfo.Stat.mText, string.format("%s: %s", string.upper(v22.FragTrakrTypeNames[v1087.FragTrakr]), (v67(v1087.FragTrakrCount))));
                    local l_l_TextService_0_TextSize_5 = l_TextService_0:GetTextSize(l_TrackerInfo_0.Stat.mText.Text, l_TrackerInfo_0.Stat.mText.TextSize, l_TrackerInfo_0.Stat.mText.Font, Vector2.new(1000, l_TrackerInfo_0.Stat.Size.Y.Offset));
                    l_TrackerInfo_0.Stat.Size = UDim2.fromOffset(l_l_TextService_0_TextSize_5.X, l_TrackerInfo_0.Stat.Size.Y.Offset);
                else
                    l_TrackerInfo_0.Visible = false;
                end;
                v1086.MenuUI.Inspect.TopInfo.Info.Base.mText.UIGradient.Color = v22.RaritiesConfig[v1096].UIBtn_ColorGradient;
                v1086.MenuUI.Inspect.TopInfo.Rarity.mText.UIGradient.Color = v22.RaritiesConfig[v1096].UIBtn_ColorGradient;
                v1086.MenuUI.Inspect.TopInfo.Info.SkinName.mText.UIGradient.Color = v22.RaritiesConfig[v1096].UIBtn_ColorGradient;
                if v1087.KillEffect or v1087.UnusualTracer then
                    v1086.MenuUI.Inspect.BottomInfo.Effect.Visible = true;
                    v38(v1086.MenuUI.Inspect.BottomInfo.Effect.mText, "FX: " .. v78(v1087));
                else
                    v1086.MenuUI.Inspect.BottomInfo.Effect.Visible = false;
                end;
                local v1112 = true;
                if v1087.UID ~= "{0}" then
                    v1112 = v1087.UID == "{1}";
                end;
                for _, v1114 in pairs(v1086.MenuUI.Inspect.BottomInfo.Info:GetChildren()) do
                    if v1114:IsA("TextLabel") then
                        if v1112 then
                            v1114.Visible = false;
                        else
                            v1114.Visible = v1114.Name == "Condition_" .. l_v22_SkinCondition_2 and v1087.Float ~= -1 or v1114.Name == "Rarity_" .. v1096;
                        end;
                    end;
                end;
                v1086.MenuUI.Inspect.BottomInfo.Untradable.Visible = v1087.Untradable;
                v1086.MenuUI.Inspect.Visible = true;
            end);
            task.spawn(function() --[[ Line: 5173 ]]
                -- upvalues: l_identity_0 (ref), v1086 (copy), l_RunService_0 (ref), l_TweenService_0 (ref), v1097 (copy), l_CFrame_0 (copy), l_FirstChild_6 (ref), v1099 (copy), l_CFrame_1 (copy), v1082 (ref)
                local v1115 = 0;
                local function _(v1116) --[[ Line: 5176 ]] --[[ Name: getGunCfWithRot ]]
                    -- upvalues: l_identity_0 (ref)
                    return v1116 * l_identity_0;
                end;
                while v1115 < 1 and v1086.SkinInspecting do
                    v1115 = v1115 + l_RunService_0.RenderStepped:Wait();
                    if v1115 <= 1 then
                        local l_l_TweenService_0_Value_0 = l_TweenService_0:GetValue(v1115 / 1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                        workspace.CurrentCamera.CFrame = v1097:Lerp(l_CFrame_0, l_l_TweenService_0_Value_0);
                        l_FirstChild_6:PivotTo(v1099:Lerp(l_CFrame_1, l_l_TweenService_0_Value_0) * l_identity_0);
                    else
                        break;
                    end;
                end;
                if not v1086.SkinInspecting then
                    workspace.CurrentCamera.CFrame = v1082;
                    return;
                else
                    workspace.CurrentCamera.CFrame = l_CFrame_0;
                    l_FirstChild_6:PivotTo(l_CFrame_1 * l_identity_0);
                    while v1086.SkinInspecting do
                        local v1119 = l_RunService_0.RenderStepped:Wait();
                        l_FirstChild_6:PivotTo(l_FirstChild_6.WorldPivot:Lerp(l_CFrame_1 * l_identity_0, 42 * v1119));
                    end;
                    return;
                end;
            end);
            local function _(v1120) --[[ Line: 5209 ]] --[[ Name: rotate_gun ]]
                -- upvalues: l_identity_0 (ref)
                l_identity_0 = CFrame.Angles(0, math.rad(v1120.X), 0) * CFrame.Angles(math.rad(-v1120.Y), 0, 0) * l_identity_0;
            end;
            v1093:GiveTask(l_UserInputService_0.TouchMoved:Connect(function(v1122, v1123) --[[ Line: 5213 ]]
                -- upvalues: v1103 (ref), l_identity_0 (ref)
                if v1123 then
                    return;
                elseif not v1103 then
                    return;
                else
                    local v1124 = Vector2.new(v1122.Delta.X, -v1122.Delta.Y);
                    l_identity_0 = CFrame.Angles(0, math.rad(v1124.X), 0) * CFrame.Angles(math.rad(-v1124.Y), 0, 0) * l_identity_0;
                    return;
                end;
            end));
            local l_zero_0 = Vector2.zero;
            v1093:GiveTask(l_UserInputService_0.InputChanged:Connect(function(v1126, _) --[[ Line: 5222 ]]
                -- upvalues: l_zero_0 (ref), v1103 (ref), v1104 (ref), l_RunService_0 (ref), l_identity_0 (ref)
                if v1126.KeyCode == Enum.KeyCode.Thumbstick2 then
                    if v1126.Position.Magnitude > 0.1 then
                        l_zero_0 = Vector2.new(v1126.Position.X, v1126.Position.Y);
                        if not v1103 then
                            v1103 = true;
                            v1104 = v1104 + 1;
                            local l_v1104_0 = v1104;
                            while v1103 and l_v1104_0 == v1104 do
                                local v1129 = l_RunService_0.RenderStepped:Wait();
                                local v1130 = l_zero_0 * v1129 * 180;
                                l_identity_0 = CFrame.Angles(0, math.rad(v1130.X), 0) * CFrame.Angles(math.rad(-v1130.Y), 0, 0) * l_identity_0;
                            end;
                        end;
                    else
                        l_zero_0 = Vector2.zero;
                        v1103 = false;
                    end;
                end;
            end));
            v1093:GiveTask(l_UserInputService_0.InputBegan:Connect(function(v1131, v1132) --[[ Line: 5243 ]]
                -- upvalues: v1103 (ref), v1104 (ref), l_UserInputService_0 (ref), l_l_LocalPlayer_0_Mouse_0 (ref), l_RunService_0 (ref), l_identity_0 (ref)
                if v1132 then
                    return;
                elseif v1103 then
                    return;
                else
                    if v1131.UserInputType == Enum.UserInputType.MouseButton1 or v1131.UserInputType == Enum.UserInputType.Touch then
                        v1103 = true;
                        v1104 = v1104 + 1;
                        if l_UserInputService_0.MouseEnabled then
                            local v1133 = Vector2.new(-l_l_LocalPlayer_0_Mouse_0.X, l_l_LocalPlayer_0_Mouse_0.Y);
                            while v1103 do
                                local v1134 = Vector2.new(-l_l_LocalPlayer_0_Mouse_0.X, l_l_LocalPlayer_0_Mouse_0.Y);
                                l_RunService_0.RenderStepped:Wait();
                                local v1135 = v1133 - v1134;
                                l_identity_0 = CFrame.Angles(0, math.rad(v1135.X), 0) * CFrame.Angles(math.rad(-v1135.Y), 0, 0) * l_identity_0;
                                v1133 = v1134;
                            end;
                        end;
                    end;
                    return;
                end;
            end));
            v1093:GiveTask(l_UserInputService_0.InputEnded:Connect(function(v1136, _) --[[ Line: 5265 ]]
                -- upvalues: v1103 (ref)
                if not v1103 then
                    return;
                else
                    if v1136.UserInputType == Enum.UserInputType.MouseButton1 or v1136.UserInputType == Enum.UserInputType.Touch or v1136.KeyCode == Enum.KeyCode.Thumbstick1 then
                        v1103 = false;
                    end;
                    return;
                end;
            end));
            repeat
                l_RunService_0.Heartbeat:Wait();
            until not v1086.SkinInspecting;
            if v1086.SkinInspecting then
                v1086:ExitInspectingSkin(true);
            end;
            v1093:CleanUp();
            return;
        end;
    end;
end;
v0.DisplayUpdateLog = function(v1138, v1139) --[[ Line: 5283 ]] --[[ Name: DisplayUpdateLog ]]
    -- upvalues: v21 (copy), l_TweenService_0 (copy), v212 (ref), v218 (copy)
    if v1139 and not v21.Cache.DisplayUpdateLogOnStartup then
        return;
    elseif v1138.MenuUI.UpdateLog.Visible then
        return;
    else
        v1138.ModalsOpenCnt = v1138.ModalsOpenCnt + 1;
        v1138:CheckMouseModal();
        v1138:CheckMobileControlsShouldBeVisible();
        v1138:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
        v1138.UpdateLogIcon:select();
        v1138.MenuUI.UpdateLog.BackgroundTransparency = 1;
        v1138.MenuUI.UpdateLog.Visible = true;
        l_TweenService_0:Create(v1138.MenuUI.UpdateLog, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.425
        }):Play();
        if v212 == 0 then
            v218();
        end;
        return;
    end;
end;
v0.CloseUpdateLog = function(v1140) --[[ Line: 5308 ]] --[[ Name: CloseUpdateLog ]]
    -- upvalues: v21 (copy), l_ReplicatedStorage_0 (copy)
    if not v1140.MenuUI.UpdateLog.Visible then
        return;
    else
        if v21.Cache.DisplayUpdateLogOnStartup then
            v21.Cache.DisplayUpdateLogOnStartup = nil;
            l_ReplicatedStorage_0.Remotes.PlayerData.ViewedLatestUpdateLog:FireServer();
        end;
        v1140.ModalsOpenCnt = v1140.ModalsOpenCnt - 1;
        v1140.MenuUI.UpdateLog.Visible = false;
        v1140:CheckMouseModal();
        v1140:CheckMobileControlsShouldBeVisible();
        v1140:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true);
        v1140.UpdateLogIcon:deselect();
        return;
    end;
end;
local v1141 = 0;
v0.Dropdown = function(_, v1143, v1144, v1145) --[[ Line: 5330 ]] --[[ Name: Dropdown ]]
    -- upvalues: v1141 (ref), v0 (copy), v15 (copy), l_ReplicatedStorage_0 (copy), v38 (copy), l_UserInputService_0 (copy), l_RunService_0 (copy), l_TweenService_0 (copy)
    v1141 = v1141 + 1;
    local l_v1141_0 = v1141;
    v0.HoversAllowed = false;
    v0:KillCurrentHover();
    local v1147 = v15.new();
    local v1148 = false;
    local v1149 = l_ReplicatedStorage_0.Assets.UI._Templates.Buttons.Dropdown.Dropdown:Clone();
    for _, v1151 in pairs(v1144) do
        local v1152 = l_ReplicatedStorage_0.Assets.UI._Templates.Buttons.Dropdown.Btn:Clone();
        v38(v1152.mText, string.upper(v1151.Name));
        v1152.BackgroundColor3 = v1151.Active and v1151.BGColor or v1151.BGColor:Lerp(Color3.fromRGB(0, 0, 0), 0.5);
        v1152.AutoButtonColor = v1151.Active;
        if v1151.Active then
            local v1153 = nil;
            v1153 = v1151.Delete and function() --[[ Line: 5352 ]]
                -- upvalues: v1147 (copy), v1151 (copy), v0 (ref), l_ReplicatedStorage_0 (ref)
                v1147:CleanUp();
                local v1154 = string.upper(v1151.ItemName);
                v0:Modal("CANCEL_DELETE", {
                    Title = ("DELETE \"%*\"?"):format(v1154), 
                    Description = ("Are you sure you want to delete \"%*\"?"):format(v1154)
                }, function(v1155) --[[ Line: 5362 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref), v1151 (ref), v0 (ref)
                    if not v1155 then
                        return;
                    else
                        task.defer(function() --[[ Line: 5367 ]]
                            -- upvalues: l_ReplicatedStorage_0 (ref), v1151 (ref), v0 (ref)
                            local v1156 = l_ReplicatedStorage_0.Remotes.PlayerData.DeleteItems:InvokeServer({
                                v1151.ItemUID
                            });
                            v0:Modal("OK", {
                                Title = v1156 and "SUCCESS" or "FAILED", 
                                Description = v1156 and "Item deleted successfully." or "Failed to delete item."
                            });
                        end);
                        return;
                    end;
                end);
            end or function() --[[ Line: 5381 ]]
                -- upvalues: v1147 (copy), v1145 (copy), v1151 (copy)
                v1147:CleanUp();
                if v1145 then
                    v1145(v1151.Name);
                end;
            end;
            v0:InitializeButton(v1152, v1153, true, 1.07, nil, nil, {
                menter = function() --[[ Line: 5389 ]] --[[ Name: menter ]]
                    -- upvalues: v1148 (ref)
                    v1148 = true;
                end, 
                mleave = function() --[[ Line: 5392 ]] --[[ Name: mleave ]]
                    -- upvalues: v1148 (ref)
                    v1148 = false;
                end
            });
        end;
        v1152.Parent = v1149.Holder;
    end;
    v1147:GiveTask(function() --[[ Line: 5401 ]]
        -- upvalues: v0 (ref)
        v0.HoversAllowed = true;
    end);
    v1147:GiveTask(v1149);
    v1147:GiveTask(l_UserInputService_0.InputBegan:Connect(function(v1157, _) --[[ Line: 5405 ]]
        -- upvalues: v1147 (copy), v1148 (ref)
        if v1157.KeyCode == Enum.KeyCode.ButtonB then
            v1147:CleanUp();
            return;
        else
            if not v1148 and (v1157.UserInputType == Enum.UserInputType.MouseButton1 or v1157.UserInputType == Enum.UserInputType.Touch) then
                v1147:CleanUp();
            end;
            return;
        end;
    end));
    v1147:GiveTask(l_UserInputService_0.InputChanged:Connect(function(v1159, v1160) --[[ Line: 5413 ]]
        -- upvalues: v1147 (copy)
        if v1160 and v1159.UserInputType == Enum.UserInputType.MouseWheel then
            v1147:CleanUp();
        end;
    end));
    v1147:GiveTask(l_ReplicatedStorage_0.Modules.Controllers.UIController.TabChanged.Event:Connect(function(v1161) --[[ Line: 5419 ]]
        -- upvalues: v1147 (copy)
        if v1161 == "Inventory" then
            return;
        else
            v1147:CleanUp();
            return;
        end;
    end));
    task.defer(function() --[[ Line: 5425 ]]
        -- upvalues: l_RunService_0 (ref), l_v1141_0 (copy), v1141 (ref), v1149 (copy), v1147 (copy)
        repeat
            l_RunService_0.Heartbeat:Wait();
        until l_v1141_0 ~= v1141 or not v1149 or not v1149.Parent;
        v1147:CleanUp();
    end);
    v1149.Position = UDim2.fromOffset(v1143.X, v1143.Y + 30);
    v1149.Parent = v0.MiscUI;
    local v1162 = v1149.Holder.UIPadding.PaddingBottom.Offset + v1149.Holder.UIPadding.PaddingTop.Offset;
    l_TweenService_0:Create(v1149, TweenInfo.new(0.22, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
        Size = UDim2.new(v1149.Size.X.Scale, v1149.Size.X.Offset, v1149.Size.Y.Scale, v1149.Holder.UIListLayout.AbsoluteContentSize.Y + v1162)
    }):Play();
    v1149.UIScale.Scale = 0.88;
    l_TweenService_0:Create(v1149.UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut), {
        Scale = 1
    }):Play();
end;
v0.QuickFade = function(_, v1164) --[[ Line: 5441 ]] --[[ Name: QuickFade ]]
    -- upvalues: v0 (copy), l_TweenService_0 (copy)
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    l_Frame_0.Size = UDim2.fromScale(1, 1);
    l_Frame_0.Parent = v0.MiscUI;
    if v1164 then
        v1164();
    end;
    l_TweenService_0:Create(l_Frame_0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
    task.delay(0.5, function() --[[ Line: 5455 ]]
        -- upvalues: l_Frame_0 (copy)
        if l_Frame_0 and l_Frame_0.Parent then
            l_Frame_0:Destroy();
        end;
    end);
end;
v0.OnTabClosed = function(v1166, v1167, v1168) --[[ Line: 5460 ]] --[[ Name: OnTabClosed ]]
    if not v1166.TabConnections_Closed[v1167] then
        v1166.TabConnections_Closed[v1167] = {
            v1168
        };
        return;
    else
        table.insert(v1166.TabConnections_Closed[v1167], v1168);
        return;
    end;
end;
v0.OnTabOpened = function(v1169, v1170, v1171) --[[ Line: 5468 ]] --[[ Name: OnTabOpened ]]
    if not v1169.TabConnections_Opened[v1170] then
        v1169.TabConnections_Opened[v1170] = {
            v1171
        };
        return;
    else
        table.insert(v1169.TabConnections_Opened[v1170], v1171);
        return;
    end;
end;
v0.CaseOpen = function(v1172, v1173, v1174) --[[ Line: 5476 ]] --[[ Name: CaseOpen ]]
    -- upvalues: v26 (copy), v21 (copy), l_RunService_0 (copy), v22 (copy), v27 (copy), v56 (copy), v0 (copy), l_TweenService_0 (copy), l_SoundService_0 (copy)
    local _ = v26[v1173];
    local l_v21_ItemByUID_0 = v21:GetItemByUID(v1174);
    local v1177 = 0;
    while v1177 < 3 and not l_v21_ItemByUID_0 do
        l_v21_ItemByUID_0 = v21:GetItemByUID(v1174);
        v1177 = v1177 + l_RunService_0.Heartbeat:Wait();
    end;
    if not l_v21_ItemByUID_0 then
        return;
    else
        v1177 = v22.Skins[l_v21_ItemByUID_0.Skin];
        v1172.MenuUI.CaseOpen.Holder.TopOpen.Position = UDim2.fromScale(0.5, 0);
        v1172.MenuUI.CaseOpen.Holder.BottomOpen.Position = UDim2.fromScale(0.5, 1);
        local v1178 = math.random(128, 134);
        local v1179 = v27.GetRandomSkinArrayFromCase(v1178, v1173, true);
        local function _(v1180, v1181) --[[ Line: 5505 ]] --[[ Name: visualizeSkin ]]
            -- upvalues: v56 (ref), v1172 (copy)
            v1180.LayoutOrder = v1181;
            local v1182 = v1180:Clone();
            v1182.Size = v56(v1182.Size, 1.5);
            v1180.Parent = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items;
            v1182.Parent = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems;
            return v1182;
        end;
        local v1184 = nil;
        for v1185 = 1, v1178 do
            if v1185 ~= v1178 - 13 then
                local v1186 = v1179[v1185];
                local v1187 = v22.Skins[v1186];
                local l_v0_SkinPreviewFrame_0 = v0:CreateSkinPreviewFrame(v1187);
                if v1185 == 1 then
                    v1184 = l_v0_SkinPreviewFrame_0;
                end;
                l_v0_SkinPreviewFrame_0.LayoutOrder = v1185;
                local v1189 = l_v0_SkinPreviewFrame_0:Clone();
                v1189.Size = v56(v1189.Size, 1.5);
                l_v0_SkinPreviewFrame_0.Parent = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items;
                v1189.Parent = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems;
            end;
        end;
        local v1190 = nil;
        local v1191 = nil;
        for v1192, v1193 in pairs(v22.Skins) do
            if v1193 == v1177 then
                v1190 = v1192;
                v1191 = v1178 - 13;
                break;
            end;
        end;
        local v1194 = nil;
        v1194 = if not (v1177.Rarity ~= 6) or v1177.Rarity == 7 then v0:CreateGroupedSkinPreviewFrame(v1177.Rarity, {
            l_v21_ItemByUID_0.Skin
        }) else v0:CreateSkinPreviewFrame(v1177);
        local l_v1194_0 = v1194;
        l_v1194_0.LayoutOrder = v1191;
        local v1196 = l_v1194_0:Clone();
        v1196.Size = v56(v1196.Size, 1.5);
        l_v1194_0.Parent = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items;
        v1196.Parent = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems;
        local l_v1196_0 = v1196;
        v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items.Position = UDim2.fromScale(0.5, 0.5);
        v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems.Position = UDim2.fromScale(0.5, 0.5);
        v1172.MenuUI.CaseOpen.Holder.TopOpen.Position = UDim2.fromScale(0.5, 0);
        v1172.MenuUI.CaseOpen.Holder.BottomOpen.Position = UDim2.fromScale(0.5, 1);
        v1172.MenuUI.CaseOpen.Visible = true;
        l_v1194_0 = TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, false, 0.18);
        l_TweenService_0:Create(v1172.MenuUI.CaseOpen.Holder.BottomOpen, l_v1194_0, {
            Position = UDim2.fromScale(0.5, 2)
        }):Play();
        l_TweenService_0:Create(v1172.MenuUI.CaseOpen.Holder.TopOpen, l_v1194_0, {
            Position = UDim2.fromScale(0.5, -1)
        }):Play();
        l_SoundService_0.Game.Local.Menu.UI.Inventory.OpenCase:Play();
        local l_CaseTick_0 = l_SoundService_0.Game.Local.Menu.UI.Inventory.CaseTick;
        v1196 = v1172.MenuUI._RESOLUTION.Scale;
        local v1199 = Vector2.new(math.random(-129, 8), 0);
        local v1200 = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems.AbsolutePosition / v1196;
        local v1201 = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems.AbsoluteSize / v1196;
        local v1202 = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items.AbsolutePosition / v1196;
        local v1203 = v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items.AbsoluteSize / v1196;
        local v1204 = l_v1196_0.AbsolutePosition / v1196 + v1199;
        local v1205 = l_v1196_0.AbsoluteSize / v1196;
        local v1206 = v1194.AbsolutePosition / v1196 + v1199;
        local v1207 = v1194.AbsoluteSize / v1196;
        local v1208 = 0;
        local v1209 = v1172.MenuUI.CaseOpen.Holder.ButtonHolder.Skip.MouseButton1Down:Once(function() --[[ Line: 5584 ]]
            -- upvalues: v1208 (ref), v1172 (copy)
            v1208 = 4.5;
            v1172.MenuUI.CaseOpen.Holder.ButtonHolder.Skip.Visible = false;
        end);
        v1172.MenuUI.CaseOpen.Holder.ButtonHolder.Skip.Visible = true;
        local v1210 = v1178 % 2 == 0 and 0 or -78;
        while v1208 < 5.5 do
            if v1208 > 4.5 then
                v1172.MenuUI.CaseOpen.Holder.ButtonHolder.Skip.Visible = false;
            end;
            local l_l_TweenService_0_Value_1 = l_TweenService_0:GetValue(v1208 / 5.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            local v1212 = v1204.X + v1205.X - (v1200.X + v1201.X / 2);
            local v1213 = v1206.X + v1207.X - (v1202.X + v1203.X / 2);
            local v1214 = v1212 * l_l_TweenService_0_Value_1;
            local v1215 = v1213 * l_l_TweenService_0_Value_1;
            if v1210 + 156 <= v1214 then
                v1210 = v1210 + math.floor((v1214 - v1210) / 156) * 156;
                l_CaseTick_0:Play();
            end;
            local v1216 = UDim2.new(0.5, -v1214, 0.5, 0);
            local v1217 = UDim2.new(0.5, -v1215, 0.5, 0);
            v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items.Position = v1217;
            v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems.Position = v1216;
            local v1218 = l_RunService_0.RenderStepped:Wait();
            v1208 = v1208 + v1218;
        end;
        if v1209 and v1209.Connected then
            v1209:Disconnect();
        end;
        local function v1222(v1219) --[[ Line: 5623 ]] --[[ Name: clear ]]
            for _, v1221 in pairs(v1219:GetChildren()) do
                if not v1221:IsA("UIListLayout") then
                    v1221:Destroy();
                end;
            end;
        end;
        v1222(v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Items);
        v1222(v1172.MenuUI.CaseOpen.Holder.OpeningHolder.Zoom.ZoomedItems);
        if v1177.Rarity == 5 then
            l_SoundService_0.Game.Local.Menu.CaseOpening.GotEpic:Play();
        elseif v1177.Rarity == 6 then
            l_SoundService_0.Game.Local.Menu.CaseOpening.GotKnife:Play();
        elseif v1177.Rarity == 7 then
            l_SoundService_0.Game.Local.Menu.CaseOpening.GotSecret:Play();
        elseif v1177.Rarity == 2 then
            l_SoundService_0.Game.Local.Menu.CaseOpening.GotUncommon:Play();
        elseif v1177.Rarity == 3 then
            l_SoundService_0.Game.Local.Menu.CaseOpening.GotRare:Play();
        elseif v1177.Rarity == 4 then
            l_SoundService_0.Game.Local.Menu.CaseOpening.GotLegendary:Play();
        end;
        v1172.MenuUI.CaseOpen.Visible = false;
        return;
    end;
end;
local v1223 = {
    my_match_point = {
        desc = "ONE POINT NEEDED TO WIN", 
        descColor = Color3.fromRGB(30, 223, 75)
    }, 
    enemy_match_point = {
        desc = "THE ENEMY IS CLOSE TO WINNING", 
        descColor = Color3.fromRGB(214, 71, 55)
    }, 
    lock_in = {
        desc = "LOCK IN.", 
        descColor = Color3.fromRGB(223, 157, 26)
    }, 
    default = {
        gamemode = "STANDARD DUEL", 
        desc = "ELIMINATE THE ENEMY TEAM", 
        descColor = Color3.fromRGB(235, 237, 244)
    }
};
v0.MatchStatusUpdate = function(v1224, v1225) --[[ Line: 5670 ]] --[[ Name: MatchStatusUpdate ]]
    -- upvalues: v1223 (copy), v0 (copy), l_TweenService_0 (copy), l_SoundService_0 (copy)
    local l_Gamemode_0 = v1224.InGameUI.Top.GamemodeInfo.Gamemode;
    local l_Desc_0 = v1224.InGameUI.Top.GamemodeInfo.Desc;
    l_Gamemode_0.Text = v1225 == "default" and "STANDARD DUEL" or "MATCH POINT";
    l_Desc_0.Text = v1223[v1225].desc;
    l_Gamemode_0.TextColor3 = Color3.fromRGB(235, 237, 244);
    l_Desc_0.TextColor3 = v1223[v1225].descColor;
    local l_GamemodeInfo_0 = v0.InGameUI.Top.GamemodeInfo;
    local l_UIStroke_0 = l_GamemodeInfo_0.UIStroke;
    local l_UIScale_0 = l_GamemodeInfo_0.UIScale;
    local function _(v1231, v1232) --[[ Line: 5683 ]] --[[ Name: tween ]]
        -- upvalues: l_TweenService_0 (ref)
        l_TweenService_0:Create(v1231, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v1232):Play();
    end;
    local v1234 = {
        GroupTransparency = 0
    };
    l_TweenService_0:Create(l_GamemodeInfo_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v1234):Play();
    v1234 = {
        Transparency = 0
    };
    l_TweenService_0:Create(l_UIStroke_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v1234):Play();
    l_UIScale_0.Scale = 2.25;
    v1234 = {
        Scale = 1
    };
    l_TweenService_0:Create(l_UIScale_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v1234):Play();
    l_SoundService_0.Game.Local.Notifications.GamemodePopup:Play();
    task.delay(2.75, function() --[[ Line: 5693 ]]
        -- upvalues: l_GamemodeInfo_0 (copy), l_TweenService_0 (ref), l_UIStroke_0 (copy)
        local l_l_GamemodeInfo_0_0 = l_GamemodeInfo_0;
        local v1236 = {
            GroupTransparency = 1
        };
        l_TweenService_0:Create(l_l_GamemodeInfo_0_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v1236):Play();
        l_l_GamemodeInfo_0_0 = l_UIStroke_0;
        v1236 = {
            Transparency = 1
        };
        l_TweenService_0:Create(l_l_GamemodeInfo_0_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), v1236):Play();
    end);
end;
local v1237 = nil;
v0.DoAbilityCooldownVisual = function(_, v1239) --[[ Line: 5700 ]] --[[ Name: DoAbilityCooldownVisual ]]
    -- upvalues: v1237 (ref), v0 (copy), l_RunService_0 (copy)
    if v1237 then
        task.cancel(v1237);
    end;
    v1237 = task.spawn(function() --[[ Line: 5705 ]]
        -- upvalues: v1239 (copy), v0 (ref), l_RunService_0 (ref)
        local v1240 = 0;
        while v1240 < v1239 do
            local v1241 = math.max(0, v1239 - v1240);
            if v1241 < 10 then
                v0.InGameUI.Bottom.Backpack.AbilityBtn.CooldownText.Text = string.format("%.1fs", v1241);
            else
                v0.InGameUI.Bottom.Backpack.AbilityBtn.CooldownText.Text = string.format("%ds", v1241);
            end;
            v0.InGameUI.Bottom.Backpack.AbilityBtn.CooldownFrame.Size = UDim2.fromScale(1, 1 - v1240 / v1239);
            v1240 = v1240 + l_RunService_0.Heartbeat:Wait();
        end;
        v0.InGameUI.Bottom.Backpack.AbilityBtn.CooldownFrame.Size = UDim2.fromScale(1, 0);
        v0.InGameUI.Bottom.Backpack.AbilityBtn.CooldownText.Text = "";
    end);
end;
local v1242 = {
    stop_spectating = "STOP SPECTATING", 
    exit_shooting_range = "EXIT RANGE"
};
v0.SetExitButtonAction = function(v1243, v1244) --[[ Line: 5732 ]] --[[ Name: SetExitButtonAction ]]
    -- upvalues: v38 (copy), v1242 (copy), l_UserInputService_0 (copy)
    v1243.CurExitBtnAction = v1244;
    if v1244 then
        v38(v1243.InGameUI.BottomLeft.ExitBtn.mText, v1242[v1244]);
        local l_l_UserInputService_0_LastInputType_1 = l_UserInputService_0:GetLastInputType();
        local v1246 = l_l_UserInputService_0_LastInputType_1 == Enum.UserInputType.Gamepad1;
        local v1247 = not v1246 and l_l_UserInputService_0_LastInputType_1 == Enum.UserInputType.Touch and not l_UserInputService_0.KeyboardEnabled;
        v1243.InGameUI.BottomLeft.ExitBtn.PCButton_Leave.Visible = not v1247 and not v1246;
        v1243.InGameUI.BottomLeft.ExitBtn.ControllerButton_Leave.Visible = not v1247 and v1246;
    end;
    v1243.InGameUI.BottomLeft.ExitBtn.Visible = v1244 ~= nil;
end;
local v1248 = nil;
v0.InventoryAlertBlip = function(v1249, v1250) --[[ Line: 5751 ]] --[[ Name: InventoryAlertBlip ]]
    -- upvalues: v1248 (ref), l_TweenService_0 (copy)
    local l_Alert_0 = v1249.LobbyUI.Bottom.Buttons.Inventory.Alert;
    if l_Alert_0.Visible == v1250 then
        return;
    else
        if v1248 then
            v1248:Cancel();
            v1248 = nil;
        end;
        l_Alert_0.Visible = v1250;
        if not v1250 then
            return;
        else
            v1248 = l_TweenService_0:Create(l_Alert_0, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, false), {
                BackgroundTransparency = 0.45
            });
            v1248:Play();
            return;
        end;
    end;
end;
l_ReplicatedStorage_0.Remotes:WaitForChild("Weapons"):WaitForChild("KillGot").OnClientEvent:Connect(function(v1252, v1253, ...) --[[ Line: 5773 ]]
    -- upvalues: v0 (copy), l_TweenService_0 (copy), v14 (copy)
    if not v1253 then
        v0:AddNewKillNotif(v1252, nil, ...);
        v0.InGameUI.Overlays.Adrenaline.ImageTransparency = 0.3;
        l_TweenService_0:Create(v0.InGameUI.Overlays.Adrenaline, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();
        return;
    else
        local v1254 = v14.eliminationRewardBufferToKillNotifs(v1253, ...);
        v0:AddNewKillNotif(v1252, v1254, ...);
        v0.InGameUI.Overlays.Adrenaline.ImageTransparency = 0.3;
        l_TweenService_0:Create(v0.InGameUI.Overlays.Adrenaline, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes:WaitForChild("Match"):WaitForChild("KillFeed").OnClientEvent:Connect(function(v1255, v1256, v1257, v1258, v1259) --[[ Line: 5789 ]]
    -- upvalues: v0 (copy), l_ReplicatedStorage_0 (copy)
    v0:AddKillfeed(v1255.Name, v1256.Name, v1257, v1258, l_ReplicatedStorage_0.Modules.Controllers.MatchController.IsPlayerFriendly:Invoke(v1256), (buffer.readu8(v1259, 0)));
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("1v1Notif").OnClientEvent:Connect(function(v1260) --[[ Line: 5793 ]]
    -- upvalues: l_SoundService_0 (copy), v28 (copy), v21 (copy), l_StarterGui_0 (copy), l_ReplicatedStorage_0 (copy)
    l_SoundService_0.Game.Local.Notifications.VsRequest:Play();
    v28({
        Title = "1v1 Request", 
        Text = v1260.Name .. " has challenged you to a 1v1.", 
        Icon = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v1260.CharacterAppearanceId), 
        Button1 = "Accept", 
        Button2 = "Decline", 
        Duration = 8
    }, function(v1261) --[[ Line: 5802 ]]
        -- upvalues: v21 (ref), l_StarterGui_0 (ref), l_ReplicatedStorage_0 (ref), v1260 (copy)
        if v1261 ~= "Accept" then
            return;
        elseif v21.Cache.RequestingMatchData then
            l_StarterGui_0:SetCore("SendNotification", {
                Title = "Failed", 
                Text = "Can not accept 1v1s while loading a different match."
            });
            return;
        elseif v21.Cache.InMatchEndScreen then
            l_StarterGui_0:SetCore("SendNotification", {
                Title = "Failed", 
                Text = "Exit out of your previous match first."
            });
            return;
        else
            local v1262, v1263 = l_ReplicatedStorage_0.Remotes.Match.RequestTo1v1:InvokeServer(v1260);
            if not v1262 then
                l_StarterGui_0:SetCore("SendNotification", {
                    Title = "Failed", 
                    Text = v1263 or "Unknown error.", 
                    Duration = 3.5
                });
            end;
            return;
        end;
    end);
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("KilledBy").OnClientEvent:Connect(function(v1264, v1265) --[[ Line: 5837 ]]
    -- upvalues: v15 (copy), v0 (copy), v67 (copy), v19 (copy), l_RunService_0 (copy), l_LocalPlayer_0 (copy)
    if not v1265 then
        return;
    else
        local v1266 = v15.new();
        local l_Holder_1 = v0.InGameUI.KilledBy.Holder;
        if v1265.KnifeSkin then
            local l_EquippedKnife_1 = v0.InGameUI.KilledBy.Holder.TheirItems.EquippedKnife;
            v0:SetSkinUIButtonAppearance(l_EquippedKnife_1, v1265.KnifeSkin);
            v1266:GiveTask(l_EquippedKnife_1.MouseEnter:Connect(function() --[[ Line: 5851 ]]
                -- upvalues: v0 (ref), v1265 (copy)
                v0:KillCurrentHover();
                v0:Hover(v1265.KnifeSkin);
            end));
            v1266:GiveTask(l_EquippedKnife_1.MouseLeave:Connect(function() --[[ Line: 5855 ]]
                -- upvalues: v0 (ref)
                v0:KillCurrentHover();
            end));
        end;
        if v1265.GunSkin then
            local l_EquippedSniper_1 = l_Holder_1.TheirItems.EquippedSniper;
            v0:SetSkinUIButtonAppearance(l_EquippedSniper_1, v1265.GunSkin);
            v1266:GiveTask(l_EquippedSniper_1.MouseEnter:Connect(function() --[[ Line: 5864 ]]
                -- upvalues: v0 (ref), v1265 (copy)
                v0:KillCurrentHover();
                v0:Hover(v1265.GunSkin);
            end));
            v1266:GiveTask(l_EquippedSniper_1.MouseLeave:Connect(function() --[[ Line: 5868 ]]
                -- upvalues: v0 (ref)
                v0:KillCurrentHover();
            end));
        end;
        v1266:GiveTask(function() --[[ Line: 5873 ]]
            -- upvalues: v0 (ref)
            v0:KillCurrentHover();
            v0.InGameUI.KilledBy.Visible = false;
        end);
        l_Holder_1.LevelAndStreaksHolder.Streak.StreakHolder.Value.Text = v67(v1265.Winstreak);
        l_Holder_1.LevelAndStreaksHolder.Level.LevelHolder.Value.Text = v67(v1264:GetAttribute("Level") or 1);
        l_Holder_1.TheirInfo.DisplayName.Text = v1264.DisplayName .. (v1264.HasVerifiedBadge and utf8.char(57344) or "");
        l_Holder_1.TheirInfo.Username.Text = "@" .. v1264.Name;
        l_Holder_1.TheirInfo.PlayerIcon.Device.Text = v19.Constants.PlatformEmojis[v1264:GetAttribute("Platform") or 1].emoji;
        l_Holder_1.TheirInfo.PlayerIcon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v1264.CharacterAppearanceId);
        v0.InGameUI.KilledBy.Visible = true;
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v0.InGameUI.Spectate.Visible or l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") and l_LocalPlayer_0.Character.Humanoid.Health > 0;
        v1266:CleanUp();
        return;
    end;
end);
return v0;