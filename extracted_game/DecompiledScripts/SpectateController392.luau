local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("CollectionService");
local l_ProximityPromptService_0 = game:GetService("ProximityPromptService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_TweenService_0 = game:GetService("TweenService");
local v6 = require(l_ReplicatedStorage_0.Modules.Controllers.CrosshairController);
local v7 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v8 = require(l_ReplicatedStorage_0.Modules.Controllers.ViewmodelController);
local v9 = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v10 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v11 = require(l_ReplicatedStorage_0.Modules.Misc.CalculateSpread);
local v12 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local _ = require(l_ReplicatedStorage_0.Modules.Misc.SetupMapForMatch);
local v14 = require(l_ReplicatedStorage_0.Modules.Lib.Freecam);
local v15 = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController.WalkspeedHandler);
local v16 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v17 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs.Gun._GunConfigType);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs.Melee._MeleeConfigType);
local v20 = require(l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs.GetWeaponConfig);
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v22 = {
    FreecamAllowed = false
};
local function v30(v23, v24) --[[ Line: 89 ]] --[[ Name: HighlightPlayerViewportFrame ]]
    -- upvalues: v7 (copy), l_TweenService_0 (copy)
    local v25 = tostring(v23);
    local l_TopInfo_0 = v7.InGameUI.Top.TopInfo;
    local v27 = l_TopInfo_0.EnemyTeam:FindFirstChild(v25) or l_TopInfo_0.MyTeam:FindFirstChild(v25);
    if v27 then
        local l_UIStroke_0 = v27:FindFirstChild("UIStroke");
        if l_UIStroke_0 then
            local l_l_UIStroke_0_Attribute_0 = l_UIStroke_0:GetAttribute("col");
            if not l_l_UIStroke_0_Attribute_0 then
                l_l_UIStroke_0_Attribute_0 = l_UIStroke_0.Color;
                l_UIStroke_0:SetAttribute("col", l_l_UIStroke_0_Attribute_0);
            end;
            l_TweenService_0:Create(l_UIStroke_0, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Color = v24 and Color3.fromRGB(255, 255, 255) or l_l_UIStroke_0_Attribute_0
            }):Play();
        end;
    end;
end;
v22.SetupMatch = function(_, v32, v33, v34) --[[ Line: 114 ]] --[[ Name: SetupMatch ]]
    -- upvalues: v22 (copy), v10 (copy)
    for v35 = #v32, 1, -1 do
        local v36 = v32[v35];
        if not v36.Character or not v36.Character.Parent or not v36.Character:FindFirstChild("Humanoid") or v36.Character.Humanoid.Health <= 0 then
            table.remove(v32, v35);
        end;
    end;
    if v22.PlayerSpectatingMaid then
        v22.PlayerSpectatingMaid:CleanUp();
    end;
    v22.FreecamAllowed = v34 and true or false;
    v22.MapPivotPart = v33;
    v22.PlayersCanSpectate = v32;
    v22.CurrentPlayerSpectatingIndex = 1;
    v22.PlayerSpectatingMaid = v22.PlayerSpectatingMaid or v10.new();
end;
local v37 = CFrame.new(0, 1, 0, -1, 0, 0, 0, 0, 1, 0, 1, -0);
local v38 = CFrame.new(1, 0.5, 0, 0, 0, 1, 0, 1, -0, -1, 0, 0);
local v39 = CFrame.new(-1, 0.5, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0);
v22.ValidatePlayersCanSpectate = function(v40) --[[ Line: 138 ]] --[[ Name: ValidatePlayersCanSpectate ]]
    for v41 = #v40.PlayersCanSpectate, 1, -1 do
        local v42 = v40.PlayersCanSpectate[v41];
        if not v42 or not v42.Parent or not v42.Character or not v42.Character:FindFirstChild("Humanoid") or v42.Character.Humanoid.Health <= 0 then
            table.remove(v40.PlayersCanSpectate, v41);
        end;
    end;
