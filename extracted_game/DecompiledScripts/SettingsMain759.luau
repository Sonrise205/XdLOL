local v0 = {};
local l_UserInputService_0 = game:GetService("UserInputService");
local l_GuiService_0 = game:GetService("GuiService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local l_SoundService_0 = game:GetService("SoundService");
local v7 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.InputMap);
local v8 = require(script.Settings);
local v9 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v10 = nil;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local v13 = false;
local v14 = false;
local function _() --[[ Line: 48 ]] --[[ Name: getCurrentActiveMap ]]
    return workspace:FindFirstChild("Arena") or workspace.Lobby;
end;
local function v22(v16, v17, v18, v19) --[[ Line: 52 ]] --[[ Name: bulkSetPartProperiesForMap ]]
    for _, v21 in pairs(v16:GetDescendants()) do
        if v21:IsA("BasePart") then
            if v19 and not v21:GetAttribute((("og_%*"):format(v17))) then
                v21:SetAttribute(("og_%*"):format(v17), v21[v17]);
            end;
            v21[v17] = v18;
        end;
    end;
end;
local function v27(v23, v24) --[[ Line: 63 ]] --[[ Name: bulkRestorePartPropertiesForMap ]]
    for _, v26 in pairs(v23:GetDescendants()) do
        if v26:IsA("BasePart") then
            v26[v24] = v26:GetAttribute((("og_%*"):format(v24))) or v26[v24];
        end;
    end;
end;
local v28 = {
    Default = {
        "Compressor_Default"
    }, 
    Calm = {
        "Compressor_Calm", 
        "EQMix_Calm"
    }, 
    Boost = {
        "EQMix_Boost"
    }, 
    ["Boost High"] = {
        "EQMix_BoostHigh"
    }, 
    ["Boost Low"] = {
        "EQMix_BoostLow"
    }
};
local function _(v29) --[[ Line: 79 ]] --[[ Name: createRouteCallbackForInputmap ]]
    -- upvalues: v7 (copy)
    return function(v30) --[[ Line: 80 ]]
        -- upvalues: v7 (ref), v29 (copy)
        v7[v29] = v30;
    end;
end;
local l_freeze_0 = table.freeze;
local v45 = {
    disableShadowsCallback = function(v33) --[[ Line: 87 ]] --[[ Name: disableShadowsCallback ]]
        -- upvalues: v22 (copy), v27 (copy)
        local v34 = workspace:FindFirstChild("Arena") or workspace.Lobby;
        if v33 then
            v22(v34, "CastShadow", false, true);
            if v34 == workspace.Lobby then
                v22(workspace.ShootingRange, "CastShadow", false, true);
                return;
            end;
        else
            v27(v34, "CastShadow");
            if v34 == workspace.Lobby then
                v27(workspace.ShootingRange, "CastShadow");
            end;
        end;
    end, 
    disableMaterialsCallback = function(v35) --[[ Line: 102 ]] --[[ Name: disableMaterialsCallback ]]
        -- upvalues: v22 (copy), v27 (copy)
        local v36 = workspace:FindFirstChild("Arena") or workspace.Lobby;
        if v35 then
            v22(v36, "Material", Enum.Material.Plastic, true);
            if v36 == workspace.Lobby then
                v22(workspace.ShootingRange, "Material", Enum.Material.Plastic, true);
                return;
            end;
        else
            v27(v36, "Material");
            if v36 == workspace.Lobby then
                v27(workspace.ShootingRange, "Material");
            end;
        end;
    end, 
    masterVolCallback = function(v37) --[[ Line: 118 ]] --[[ Name: masterVolCallback ]]
        -- upvalues: l_SoundService_0 (copy)
        l_SoundService_0.Game.Volume = v37;
    end, 
    musVolCallback = function(v38) --[[ Line: 121 ]] --[[ Name: musVolCallback ]]
        -- upvalues: l_SoundService_0 (copy)
        l_SoundService_0.Game.Local.Music.Volume = v38;
    end, 
    pingVolCallback = function(v39) --[[ Line: 124 ]] --[[ Name: pingVolCallback ]]
        -- upvalues: l_SoundService_0 (copy)
        l_SoundService_0.Game.Local.Notifications.PingLocation.Volume = v39;
    end, 
    audioMixCallback = function(v40) --[[ Line: 127 ]] --[[ Name: audioMixCallback ]]
        -- upvalues: l_SoundService_0 (copy), v28 (copy)
        for _, v42 in pairs(l_SoundService_0.Game:GetChildren()) do
            if v42:IsA("SoundEffect") then
                v42.Enabled = table.find(v28[v40], v42.Name) and true or false;
            end;
        end;
    end, 
    autoSprintCallback = function(v43) --[[ Line: 136 ]] --[[ Name: autoSprintCallback ]]
        -- upvalues: l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy)
        l_LocalPlayer_0.PlayerGui.MobileControls.Movement.Sprint.Visible = not v43;
        l_ReplicatedStorage_0.Modules.Controllers.CharacterController.Sprint:Fire(v43);
    end, 
    uiscaleCallback = function(_) --[[ Line: 142 ]] --[[ Name: uiscaleCallback ]]
        -- upvalues: l_ReplicatedStorage_0 (copy)
        l_ReplicatedStorage_0.Modules.Controllers.UIController.UpdateScaling:Fire();
    end
};
local v46 = "AimToggle";
local l_v46_0 = v46 --[[ copy: 23 -> 36 ]];
v45.toggleAimCallback = function(v48) --[[ Line: 80 ]]
    -- upvalues: v7 (copy), l_v46_0 (copy)
    v7[l_v46_0] = v48;
end;
v46 = "CrouchToggle";
local l_v46_1 = v46 --[[ copy: 23 -> 37 ]];
v45.toggleCrouchCallback = function(v50) --[[ Line: 80 ]]
    -- upvalues: v7 (copy), l_v46_1 (copy)
    v7[l_v46_1] = v50;
end;
v46 = "SprintToggle";
local l_v46_2 = v46 --[[ copy: 23 -> 38 ]];
v45.toggleSprintCallback = function(v52) --[[ Line: 80 ]]
    -- upvalues: v7 (copy), l_v46_2 (copy)
    v7[l_v46_2] = v52;
end;
l_freeze_0 = l_freeze_0(v45);
v45 = v8.SettingsList;
local v53 = {
    General = {
        Visual = {
            "ShadowsDisabled", 
            "MaterialsDisabled", 
            "ShellEjectionDisabled", 
            "GlassBreakDisabled", 
            "FOV", 
            "AimFOV", 
            "AimVMFadesOut", 
            "TeamCharacters", 
            "EnemyCharacters", 
            "CameraAnimationDisabled"
        }, 
        HUD = {
            "HUDDisabled", 
            "ActionProgressBarsDisabled", 
            "UIScale", 
            "TeammateIconsDisabled", 
            "DeathIconsDisabled", 
            "DmgIndicatorsDisabled", 
            "ScopeTiltDisabled"
        }, 
        Audio = {
            "MasterVol", 
            "MusVol", 
            "PingVol", 
            "AudioMixing"
        }, 
        Controls = {
            "AimAssist", 
            "ToggleAim", 
            "ToggleCrouch", 
            "ToggleSprint", 
            "AutoSprint", 
            "WeaponScrolling", 
            "AimSens", 
            "SensitivityAimFOVRatio"
        }, 
        Other = {
            "TradeNotifications", 
            "1v1Notifications", 
            "InventoryView"
        }
    }
};
v46 = {
    General = {
        "Visual", 
        "HUD", 
        "Audio", 
        "Controls", 
        "Other"
    }
};
local v54 = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
local l_Settings_0 = l_ReplicatedStorage_0.Assets.UI._Templates.Settings;
v0.Settings = {};
v0.SettingCallbacks = l_freeze_0;
v0.Utils = {};
v0.Utils.bulkSetPartProperiesForMap = v22;
v0.Utils.bulkRestorePartPropertiesForMap = v27;
local v56 = {};
v0.DEFAULT_SETTINGS = v45;
local v57 = {};
local function _(v58, v59, v60) --[[ Line: 228 ]] --[[ Name: inverseLerp ]]
    return (v60 - v58) / (v59 - v58);
end;
local function v64(v62, v63) --[[ Line: 232 ]] --[[ Name: replicateSetting ]]
    -- upvalues: v14 (ref), v13 (ref), l_ReplicatedStorage_0 (copy), v0 (copy)
    if not v14 and not v13 then
        v14 = true;
        l_ReplicatedStorage_0.Remotes.PlayerData.Settings.UpdateSettings:FireServer(v0.Settings);
        return;
    else
        if not v63 then
            v63 = v0.Settings[v62];
        end;
        l_ReplicatedStorage_0.Remotes.PlayerData.Settings.UpdateSettings:FireServer({
            [v62] = v63
        });
        return;
    end;
end;
local function v70(v65, v66, v67) --[[ Line: 247 ]] --[[ Name: changeUIToggleAppearance ]]
    -- upvalues: l_TweenService_0 (copy), v54 (copy)
    local v68 = v66 and Color3.fromRGB(85, 221, 78) or Color3.fromRGB(235, 237, 244);
    local v69 = v66 and UDim2.new(0.75, 0, 0.5, 0) or UDim2.new(0.25, 0, 0.5, 0);
    if v67 then
        l_TweenService_0:Create(v65.Buttons.ToggleBtn, v54, {
            BackgroundColor3 = v68
        }):Play();
        l_TweenService_0:Create(v65.Buttons.ToggleBtn.Visual, v54, {
            Position = v69
        }):Play();
        return;
    else
        v65.Buttons.ToggleBtn.BackgroundColor3 = v68;
        v65.Buttons.ToggleBtn.Visual.Position = v69;
        return;
    end;
end;
local function v77(v71, v72, v73) --[[ Line: 260 ]] --[[ Name: fireCallbacksFor ]]
    -- upvalues: v56 (copy)
    local v74 = v56[v71];
    if v74 then
        for _, v76 in pairs(v74) do
            task.spawn(v76, v72, v73);
        end;
    end;