end;
v22.SpectateMapPivot = function(v43) --[[ Line: 148 ]] --[[ Name: SpectateMapPivot ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v6 (copy), v7 (copy), v9 (copy)
    if not v43.MapPivotPart then
        return;
    else
        if v43.CurrentPlayerSpectating then
            v43:StopSpectatingPlayer(v43.CurrentPlayerSpectating);
            v43.CurrentPlayerSpectating = nil;
        end;
        l_ReplicatedStorage_0.Remotes.Match.Spectate:FireServer(true, "MAP_PIVOT");
        v6:Deactivate();
        v7:Scope(false);
        v7:UpdateSpectateUI("No one", true);
        v7:HurtCheck(100);
        v43.CurrentPlayerSpectatingIndex = 0;
        v9:LockFOV(false);
        v9:SetFOV(0);
        workspace.CurrentCamera.CFrame = v43.MapPivotPart.CFrame;
        return;
    end;
end;
v22.StartSpectating = function(v44) --[[ Line: 171 ]] --[[ Name: StartSpectating ]]
    -- upvalues: l_ProximityPromptService_0 (copy), v7 (copy)
    v44.Spectating = true;
    l_ProximityPromptService_0.Enabled = false;
    v44:ValidatePlayersCanSpectate();
    v44.CurrentPlayerSpectatingIndex = if v44.LastPlayerSpectated and v44.LastPlayerSpectated.Parent then table.find(v44.PlayersCanSpectate, v44.LastPlayerSpectated) or 1 else 1;
    local v45 = v44.PlayersCanSpectate[v44.CurrentPlayerSpectatingIndex];
    v7.Spectating = true;
    v7:UpdateSpectateUI(if v45 ~= nil then v45 else "No one", false);
    if not v45 then
        v44:SpectateMapPivot();
        return;
    else
        v44:Spectate(v45);
        return;
    end;
end;
v22.StopSpectating = function(v46) --[[ Line: 192 ]] --[[ Name: StopSpectating ]]
    -- upvalues: l_ProximityPromptService_0 (copy), v7 (copy), l_ReplicatedStorage_0 (copy), v15 (copy)
    if not v46.Spectating then
        return;
    else
        v46.Spectating = false;
        l_ProximityPromptService_0.Enabled = true;
        v7.InGameUI.BottomLeft.Freecam.Visible = false;
        l_ReplicatedStorage_0.Remotes.Match.Spectate:FireServer(false);
        v46:StopFreecam();
        if v46.CurrentPlayerSpectating then
            v46:StopSpectatingPlayer(v46.CurrentPlayerSpectating);
            v46.CurrentPlayerSpectating = nil;
        end;
        v15:RemoveTag("SpectatingFreeze");
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
        v7.Spectating = false;
        v7:UpdateSpectateUI(nil, false);
        v7:Scope(false);
        v7:HurtCheck(100);
        return;
    end;
end;
local function v49(v47, v48) --[[ Line: 219 ]] --[[ Name: setCharacterDescendantVisibility ]]
    if (v47:IsA("BasePart") or v47:IsA("Decal")) and v47.Name ~= "HumanoidRootPart" and v47.Name ~= "FakeHead" and not v47:FindFirstAncestorOfClass("Tool") then
        if v48 then
            v47.Transparency = v47:GetAttribute("og_spectate_transparency") or v47.Transparency;
            return;
        else
            if not v47:GetAttribute("og_spectate_transparency") then
                v47:SetAttribute("og_spectate_transparency", v47.Transparency);
            end;
            v47.Transparency = 1;
        end;
    end;
end;
v22.SetCharacterVisibility = function(_, v51, v52) --[[ Line: 232 ]] --[[ Name: SetCharacterVisibility ]]
    -- upvalues: v49 (copy)
    for _, v54 in pairs(v51:GetDescendants()) do
        v49(v54, v52);
    end;
end;
v22.HookTool = function(v55, v56) --[[ Line: 238 ]] --[[ Name: HookTool ]]
    if not v55.CurrentToolConfig then
        return;
    else
        local l_ToolWeld_0 = v56:FindFirstChild("ToolWeld");
        if l_ToolWeld_0 then
            l_ToolWeld_0.Part0 = v55.CurrentSpectatingViewmodel.viewmodelModel:FindFirstChild(v55.CurrentToolConfig.MotorSettings.Part0) or l_ToolWeld_0.Part0;
            l_ToolWeld_0.C0 = l_ToolWeld_0:GetAttribute("ogcf") or l_ToolWeld_0.C0;
        end;
        return;
    end;
end;
v22.DehookTool = function(v58, v59, v60) --[[ Line: 250 ]] --[[ Name: DehookTool ]]
    -- upvalues: v38 (copy), v39 (copy), v37 (copy)
    local v61 = v60 or v58.CurrentPlayerSpectating;
    if not v61 or not v61.Character or not v58.CurrentToolConfig then
        return;
    else
        local l_ToolWeld_1 = v59:FindFirstChild("ToolWeld");
        if l_ToolWeld_1 then
            l_ToolWeld_1.Part0 = v61.Character:FindFirstChild(v58.CurrentToolConfig.MotorSettings.Part0) or l_ToolWeld_1.Part0;
            local l_Torso_0 = v61.Character:FindFirstChild("Torso");
            local l_HumanoidRootPart_0 = v61.Character:FindFirstChild("HumanoidRootPart");
            if not l_Torso_0 or not l_HumanoidRootPart_0 then
                return;
            else
                local l_l_ToolWeld_1_Attribute_0 = l_ToolWeld_1:GetAttribute("ogcf");
                if l_l_ToolWeld_1_Attribute_0 == nil then
                    return;
                else
                    local l_l_Torso_0_FirstChild_0 = l_Torso_0:FindFirstChild("Right Shoulder");
                    local l_l_Torso_0_FirstChild_1 = l_Torso_0:FindFirstChild("Left Shoulder");
                    local l_Neck_0 = l_Torso_0:FindFirstChild("Neck");
                    local l_Attribute_0 = v61.Character:GetAttribute("cv_lv");
                    if l_Attribute_0 == nil or l_l_Torso_0_FirstChild_0 == nil or l_l_Torso_0_FirstChild_1 == nil or l_Neck_0 == nil then
                        return;
                    else
                        local l_Unit_0 = Vector3.new(0, l_Attribute_0.Y, -1).Unit;
                        local v71 = CFrame.lookAlong(Vector3.new(0, 0.5, 0, 0), l_Unit_0);
                        local v72 = CFrame.new(v71.Position):Inverse();
                        local l_Rotation_0 = l_Torso_0.CFrame:ToObjectSpace(l_HumanoidRootPart_0.CFrame).Rotation;
                        l_ToolWeld_1.C0 = l_Rotation_0 * v71 * l_l_ToolWeld_1_Attribute_0 * v72;
                        if l_l_Torso_0_FirstChild_0 then
                            l_l_Torso_0_FirstChild_0.C0 = l_Rotation_0 * v71 * v38 * v72;
                        end;
                        if l_l_Torso_0_FirstChild_1 then
                            l_l_Torso_0_FirstChild_1.C0 = l_Rotation_0 * v71 * v39 * v72;
                        end;
                        if l_Neck_0 then
                            l_Neck_0.C0 = CFrame.new(0, v37.Y, 0) * CFrame.Angles(4.71238898038469, 0, 3.141592653589793) * CFrame.Angles(-math.asin(l_Unit_0.Y), 0, 0);
                        end;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
v22.StopSpectatingPlayer = function(v74, v75) --[[ Line: 302 ]] --[[ Name: StopSpectatingPlayer ]]
    -- upvalues: v9 (copy), l_RunService_0 (copy), v7 (copy), v30 (copy)
    v9.CamBobbingBound = false;
    l_RunService_0:UnbindFromRenderStep("SpectateCam");
    l_RunService_0:UnbindFromRenderStep("CamBobbing");
    v74.PlayerSpectatingMaid:CleanUp();
    if v74.CurrentTool and v74.CurrentToolConfig then
        v74:DehookTool(v74.CurrentTool, v75);
        v74.CurrentTool = nil;
        v74.CurrentToolConfig = nil;
    end;
    if v74.CurrentSpectatingViewmodel then
        v74.CurrentSpectatingViewmodel:Destroy();
    end;
    if v74.CurrentHighlight then
        v74.CurrentHighlight:Destroy();
        v74.CurrentHighlight = nil;
    end;
    if v74.DeathCamRunServiceConnection then
        v74.DeathCamRunServiceConnection:Disconnect();
        v74.DeathCamRunServiceConnection = nil;
    end;
    if v75.Character then
        local l_Head_0 = v75.Character:FindFirstChild("Head");
        if l_Head_0 then
            local l_Friend_0 = l_Head_0:FindFirstChild("Friend");
            if l_Friend_0 then
                l_Friend_0.IconBillboard.Enabled = true;
                l_Friend_0.NameBillboard.Enabled = true;
            end;
        end;
    end;
    v7:Scope(false);
    v9:SetFOV(0);
    v30(v75.UserId, false);
    if not v75.Character then
        return;
    else
        v74:SetCharacterVisibility(v75.Character, true);
        return;
    end;
end;
v22.PlayerSpectatingDied = function(v78) --[[ Line: 352 ]] --[[ Name: PlayerSpectatingDied ]]
    -- upvalues: v22 (copy), v7 (copy), v9 (copy)
    local l_CurrentPlayerSpectating_0 = v78.CurrentPlayerSpectating;
    v22:StopSpectatingPlayer(l_CurrentPlayerSpectating_0);
    v7:Hurt(0, false);
    v7:UpdateHealthbar(0, false);
    task.defer(function() --[[ Line: 358 ]]
        -- upvalues: l_CurrentPlayerSpectating_0 (copy), v78 (copy), v9 (ref)
        local v80 = workspace.Debris.Ragdolls:WaitForChild(l_CurrentPlayerSpectating_0.UserId, 2);
        if v78.CurrentPlayerSpectating ~= l_CurrentPlayerSpectating_0 or not v80 then
            return;
        else
            v78.DeathCamRunServiceConnection = v9:DeathCam(v80);
            task.wait(2);
            if not v78.Spectating then
                return;
            else
                if v78.CurrentPlayerSpectating == l_CurrentPlayerSpectating_0 then
                    v78:ChangeIndexAndSpectate(1);
                end;
                return;
            end;
        end;
    end);
end;
v22.Spectate = function(v81, v82) --[[ Line: 378 ]] --[[ Name: Spectate ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v9 (copy), v7 (copy), l_UserInputService_0 (copy), v30 (copy), v20 (copy), v8 (copy), v6 (copy), v49 (copy), v11 (copy), v17 (copy), v12 (copy), l_RunService_0 (copy)
    if not v82.Character then
        return;
    else
        local l_HumanoidRootPart_1 = v82.Character:FindFirstChild("HumanoidRootPart");
        if not l_HumanoidRootPart_1 then
            return;
        else
            local l_Humanoid_0 = v82.Character:FindFirstChild("Humanoid");
            if not l_Humanoid_0 then
                return;
            else
                v81:StopFreecam();
                l_ReplicatedStorage_0.Remotes.Match.Spectate:FireServer(true, v82);
                local l_Head_1 = v82.Character:FindFirstChild("Head");
                if l_Head_1 then
                    local l_Friend_1 = l_Head_1:FindFirstChild("Friend");
                    if l_Friend_1 then
                        l_Friend_1.IconBillboard.Enabled = false;
                        l_Friend_1.NameBillboard.Enabled = false;
                    end;
                end;
                if v81.CurrentPlayerSpectating then
                    v81:StopSpectatingPlayer(v81.CurrentPlayerSpectating);
                    v81.CurrentPlayerSpectating = nil;
                end;
                v9:LockFOV(false);
                v9:SetFOV(0);
                v81.CurrentHighlight = Instance.new("Highlight");
                v81.CurrentHighlight.FillTransparency = 1;
                v81.CurrentHighlight.OutlineTransparency = 1;
                v81.CurrentHighlight.Parent = v82.Character;
                v81.CurrentPlayerSpectating = v82;
                v81.LastPlayerSpectated = v82;
                v7.InGameUI.Spectate.Visible = true;
                v7.InGameUI.BottomLeft.Freecam.Visible = v81.FreecamAllowed and (l_UserInputService_0.KeyboardEnabled or l_UserInputService_0.GamepadEnabled);
                v7:UpdateSpectateUI(v82, true);
                v7:Scope(false);
                v7:Hurt(l_Humanoid_0.Health, true);
                v30(v82.UserId, true);
                local function v89(v87) --[[ Line: 433 ]] --[[ Name: toolAdded ]]
                    -- upvalues: v81 (copy), v82 (copy), v20 (ref), v8 (ref), v6 (ref)
                    if v81.CurrentTool == v87 then
                        return;
                    else
                        if v81.CurrentTool then
                            v81:DehookTool(v81.CurrentTool, v82);
                            v81.CurrentTool = nil;
                            v81.CurrentToolConfig = nil;
                        end;
                        v81.CurrentTool = v87;
                        local v88 = v20(v87);
                        v81.CurrentToolConfig = v88;
                        v81.CurrentSpectatingViewmodel = v8.new({
                            Mode = v8.Enum.Mode.Spectating, 
                            Tool = v87, 
                            AimInConfig = v88.AimIn, 
                            AimOffset = v88.AimOffsetCF, 
                            SwayPivotOffset = v88.SwayPivotOffsetCF, 
                            StaticOffsetAddition = v88.VMOffsetCF, 
                            AnimationsUseTorso = v88.AnimationsUseTorso, 
                            Character = v82.Character
                        });
                        v81:HookTool(v87);
                        v6:Activate(v88.CrosshairMode, v82.Character, true);
                        return;
                    end;
                end;
                local function _(v90) --[[ Line: 462 ]] --[[ Name: toolRemoved ]]
                    -- upvalues: v81 (copy), v82 (copy), v6 (ref)
                    if v81.CurrentTool ~= v90 then
                        return;
                    else
                        v81:DehookTool(v90, v82);
                        v81.CurrentTool = nil;
                        v81.CurrentToolConfig = nil;
                        if v81.CurrentSpectatingViewmodel then
                            v81.CurrentSpectatingViewmodel:Destroy();
                        end;
                        v6:Deactivate();
                        return;
                    end;
                end;
                v81.PlayerSpectatingMaid:GiveTask(v82.Character.ChildAdded:Connect(function(v92) --[[ Line: 478 ]]
                    -- upvalues: v89 (copy)
                    if v92:IsA("Tool") then
                        v89(v92);
                    end;
                end));
                v81.PlayerSpectatingMaid:GiveTask(v82.Character.DescendantAdded:Connect(function(v93) --[[ Line: 483 ]]
                    -- upvalues: v49 (ref)
                    v49(v93, false);
                end));
                v81.PlayerSpectatingMaid:GiveTask(v82.Character.ChildRemoved:Connect(function(v94) --[[ Line: 487 ]]
                    -- upvalues: v81 (copy), v82 (copy), v6 (ref)
                    if v94:IsA("Tool") then
                        if v81.CurrentTool ~= v94 then
                            return;
                        else
                            v81:DehookTool(v94, v82);
                            v81.CurrentTool = nil;
                            v81.CurrentToolConfig = nil;
                            if v81.CurrentSpectatingViewmodel then
                                v81.CurrentSpectatingViewmodel:Destroy();
                            end;
                            v6:Deactivate();
                        end;
                    end;
                end));
                local l_Tool_0 = v82.Character:FindFirstChildOfClass("Tool");
                if l_Tool_0 then
                    v89(l_Tool_0);
                end;
                v81:SetCharacterVisibility(v82.Character, false);
                v9:InitBobbing(v82.Character);
                l_Tool_0 = function(v96, v97, v98) --[[ Line: 501 ]] --[[ Name: calculateSpread ]]
                    -- upvalues: v81 (copy), v11 (ref), l_Humanoid_0 (copy), v6 (ref)
                    if not v81.CurrentToolConfig then
                        return;
                    else
                        local v99 = v11(l_Humanoid_0, v98, l_Humanoid_0:GetAttribute("Crouching"), v96, v97, v81.CurrentToolConfig.Spread);
                        v6:SetSpread(v99);
                        return;
                    end;
                end;
                workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                local v100 = false;
                local v101 = false;
                local v102 = l_Humanoid_0:GetAttribute("Aiming") and true or false;
                local l_v102_0 = v102;
                local l_Health_0 = l_Humanoid_0.Health;
                local v105 = false;
                local v106 = 0;
                v7.InGameUI.Bottom.Visible = true;
                v17(v7.InGameUI.Bottom.Username.mText, table.concat(string.split(string.upper(v82.Name), ""), " "));
                v7:UpdateHealthbar(l_Health_0, true);
                local v107 = nil;
                if v100 then
                    v9:ChangeFOV(20);
                end;
                if v101 then
                    v9:ChangeFOV(10);
                end;
                local l_AimFOV_0 = v12.Settings.AimFOV;
                local l_FOV_0 = v12.Settings.FOV;
                local function _() --[[ Line: 534 ]] --[[ Name: scopeIn ]]
                    -- upvalues: l_v102_0 (ref), v107 (ref), v81 (copy), v7 (ref)
                    l_v102_0 = true;
                    v107 = v81.CurrentTool;
                    if v81.CurrentSpectatingViewmodel then
                        local l_CurrentSpectatingViewmodel_0 = v81.CurrentSpectatingViewmodel;
                        l_CurrentSpectatingViewmodel_0.offset = l_CurrentSpectatingViewmodel_0.offset * CFrame.new(0, 0, 10);
                    end;
                    v7:Scope(true);
                end;
                if l_v102_0 then
                    l_v102_0 = true;
                    v107 = v81.CurrentTool;
                    if v81.CurrentSpectatingViewmodel then
                        local l_CurrentSpectatingViewmodel_1 = v81.CurrentSpectatingViewmodel;
                        l_CurrentSpectatingViewmodel_1.offset = l_CurrentSpectatingViewmodel_1.offset * CFrame.new(0, 0, 10);
                    end;
                    v7:Scope(true);
                    v9:ChangeFOV(-(l_FOV_0 - l_AimFOV_0));
                    v6:Visible(false);
                end;
                v7:HurtCheck(l_Health_0);
                local v113 = nil;
                l_RunService_0:BindToRenderStep("SpectateCam", 199, function(v114) --[[ Line: 553 ]]
                    -- upvalues: v82 (copy), l_HumanoidRootPart_1 (copy), l_RunService_0 (ref), v81 (copy), l_Humanoid_0 (copy), v113 (ref), l_Health_0 (ref), v7 (ref), v100 (ref), v9 (ref), v101 (ref), v6 (ref), v11 (ref), v102 (ref), v106 (ref), l_FOV_0 (ref), v12 (ref), l_AimFOV_0 (ref), l_v102_0 (ref), v107 (ref), v105 (ref)
                    if not v82.Parent or not v82.Character or not v82.Character.Parent or not l_HumanoidRootPart_1.Parent then
                        l_RunService_0:UnbindFromRenderStep("SpectateCam");
                        v81:ChangeIndexAndSpectate(1);
                        return;
                    else
                        local l_Attribute_1 = v82.Character:GetAttribute("cv_lv");
                        local v116 = Vector3.new(0, 1.5 + l_Humanoid_0.HipHeight, 0);
                        if l_Attribute_1 then
                            if not v113 then
                                v113 = l_Attribute_1;
                            else
                                v113 = v113:Lerp(l_Attribute_1, 30 * v114);
                            end;
                            workspace.CurrentCamera.CFrame = CFrame.lookAlong(l_HumanoidRootPart_1.CFrame.Position + v116, v113);
                        else
                            workspace.CurrentCamera.CFrame = l_HumanoidRootPart_1.CFrame + v116;
                        end;
                        local v117 = l_Humanoid_0:GetAttribute("Sliding") and true or false;
                        local v118 = l_Humanoid_0:GetAttribute("Sprinting") and true or false;
                        local v119 = l_Humanoid_0:GetAttribute("Aiming") and true or false;
                        local v120 = l_Humanoid_0:GetAttribute("Inspecting") and true or false;
                        local l_Health_1 = l_Humanoid_0.Health;
                        if l_Health_1 ~= l_Health_0 then
                            v7:UpdateHealthbar(l_Health_1, false);
                            if l_Health_1 < l_Health_0 then
                                v7:Hurt(l_Health_1, false);
                            else
                                v7:HurtCheck(l_Health_1);
                            end;
                            l_Health_0 = l_Health_1;
                        end;
                        if v117 ~= v100 then
                            v100 = v117;
                            v9:ChangeFOV(v100 and 20 or -20, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                        end;
                        if v118 ~= v101 then
                            v101 = v118;
                            v9:ChangeFOV(v101 and 10 or -10, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                        end;
                        local l_CurrentToolConfig_0 = v81.CurrentToolConfig;
                        if l_CurrentToolConfig_0 then
                            if v6.Mode ~= "Melee" and l_CurrentToolConfig_0.Spread and v81.CurrentToolConfig then
                                local v123 = v11(l_Humanoid_0, v119, l_Humanoid_0:GetAttribute("Crouching"), v117, v118, v81.CurrentToolConfig.Spread);
                                v6:SetSpread(v123);
                            end;
                            local v124 = l_CurrentToolConfig_0.AimIn and l_CurrentToolConfig_0.AimIn.Time or 0.25;
                            if v119 ~= v102 then
                                v102 = v119;
                                v106 = os.clock();
                                if v81.CurrentSpectatingViewmodel then
                                    v81.CurrentSpectatingViewmodel:Aim(v102);
                                end;
                                if v102 then
                                    l_FOV_0 = v12.Settings.FOV;
                                    l_AimFOV_0 = v12.Settings.AimFOV;
                                    local v125 = TweenInfo.new(v124, (table.unpack(l_CurrentToolConfig_0.AimIn.Easing)));
                                    v6:Visible(false, v124);
                                    v9:ChangeFOV(-(l_FOV_0 - l_AimFOV_0), v125);
                                else
                                    if not v120 then
                                        v6:Visible(true);
                                    end;
                                    v9:ChangeFOV(l_FOV_0 - l_AimFOV_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
                                end;
                            end;
                            if l_CurrentToolConfig_0.UsesScope and not l_v102_0 and v102 and v124 <= os.clock() - v106 then
                                l_v102_0 = true;
                                v107 = v81.CurrentTool;
                                if v81.CurrentSpectatingViewmodel then
                                    local l_CurrentSpectatingViewmodel_2 = v81.CurrentSpectatingViewmodel;
                                    l_CurrentSpectatingViewmodel_2.offset = l_CurrentSpectatingViewmodel_2.offset * CFrame.new(0, 0, 10);
                                end;
                                v7:Scope(true);
                            elseif l_v102_0 and not v102 then
                                l_v102_0 = false;
                                v7:Scope(false);
                                if v81.CurrentSpectatingViewmodel and v107 == v81.CurrentTool then
                                    local l_CurrentSpectatingViewmodel_3 = v81.CurrentSpectatingViewmodel;
                                    l_CurrentSpectatingViewmodel_3.offset = l_CurrentSpectatingViewmodel_3.offset * CFrame.new(0, 0, -10);
                                end;
                            end;
                            if v105 ~= v120 then
                                v105 = v120;
                                if not v119 then
                                    v6:Visible(not v105, v105 and 0.5 or 0.25);
                                end;
                            end;
                        end;
                        return;
                    end;
                end);
                return;
            end;
        end;
    end;
end;
v22.ChangeIndexAndSpectate = function(v128, v129) --[[ Line: 666 ]] --[[ Name: ChangeIndexAndSpectate ]]
    v128:ValidatePlayersCanSpectate();
    local v130 = #v128.PlayersCanSpectate;
    if v130 < v128.CurrentPlayerSpectatingIndex then
        v128.CurrentPlayerSpectatingIndex = v130;
    end;
    if v130 <= 0 then
        v128:SpectateMapPivot();
        return;
    else
        local v131 = v128.CurrentPlayerSpectatingIndex + v129;
        if v130 < v131 then
            v131 = 1;
        elseif v131 < 1 then
            v131 = v130;
        end;
        if v128.CurrentPlayerSpectating == v128.PlayersCanSpectate[v131] then
            return;
        elseif not v128.PlayersCanSpectate[v131] or not v128.PlayersCanSpectate[v131].Character then
            v128:DoFreecam();
            return;
        else
            v128.CurrentPlayerSpectatingIndex = v131;
            v128:Spectate(v128.PlayersCanSpectate[v131]);
            return;
        end;
    end;
end;
v22.RequestToSpectateMatch = function(v132, v133) --[[ Line: 702 ]] --[[ Name: RequestToSpectateMatch ]]
    -- upvalues: v16 (copy), l_LocalPlayer_0 (copy), v15 (copy), l_ReplicatedStorage_0 (copy), l_RunService_0 (copy), v7 (copy)
    if v16.Cache.TeleportingToShootingRange then
        return;
    elseif v16.Cache.RequestingMatchData or v132.CurrentPlayerSpectating or workspace:FindFirstChild("Arena") then
        return;
    elseif not l_LocalPlayer_0.Character then
        return;
    else
        v15:ChangeWSWithTag("SpectatingFreeze", -999);
        v16.Cache.RequestingMatchData = true;
        local l_Bottom_Loading_0 = l_LocalPlayer_0.PlayerGui.SpectateBoardScreenUI.Frame.Bottom_Loading;
        l_Bottom_Loading_0.Visible = true;
        if l_ReplicatedStorage_0.Remotes.Match.RequestToSpectateMatch:InvokeServer(v133) then
            local v135 = 0;
            local v136 = nil;
            repeat
                v135 = v135 + l_RunService_0.Heartbeat:Wait();
                v136 = workspace:FindFirstChild("Arena");
            until v136 or v135 >= 6;
            if not v136 then
                local l_workspace_FirstChild_0 = workspace:FindFirstChild(v133);
                if l_workspace_FirstChild_0 then
                    l_workspace_FirstChild_0:Destroy();
                end;
                v7:ErrorText("Unknown error.");
                v15:RemoveTag("SpectatingFreeze");
            end;
        else
            v7:ErrorText("Unknown error.");
            v15:RemoveTag("SpectatingFreeze");
        end;
        l_Bottom_Loading_0.Visible = false;
        v16.Cache.RequestingMatchData = false;
        return;
    end;
end;
v22.DoFreecam = function(v138) --[[ Line: 750 ]] --[[ Name: DoFreecam ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v7 (copy), v6 (copy), v14 (copy)
    if v138.FreecamEnabled or not v138.FreecamAllowed then
        return;
    else
        v138.FreecamEnabled = true;
        if v138.CurrentPlayerSpectating then
            v138:StopSpectatingPlayer(v138.CurrentPlayerSpectating);
            v138.CurrentPlayerSpectating = nil;
        end;
        l_ReplicatedStorage_0.Remotes.Match.Spectate:FireServer(true, "MAP_PIVOT");
        v7.InGameUI.Bottom.Visible = false;
        v6:Deactivate();
        v7.InGameUI.Spectate.Visible = false;
        v14:StartFreecam();
        return;
    end;
end;
v22.StopFreecam = function(v139) --[[ Line: 770 ]] --[[ Name: StopFreecam ]]
    -- upvalues: v14 (copy)
    if not v139.FreecamEnabled then
        return;
    else
        v139.FreecamEnabled = false;
        v14:StopFreecam();
        return;
    end;
end;
script.Event.Event:Connect(function(v140) --[[ Line: 796 ]]
    -- upvalues: v22 (copy)
    if v140 == "fc" then
        if v22.FreecamEnabled then
            v22:StopFreecam();
            v22:ChangeIndexAndSpectate(0);
            return;
        else
            v22:DoFreecam();
            return;
        end;
    else
        v22:ChangeIndexAndSpectate(v140 == "n" and 1 or -1);
        return;
    end;
end);
return v22;