end;
local function v85(v78, v79, v80, v81, v82, v83) --[[ Line: 271 ]] --[[ Name: changeToggle ]]
    -- upvalues: v0 (copy), l_freeze_0 (copy), v70 (copy), v64 (copy), v77 (copy)
    local v84 = v0.Settings[v78];
    v0.Settings[v78] = v81;
    if v79.Callback and l_freeze_0[v79.Callback] then
        l_freeze_0[v79.Callback](v0.Settings[v78]);
    end;
    v70(v80, v81, v82);
    v80.Buttons.Reset.Visible = v0.Settings[v78] ~= v79.Setting.Value;
    if not v83 then
        v64(v78);
    end;
    v77(v78, v84, v0.Settings[v78]);
end;
local function v100(v86, v87, v88, v89, v90, v91, v92) --[[ Line: 289 ]] --[[ Name: changeSlider ]]
    -- upvalues: v0 (copy), l_freeze_0 (copy), v64 (copy), v77 (copy)
    local v93 = v0.Settings[v86];
    local v94 = nil;
    if v90 then
        v94 = v0.Settings[v86] + v90;
    elseif v91 then
        v94 = v91;
    end;
    if not v94 or v87.Setting.Max < v94 or v94 < v87.Setting.Min or v94 ~= v94 or v94 == 1e999 then
        return false;
    else
        local v95 = string.format(v88, v94);
        v0.Settings[v86] = tonumber(v95);
        if v87.Callback and l_freeze_0[v87.Callback] then
            l_freeze_0[v87.Callback](v0.Settings[v86]);
        end;
        v89.Buttons.Input.Text = v95;
        local l_Slider_0 = v89.BarHolder.Bar.Slider;
        local l_fromScale_0 = UDim2.fromScale;
        local l_Min_0 = v87.Setting.Min;
        local l_Max_0 = v87.Setting.Max;
        l_Slider_0.Position = l_fromScale_0((v0.Settings[v86] - l_Min_0) / (l_Max_0 - l_Min_0), 0.5);
        v89.Buttons.Reset.Visible = v0.Settings[v86] ~= v87.Setting.Value;
        if not v92 then
            v64(v86);
        end;
        v77(v86, v93, v0.Settings[v86]);
        return true;
    end;
end;
local function v107(v101, v102, v103, v104, v105) --[[ Line: 324 ]] --[[ Name: changeShifter ]]
    -- upvalues: v0 (copy), v9 (copy), v64 (copy), v77 (copy)
    local v106 = v0.Settings[v101];
    v0.Settings[v101] = v102.Setting.Options[v103];
    v104.Buttons.Multiple.mText.Text = v0.Settings[v101];
    v104.Buttons.Multiple.mTextBG.Text = v0.Settings[v101];
    v104.Buttons.Reset.Visible = v0.Settings[v101] ~= v102.Setting.Options[1];
    if v101 == "TradeNotifications" and v9.Data.TradeBanned then
        v104.Buttons.Multiple.Interactable = false;
        v104.Buttons.Multiple.Active = false;
        v104.Buttons.Multiple.AutoButtonColor = false;
        v104.Buttons.Multiple.BackgroundColor3 = Color3.fromRGB(153, 155, 159);
        v104.Buttons.SettingLocked.Visible = true;
        v104.Desc.Text = "Due to an enforcement action taken against your account, this setting has been locked.";
        v104.Buttons.Reset.Visible = false;
    end;
    if not v105 then
        v64(v101);
    end;
    v77(v101, v106, v0.Settings[v101]);
end;
local function v119(v108) --[[ Line: 351 ]] --[[ Name: attemptSyncSettings ]]
    -- upvalues: v14 (ref), v9 (copy), v13 (ref), v0 (copy), v57 (copy), v8 (copy), v85 (copy), v100 (copy), v107 (copy)
    if v14 then
        return false;
    elseif v9.Data.Settings and not v13 then
        v13 = true;
        v0.Settings = v9.Data.Settings;
        if not v108 then
            return true;
        else
            for _, v110 in pairs(v57) do
                for _, v112 in pairs(v110) do
                    local v113 = v112[1];
                    if v0.Settings[v113] == nil then
                        warn("Failed to synchronize setting " .. v113);
                    else
                        local v114 = v112[2];
                        local v115 = v112[3];
                        local v116 = v0.Settings[v113];
                        if v112[2].SettingType == v8.SETTING_TYPE.Toggle then
                            v85(v113, v114, v115, v116, false, true);
                        elseif v112[2].SettingType == v8.SETTING_TYPE.Slider then
                            local v117 = ("%%.%*f"):format((tostring(v114.Setting.Decimals)));
                            v100(v113, v114, v117, v115, nil, v116, true);
                        elseif v112[2].SettingType == v8.SETTING_TYPE.Shifter then
                            local v118 = table.find(v114.Setting.Options, v116);
                            if v118 then
                                v107(v113, v114, v118, v115, true);
                            end;
                        end;
                    end;
                end;
            end;
            return true;
        end;
    else
        return false;
    end;
end;
v0.Init = function() --[[ Line: 401 ]] --[[ Name: Init ]]
    -- upvalues: v10 (ref), l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy), l_UserInputService_0 (copy), v0 (copy), l_l_LocalPlayer_0_Mouse_0 (copy), v64 (copy), l_freeze_0 (copy), v77 (copy), l_RunService_0 (copy), l_SoundService_0 (copy), v8 (copy), v85 (copy), v100 (copy), v107 (copy), l_Settings_0 (copy), v70 (copy), v45 (copy), v46 (copy), v53 (copy), v57 (copy), v119 (copy)
    v10 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
    local l_Menu_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("Menu");
    local l__RESOLUTION_0 = l_Menu_0:WaitForChild("_RESOLUTION");
    local l_Settings_1 = l_Menu_0:WaitForChild("Settings");
    local v123 = nil;
    local v124 = nil;
    local v125 = nil;
    local v126 = 0;
    local function v140() --[[ Line: 413 ]] --[[ Name: doSlide ]]
        -- upvalues: v126 (ref), v123 (ref), v124 (ref), l_UserInputService_0 (ref), v0 (ref), v125 (ref), l_l_LocalPlayer_0_Mouse_0 (ref), v64 (ref), l_freeze_0 (ref), v77 (ref), l_RunService_0 (ref)
        v126 = v126 + 1;
        local l_v126_0 = v126;
        local v128 = true;
        local l_Bar_0 = v123.BarHolder.Bar;
        local v130 = ("%%.%*f"):format((tostring(v124.Setting.Decimals)));
        local v132 = l_UserInputService_0.InputEnded:Connect(function(v131) --[[ Line: 421 ]]
            -- upvalues: v128 (ref)
            if v131.UserInputType == Enum.UserInputType.MouseButton1 or v131.UserInputType == Enum.UserInputType.Touch then
                v128 = false;
            end;
        end);
        local v133 = v0.Settings[v125];
        while v123 and v128 and l_v126_0 == v126 do
            local v134 = Vector2.new(l_l_LocalPlayer_0_Mouse_0.X, l_l_LocalPlayer_0_Mouse_0.Y);
            local l_X_0 = l_Bar_0.AbsolutePosition.X;
            local l_X_1 = l_Bar_0.AbsoluteSize.X;
            local v137 = math.clamp((v134.X - l_X_0) / l_X_1, 0, 1);
            local v138 = math.lerp(v124.Setting.Min, v124.Setting.Max, v137);
            local v139 = string.format(v130, v138);
            v123.Buttons.Input.Text = v139;
            v0.Settings[v125] = tonumber(v139);
            l_Bar_0.Slider.Position = UDim2.fromScale(v137, 0.5);
            v123.Buttons.Reset.Visible = v0.Settings[v125] ~= v124.Setting.Value;
            if v133 ~= v0.Settings[v125] then
                v64(v125);
                if v124.Callback and l_freeze_0[v124.Callback] then
                    v133 = v0.Settings[v125];
                    l_freeze_0[v124.Callback](v133);
                end;
                v77(v125, v133, v0.Settings[v125]);
            end;
            l_RunService_0.RenderStepped:Wait();
        end;
        v128 = false;
        v132:Disconnect();
    end;
    local function _(v141, v142, v143) --[[ Line: 461 ]] --[[ Name: createSectionText ]]
        -- upvalues: l_ReplicatedStorage_0 (ref)
        local v144 = l_ReplicatedStorage_0.Assets.UI._Templates.Settings.Section:Clone();
        v144.Text = v141;
        v144.LayoutOrder = v142;
        v144.Parent = v143;
        return v144;
    end;
    local l_UI_0 = l_SoundService_0.Game.Local.Menu.UI;
    local l_ButtonClickIn_0 = l_UI_0.ButtonClickIn;
    local l_ButtonClickOut_0 = l_UI_0.ButtonClickOut;
    local l_ButtonHover_0 = l_UI_0.ButtonHover;
    local function v154(v150, v151, v152, _) --[[ Line: 473 ]] --[[ Name: resetSettingToDefault ]]
        -- upvalues: v8 (ref), v85 (ref), v100 (ref), v107 (ref)
        if v151.SettingType == v8.SETTING_TYPE.Toggle then
            v85(v150, v151, v152, v151.Setting.Value, true, false);
        elseif v151.SettingType == v8.SETTING_TYPE.Slider then
            v100(v150, v151, ("%%.%*f"):format((tostring(v151.Setting.Decimals))), v152, nil, v151.Setting.Value, false);
        elseif v151.SettingType == v8.SETTING_TYPE.Shifter then
            v107(v150, v151, 1, v152, false);
        end;
        v152.Buttons.Reset.Visible = false;
    end;
    local function v156(v155) --[[ Line: 485 ]] --[[ Name: implementSoundsForButton ]]
        -- upvalues: l_ButtonHover_0 (copy), l_ButtonClickIn_0 (copy), l_ButtonClickOut_0 (copy)
        v155.MouseEnter:Connect(function() --[[ Line: 486 ]]
            -- upvalues: l_ButtonHover_0 (ref)
            l_ButtonHover_0:Play();
        end);
        v155.MouseButton1Down:Connect(function() --[[ Line: 490 ]]
            -- upvalues: l_ButtonClickIn_0 (ref)
            l_ButtonClickIn_0:Play();
        end);
        v155.MouseButton1Up:Connect(function() --[[ Line: 494 ]]
            -- upvalues: l_ButtonClickOut_0 (ref)
            l_ButtonClickOut_0:Play();
        end);
    end;
    local function _(v157, v158, v159, v160, v161) --[[ Line: 499 ]] --[[ Name: createUIForSetting ]]
        -- upvalues: v8 (ref), l_Settings_0 (ref), v70 (ref), v0 (ref), l_freeze_0 (ref), v64 (ref), v156 (copy), v85 (ref), v123 (ref), v125 (ref), v124 (ref), v140 (copy), v126 (ref), v10 (ref), v100 (ref), v154 (copy)
        local v175 = (function() --[[ Line: 500 ]]
            -- upvalues: v157 (copy), v8 (ref), l_Settings_0 (ref), v70 (ref), v160 (copy), v0 (ref), v161 (copy), l_freeze_0 (ref), v64 (ref), v156 (ref), v85 (ref), v123 (ref), v125 (ref), v124 (ref), v140 (ref), v126 (ref), v10 (ref), v100 (ref), v154 (ref)
            local v162 = nil;
            if v157.SettingType == v8.SETTING_TYPE.Toggle then
                v162 = l_Settings_0.Toggle:Clone();
                v70(v162, v160, false);
                local function _() --[[ Line: 508 ]] --[[ Name: upd ]]
                    -- upvalues: v70 (ref), v162 (ref), v0 (ref), v161 (ref), v157 (ref), l_freeze_0 (ref), v64 (ref)
                    v70(v162, v0.Settings[v161], true);
                    if v157.Callback and l_freeze_0[v157.Callback] then
                        l_freeze_0[v157.Callback](v0.Settings[v161]);
                    end;
                    v162.Buttons.Reset.Visible = v0.Settings[v161] ~= v157.Setting.Value;
                    v64(v161);
                end;
                v156(v162.Buttons.ToggleBtn);
                v162.Buttons.ToggleBtn.MouseButton1Click:Connect(function() --[[ Line: 519 ]]
                    -- upvalues: v85 (ref), v161 (ref), v157 (ref), v162 (ref), v0 (ref)
                    v85(v161, v157, v162, not v0.Settings[v161], true, false);
                end);
                v162.Buttons.Reset.Visible = v0.Settings[v161] ~= v157.Setting.Value;
            elseif v157.SettingType == v8.SETTING_TYPE.Slider then
                v0.Settings[v161] = v157.Setting.Value;
                v162 = l_Settings_0.Slider:Clone();
                local v164 = ("%%.%*f"):format((tostring(v157.Setting.Decimals)));
                local v165 = string.format(v164, v157.Setting.Value);
                local v166 = v157.Setting.Decimals == 0 and 1 or tonumber("." .. string.rep("0", v157.Setting.Decimals - 1) .. "1");
                v162.Buttons.Input.Text = v165;
                v162.Buttons.Input.PlaceholderText = v165;
                v162.BarHolder.Bar.Slider.MouseButton1Down:Connect(function() --[[ Line: 540 ]]
                    -- upvalues: v123 (ref), v162 (ref), v125 (ref), v161 (ref), v124 (ref), v157 (ref), v140 (ref)
                    v123 = v162;
                    v125 = v161;
                    v124 = v157;
                    v140();
                end);
                v162.BarHolder.Bar.Slider.MouseButton1Up:Connect(function() --[[ Line: 546 ]]
                    -- upvalues: v126 (ref)
                    v126 = v126 + 1;
                end);
                v156(v162.BarHolder.Bar.Slider);
                v10:InitializeButton(v162.BarHolder.IncreaseBtn, function() --[[ Line: 551 ]]
                    -- upvalues: v100 (ref), v161 (ref), v157 (ref), v164 (copy), v162 (ref), v166 (copy)
                    v100(v161, v157, v164, v162, v166, nil);
                end, false, 5);
                v10:InitializeButton(v162.BarHolder.DecreaseBtn, function() --[[ Line: 555 ]]
                    -- upvalues: v100 (ref), v161 (ref), v157 (ref), v164 (copy), v162 (ref), v166 (copy)
                    v100(v161, v157, v164, v162, -v166, nil);
                end, false, 2);
                v162.Buttons.Input.FocusLost:Connect(function(v167) --[[ Line: 559 ]]
                    -- upvalues: v162 (ref), v100 (ref), v161 (ref), v157 (ref), v164 (copy), v0 (ref)
                    local v168 = v167 and tonumber(v162.Buttons.Input.Text);
                    if not v167 or not v168 then
                        v100(v161, v157, v164, v162, nil, v0.Settings[v161]);
                        return;
                    else
                        if not v100(v161, v157, v164, v162, nil, v168) then
                            v100(v161, v157, v164, v162, nil, v0.Settings[v161]);
                        end;
                        return;
                    end;
                end);
                local l_Slider_1 = v162.BarHolder.Bar.Slider;
                local l_fromScale_1 = UDim2.fromScale;
                local l_Min_1 = v157.Setting.Min;
                local l_Max_1 = v157.Setting.Max;
                l_Slider_1.Position = l_fromScale_1((v0.Settings[v161] - l_Min_1) / (l_Max_1 - l_Min_1), 0.5);
                v162.Buttons.Reset.Visible = v0.Settings[v161] ~= v157.Setting.Value;
            elseif v157.SettingType == v8.SETTING_TYPE.Shifter then
                v162 = l_Settings_0.Shifter:Clone();
                local function _() --[[ Line: 579 ]] --[[ Name: updShifterTxt ]]
                    -- upvalues: v162 (ref), v0 (ref), v161 (ref), v157 (ref)
                    v162.Buttons.Multiple.mText.Text = v0.Settings[v161];
                    v162.Buttons.Multiple.mTextBG.Text = v0.Settings[v161];
                    v162.Buttons.Reset.Visible = v0.Settings[v161] ~= v157.Setting.Options[1];
                end;
                v0.Settings[v161] = v157.Setting.Options[1];
                v162.Buttons.Multiple.mText.Text = v0.Settings[v161];
                v162.Buttons.Multiple.mTextBG.Text = v0.Settings[v161];
                v162.Buttons.Reset.Visible = v0.Settings[v161] ~= v157.Setting.Options[1];
                v10:InitializeButton(v162.Buttons.Multiple, function() --[[ Line: 588 ]]
                    -- upvalues: v157 (ref), v0 (ref), v161 (ref), v64 (ref), v162 (ref), l_freeze_0 (ref)
                    local v174 = table.find(v157.Setting.Options, v0.Settings[v161]);
                    if not v174 then
                        return;
                    else
                        if v174 + 1 > #v157.Setting.Options then
                            v0.Settings[v161] = v157.Setting.Options[1];
                        else
                            v0.Settings[v161] = v157.Setting.Options[v174 + 1];
                        end;
                        v64(v161);
                        v162.Buttons.Multiple.mText.Text = v0.Settings[v161];
                        v162.Buttons.Multiple.mTextBG.Text = v0.Settings[v161];
                        v162.Buttons.Reset.Visible = v0.Settings[v161] ~= v157.Setting.Options[1];
                        if v157.Callback and l_freeze_0[v157.Callback] then
                            l_freeze_0[v157.Callback](v0.Settings[v161]);
                        end;
                        return;
                    end;
                end, false, 2);
            end;
            v10:InitializeButton(v162.Buttons.Reset, function() --[[ Line: 610 ]]
                -- upvalues: v154 (ref), v161 (ref), v157 (ref), v162 (ref)
                v154(v161, v157, v162);
            end, false, 2);
            return v162;
        end)();
        if not v175 then
            return;
        else
            v175.LayoutOrder = v158;
            v175.Title.Text = v157.UITitle;
            v175.Desc.Text = v157.UIDesc;
            v175.Parent = v159;
            return v175;
        end;
    end;
    local function v180(v177, v178) --[[ Line: 629 ]] --[[ Name: weakTxtMatch ]]
        local v179 = true;
        if string.sub(string.lower(v177), 1, #v178) ~= string.lower(v178) then
            v179 = string.match(string.lower(v177), string.lower(v178));
        end;
        return v179;
    end;
    for v181, v182 in pairs(v45) do
        local v183 = 1;
        local l_Contents_0 = l_Settings_1.Bottom["Items_" .. tostring(v181)].Contents;
        local v185 = {};
        local v186 = {};
        for _, v188 in ipairs(v46[v181]) do
            local v189 = v182[v188];
            local l_v183_0 = v183;
            local v191 = l_ReplicatedStorage_0.Assets.UI._Templates.Settings.Section:Clone();
            v191.Text = v188;
            v191.LayoutOrder = l_v183_0;
            v191.Parent = l_Contents_0;
            local l_v191_0 = v191;
            table.insert(v186, l_v191_0);
            for _, v194 in ipairs(v53[v181][v188]) do
                v183 = v183 + 1;
                local v195 = v189[v194];
                if not v0.Settings[v194] then
                    v0.Settings[v194] = v195.Setting.Value;
                end;
                local l_v183_1 = v183;
                local l_Value_0 = v195.Setting.Value;
                local v211 = (function() --[[ Line: 500 ]]
                    -- upvalues: v195 (copy), v8 (ref), l_Settings_0 (ref), v70 (ref), l_Value_0 (copy), v0 (ref), v194 (copy), l_freeze_0 (ref), v64 (ref), v156 (copy), v85 (ref), v123 (ref), v125 (ref), v124 (ref), v140 (copy), v126 (ref), v10 (ref), v100 (ref), v154 (copy)
                    local v198 = nil;
                    if v195.SettingType == v8.SETTING_TYPE.Toggle then
                        v198 = l_Settings_0.Toggle:Clone();
                        v70(v198, l_Value_0, false);
                        local function _() --[[ Line: 508 ]] --[[ Name: upd ]]
                            -- upvalues: v70 (ref), v198 (ref), v0 (ref), v194 (ref), v195 (ref), l_freeze_0 (ref), v64 (ref)
                            v70(v198, v0.Settings[v194], true);
                            if v195.Callback and l_freeze_0[v195.Callback] then
                                l_freeze_0[v195.Callback](v0.Settings[v194]);
                            end;
                            v198.Buttons.Reset.Visible = v0.Settings[v194] ~= v195.Setting.Value;
                            v64(v194);
                        end;
                        v156(v198.Buttons.ToggleBtn);
                        v198.Buttons.ToggleBtn.MouseButton1Click:Connect(function() --[[ Line: 519 ]]
                            -- upvalues: v85 (ref), v194 (ref), v195 (ref), v198 (ref), v0 (ref)
                            v85(v194, v195, v198, not v0.Settings[v194], true, false);
                        end);
                        v198.Buttons.Reset.Visible = v0.Settings[v194] ~= v195.Setting.Value;
                    elseif v195.SettingType == v8.SETTING_TYPE.Slider then
                        v0.Settings[v194] = v195.Setting.Value;
                        v198 = l_Settings_0.Slider:Clone();
                        local v200 = ("%%.%*f"):format((tostring(v195.Setting.Decimals)));
                        local v201 = string.format(v200, v195.Setting.Value);
                        local v202 = v195.Setting.Decimals == 0 and 1 or tonumber("." .. string.rep("0", v195.Setting.Decimals - 1) .. "1");
                        v198.Buttons.Input.Text = v201;
                        v198.Buttons.Input.PlaceholderText = v201;
                        v198.BarHolder.Bar.Slider.MouseButton1Down:Connect(function() --[[ Line: 540 ]]
                            -- upvalues: v123 (ref), v198 (ref), v125 (ref), v194 (ref), v124 (ref), v195 (ref), v140 (ref)
                            v123 = v198;
                            v125 = v194;
                            v124 = v195;
                            v140();
                        end);
                        v198.BarHolder.Bar.Slider.MouseButton1Up:Connect(function() --[[ Line: 546 ]]
                            -- upvalues: v126 (ref)
                            v126 = v126 + 1;
                        end);
                        v156(v198.BarHolder.Bar.Slider);
                        v10:InitializeButton(v198.BarHolder.IncreaseBtn, function() --[[ Line: 551 ]]
                            -- upvalues: v100 (ref), v194 (ref), v195 (ref), v200 (copy), v198 (ref), v202 (copy)
                            v100(v194, v195, v200, v198, v202, nil);
                        end, false, 5);
                        v10:InitializeButton(v198.BarHolder.DecreaseBtn, function() --[[ Line: 555 ]]
                            -- upvalues: v100 (ref), v194 (ref), v195 (ref), v200 (copy), v198 (ref), v202 (copy)
                            v100(v194, v195, v200, v198, -v202, nil);
                        end, false, 2);
                        v198.Buttons.Input.FocusLost:Connect(function(v203) --[[ Line: 559 ]]
                            -- upvalues: v198 (ref), v100 (ref), v194 (ref), v195 (ref), v200 (copy), v0 (ref)
                            local v204 = v203 and tonumber(v198.Buttons.Input.Text);
                            if not v203 or not v204 then
                                v100(v194, v195, v200, v198, nil, v0.Settings[v194]);
                                return;
                            else
                                if not v100(v194, v195, v200, v198, nil, v204) then
                                    v100(v194, v195, v200, v198, nil, v0.Settings[v194]);
                                end;
                                return;
                            end;
                        end);
                        local l_Slider_2 = v198.BarHolder.Bar.Slider;
                        local l_fromScale_2 = UDim2.fromScale;
                        local l_Min_2 = v195.Setting.Min;
                        local l_Max_2 = v195.Setting.Max;
                        l_Slider_2.Position = l_fromScale_2((v0.Settings[v194] - l_Min_2) / (l_Max_2 - l_Min_2), 0.5);
                        v198.Buttons.Reset.Visible = v0.Settings[v194] ~= v195.Setting.Value;
                    elseif v195.SettingType == v8.SETTING_TYPE.Shifter then
                        v198 = l_Settings_0.Shifter:Clone();
                        local function _() --[[ Line: 579 ]] --[[ Name: updShifterTxt ]]
                            -- upvalues: v198 (ref), v0 (ref), v194 (ref), v195 (ref)
                            v198.Buttons.Multiple.mText.Text = v0.Settings[v194];
                            v198.Buttons.Multiple.mTextBG.Text = v0.Settings[v194];
                            v198.Buttons.Reset.Visible = v0.Settings[v194] ~= v195.Setting.Options[1];
                        end;
                        v0.Settings[v194] = v195.Setting.Options[1];
                        v198.Buttons.Multiple.mText.Text = v0.Settings[v194];
                        v198.Buttons.Multiple.mTextBG.Text = v0.Settings[v194];
                        v198.Buttons.Reset.Visible = v0.Settings[v194] ~= v195.Setting.Options[1];
                        v10:InitializeButton(v198.Buttons.Multiple, function() --[[ Line: 588 ]]
                            -- upvalues: v195 (ref), v0 (ref), v194 (ref), v64 (ref), v198 (ref), l_freeze_0 (ref)
                            local v210 = table.find(v195.Setting.Options, v0.Settings[v194]);
                            if not v210 then
                                return;
                            else
                                if v210 + 1 > #v195.Setting.Options then
                                    v0.Settings[v194] = v195.Setting.Options[1];
                                else
                                    v0.Settings[v194] = v195.Setting.Options[v210 + 1];
                                end;
                                v64(v194);
                                v198.Buttons.Multiple.mText.Text = v0.Settings[v194];
                                v198.Buttons.Multiple.mTextBG.Text = v0.Settings[v194];
                                v198.Buttons.Reset.Visible = v0.Settings[v194] ~= v195.Setting.Options[1];
                                if v195.Callback and l_freeze_0[v195.Callback] then
                                    l_freeze_0[v195.Callback](v0.Settings[v194]);
                                end;
                                return;
                            end;
                        end, false, 2);
                    end;
                    v10:InitializeButton(v198.Buttons.Reset, function() --[[ Line: 610 ]]
                        -- upvalues: v154 (ref), v194 (ref), v195 (ref), v198 (ref)
                        v154(v194, v195, v198);
                    end, false, 2);
                    return v198;
                end)();
                local v212;
                if not v211 then
                    v212 = nil;
                else
                    v211.LayoutOrder = l_v183_1;
                    v211.Title.Text = v195.UITitle;
                    v211.Desc.Text = v195.UIDesc;
                    v211.Parent = l_Contents_0;
                    v212 = v211;
                end;
                table.insert(v185, {
                    v194, 
                    v195, 
                    v212, 
                    l_v191_0
                });
            end;
            v183 = v183 + 1;
        end;
        v57[v181] = v185;
        v10:InitializeButton(l_Contents_0.Parent.ResetTab, function() --[[ Line: 665 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), v181 (copy), v185 (copy), v0 (ref), v8 (ref), v154 (copy)
            l_ReplicatedStorage_0.Modules.Controllers.UIController.Modal:Invoke("CANCEL_ACCEPT", {
                Title = string.upper("reset " .. v181 .. " settings"), 
                Description = "This will reset all of the settings in the " .. string.upper(v181) .. " tab. Are you sure?"
            }).Event:Connect(function(v213) --[[ Line: 671 ]]
                -- upvalues: v185 (ref), v0 (ref), v8 (ref), v154 (ref), l_ReplicatedStorage_0 (ref)
                if not v213 then
                    return;
                else
                    local v214 = {};
                    local v215 = false;
                    for _, v217 in pairs(v185) do
                        if v0.Settings[v217[1]] ~= nil then
                            local v218 = v217[2].SettingType == v8.SETTING_TYPE.Shifter and v217[2].Setting.Options[1] or v217[2].Setting.Value;
                            if v0.Settings[v217[1]] ~= v218 then
                                v214[v217[1]] = v218;
                                v154(v217[1], v217[2], v217[3], true);
                                v215 = true;
                            end;
                        end;
                    end;
                    if v215 then
                        l_ReplicatedStorage_0.Remotes.PlayerData.Settings.UpdateSettings:FireServer(v214);
                    end;
                    return;
                end;
            end);
        end, false, 2);
        l_Contents_0.Parent.SearchBox:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 699 ]]
            -- upvalues: l_Contents_0 (copy), v185 (copy), v186 (copy), v180 (copy)
            local l_Text_0 = l_Contents_0.Parent.SearchBox.Text;
            if l_Text_0 == "" then
                for _, v221 in pairs(v185) do
                    v221[3].Visible = true;
                    v221[4].Visible = true;
                end;
                return;
            else
                local v222 = table.clone(v186);
                for _, v224 in pairs(v185) do
                    if v180(v224[2].UITitle, l_Text_0) or v180(v224[1], l_Text_0) then
                        local v225 = table.find(v222, v224[4]);
                        if v225 then
                            table.remove(v222, v225);
                        end;
                        v224[4].Visible = true;
                        v224[3].Visible = true;
                    else
                        v224[3].Visible = false;
                    end;
                end;
                for _, v227 in pairs(v222) do
                    v227.Visible = false;
                end;
                return;
            end;
        end);
    end;
    v119(true);
    local l_Scale_0 = l__RESOLUTION_0.Scale;
    do
        local l_l_Scale_0_0 = l_Scale_0;
        l__RESOLUTION_0:GetPropertyChangedSignal("Scale"):Connect(function() --[[ Line: 737 ]]
            -- upvalues: l__RESOLUTION_0 (copy), l_Settings_1 (copy), l_l_Scale_0_0 (ref)
            local l_Scale_1 = l__RESOLUTION_0.Scale;
            for _, v232 in l_Settings_1.Bottom:GetChildren() do
                if v232:IsA("Frame") and string.find(v232.Name, "Items_") then
                    local l_Contents_1 = v232.Contents;
                    l_Contents_1.CanvasPosition = l_Contents_1.CanvasPosition / l_l_Scale_0_0 * l_Scale_1;
                end;
            end;
            l_l_Scale_0_0 = l_Scale_1;
        end);
    end;
end;
v0.GetPlatform = function() --[[ Line: 759 ]] --[[ Name: GetPlatform ]]
    -- upvalues: l_GuiService_0 (copy), l_UserInputService_0 (copy)
    if l_GuiService_0:IsTenFootInterface() then
        return "Console";
    elseif not l_UserInputService_0.KeyboardEnabled and l_UserInputService_0.TouchEnabled then
        return "Mobile";
    else
        return "Desktop";
    end;
end;
v0.OnSettingChanged = function(_, v235, v236) --[[ Line: 769 ]] --[[ Name: OnSettingChanged ]]
    -- upvalues: v56 (copy)
    if not v56[v235] then
        v56[v235] = {
            v236
        };
        return;
    else
        table.insert(v56[v235], v236);
        return;
    end;
end;
return v0;