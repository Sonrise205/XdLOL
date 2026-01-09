local l_TweenService_0 = game:GetService("TweenService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_LocalPlayer_0:GetMouse();
local v6 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v7 = {
    BaseFOV = 70, 
    FOV = 0, 
    FOVLocked = false
};
local v8 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v9 = require(l_ReplicatedStorage_0.Modules.Lib.Spring);
local l_l_UserInputService_0_LastInputType_0 = l_UserInputService_0:GetLastInputType();
local v11 = l_l_UserInputService_0_LastInputType_0 == Enum.UserInputType.Gamepad1 or l_l_UserInputService_0_LastInputType_0 == Enum.UserInputType.Touch;
l_l_UserInputService_0_LastInputType_0 = v6.Settings.AimAssist;
local v12 = nil;
v7.ToggleAimAssist = function(_, v14, v15) --[[ Line: 79 ]] --[[ Name: ToggleAimAssist ]]
    -- upvalues: l_RunService_0 (copy), v11 (ref), l_LocalPlayer_0 (copy), v7 (copy), l_l_UserInputService_0_LastInputType_0 (ref)
    l_RunService_0:UnbindFromRenderStep("AimAssist");
    if v14 and v11 then
        local v16 = nil;
        if l_LocalPlayer_0.Character.Parent == workspace.Characters then
            v16 = workspace.Characters;
        else
            for _, v18 in pairs(l_LocalPlayer_0.Character.Parent.Parent:GetChildren()) do
                if v18 ~= l_LocalPlayer_0.Character.Parent then
                    v16 = v18;
                    break;
                end;
            end;
        end;
        do
            local l_v16_0 = v16;
            local function v34() --[[ Line: 97 ]] --[[ Name: closestCharacterInLineOfSightToCursor ]]
                -- upvalues: v15 (copy), l_LocalPlayer_0 (ref), l_v16_0 (ref)
                local v20 = nil;
                local v21 = 145;
                local v22 = v15 or 1e999;
                local l_Position_0 = workspace.CurrentCamera.CFrame.Position;
                local v24 = RaycastParams.new();
                local l_ViewportSize_0 = workspace.CurrentCamera.ViewportSize;
                v24.FilterType = Enum.RaycastFilterType.Exclude;
                v24.FilterDescendantsInstances = {
                    workspace.Debris, 
                    l_LocalPlayer_0.Character, 
                    workspace.CurrentCamera
                };
                v24.CollisionGroup = "BulletsAndProjectiles";
                for _, v27 in pairs(l_v16_0:GetChildren()) do
                    if v27:FindFirstChild("Humanoid") and v27.Humanoid.Health > 0 and v27 ~= l_LocalPlayer_0.Character and (l_LocalPlayer_0.Character.Parent == workspace.Characters or v27.Parent ~= l_LocalPlayer_0.Character.Parent) and (v27.Parent ~= workspace.Characters or v27:HasTag("Dummy")) and v27:FindFirstChild("Humanoid") and v27.Humanoid.Health > 0 then
                        local l_HumanoidRootPart_0 = v27:FindFirstChild("HumanoidRootPart");
                        if l_HumanoidRootPart_0 then
                            local l_Position_1 = l_HumanoidRootPart_0.CFrame.Position;
                            local v30, v31 = workspace.CurrentCamera:WorldToScreenPoint(l_Position_1);
                            if v31 and v22 >= (l_Position_1 - l_Position_0).Magnitude then
                                local v32 = workspace:Raycast(l_Position_0, l_Position_1 - l_Position_0, v24);
                                if not v32 or v32.Instance:IsDescendantOf(v27) then
                                    local l_Magnitude_0 = Vector2.new(v30.X - l_ViewportSize_0.X / 2, v30.Y - l_ViewportSize_0.Y / 2).Magnitude;
                                    if l_Magnitude_0 < v21 then
                                        v20 = v27;
                                        v21 = l_Magnitude_0;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
                return v20;
            end;
            l_RunService_0:BindToRenderStep("AimAssist", Enum.RenderPriority.Camera.Value - 1, function(v35) --[[ Line: 149 ]]
                -- upvalues: v11 (ref), v7 (ref), l_l_UserInputService_0_LastInputType_0 (ref), v34 (copy)
                if not v11 then
                    v7:ToggleAimAssist(false);
                    return;
                elseif not l_l_UserInputService_0_LastInputType_0 then
                    return;
                else
                    local v36 = v34();
                    if v36 then
                        local l_Position_2 = workspace.CurrentCamera.CFrame.Position;
                        workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.lookAt(l_Position_2, v36.HumanoidRootPart.CFrame.Position), v35 * 1.74);
                    end;
                    return;
                end;
            end);
        end;
    end;
end;
v7.ApplyToGameCamera = function(v38) --[[ Line: 172 ]] --[[ Name: ApplyToGameCamera ]]
    workspace.CurrentCamera.FieldOfView = v38.BaseFOV + v38.FOV;
end;
v7.ChangeFOV = function(v39, v40, v41) --[[ Line: 176 ]] --[[ Name: ChangeFOV ]]
    -- upvalues: v12 (ref), l_TweenService_0 (copy)
    v39.FOV = v39.FOV + v40;
    if v41 then
        v12 = l_TweenService_0:Create(workspace.CurrentCamera, v41, {
            FieldOfView = v39.BaseFOV + v39.FOV
        });
        v12:Play();
        return;
    else
        if v12 then
            v12:Cancel();
        end;
        v39:ApplyToGameCamera();
        return;
    end;
end;
v7.LockFOV = function(v42, v43) --[[ Line: 191 ]] --[[ Name: LockFOV ]]
    local v44 = true;
    if v43 ~= nil then
        v44 = v43;
    end;
    v42.FOVLocked = v44;
end;
v7.DeathCam = function(_, v46) --[[ Line: 201 ]] --[[ Name: DeathCam ]]
    -- upvalues: l_RunService_0 (copy)
    workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace.CurrentCamera.CameraSubject = nil;
    local v47 = v46:FindFirstChild("Head") or v46:FindFirstChild("Torso");
    local v48 = RaycastParams.new();
    v48.FilterType = Enum.RaycastFilterType.Exclude;
    v48:AddToFilter(workspace.Characters);
    v48:AddToFilter(workspace.Debris);
    return l_RunService_0.RenderStepped:Connect(function(v49) --[[ Line: 212 ]]
        -- upvalues: v47 (copy), v48 (copy)
        if not v47 or not v47.Parent then
            return;
        else
            local v50 = v49 * 7.199999999999999;
            local l_CFrame_0 = workspace.CurrentCamera.CFrame;
            local l_Rotation_0 = l_CFrame_0.Rotation;
            local v53 = nil;
            local v54 = false;
            local l_Magnitude_1 = (l_CFrame_0.Position - v47.CFrame.Position).Magnitude;
            local v56 = (v47.CFrame.Position - l_CFrame_0.Position).Unit * v50;
            if l_Magnitude_1 > 30 then
                v53 = l_CFrame_0 + v56;
            elseif l_Magnitude_1 < 10 then
                v53 = l_CFrame_0 - v56;
            else
                v54 = true;
                v53 = l_CFrame_0;
            end;
            if not v54 then
                local l_Position_3 = v47.CFrame.Position;
                local v58 = workspace:Raycast(l_Position_3, v53.Position - l_Position_3, v48);
                if v58 then
                    v53 = CFrame.new(v58.Position + v58.Normal * 0.1);
                end;
            end;
            v53 = CFrame.new(v53.Position) * l_Rotation_0:Lerp(CFrame.lookAt(v53.Position, v47.CFrame.Position).Rotation, v50);
            workspace.CurrentCamera.CFrame = v53;
            return;
        end;
    end);
end;
v7.InitBobbing = function(v59, v60) --[[ Line: 258 ]] --[[ Name: InitBobbing ]]
    -- upvalues: l_RunService_0 (copy), v6 (copy)
    if v59.CamBobbingBound then
        l_RunService_0:UnbindFromRenderStep("CamBobbing");
        v59.CamBobbingBound = false;
    end;
    v59.CamBobbingActiveForCharacter = v60;
    if v6.Settings.CameraAnimationDisabled then
        return;
    else
        v59.CurDamageFlinchCF = CFrame.identity;
        local l_Humanoid_0 = v60:FindFirstChild("Humanoid");
        local l_HumanoidRootPart_1 = v60:FindFirstChild("HumanoidRootPart");
        if not l_HumanoidRootPart_1 or not l_Humanoid_0 or l_Humanoid_0.Health <= 0 then
            return;
        else
            local v63 = 0;
            local l_identity_0 = CFrame.identity;
            local l_identity_1 = CFrame.identity;
            local l_identity_2 = CFrame.identity;
            local l_identity_3 = CFrame.identity;
            local v68 = false;
            local v69 = false;
            local l_identity_4 = CFrame.identity;
            local function _(v71) --[[ Line: 290 ]] --[[ Name: isCFrameWorthy ]]
                local v72, v73, v74 = v71:ToOrientation();
                v72 = math.abs(v72 * 100);
                v73 = math.abs(v73 * 100);
                v74 = math.abs(v74 * 100);
                if v72 < 0.05 and v73 < 0.05 and v74 < 0.05 then
                    return false;
                else
                    return true;
                end;
            end;
            v59.CamBobbingBound = true;
            l_RunService_0:BindToRenderStep("CamBobbing", 202, function(v76) --[[ Line: 305 ]]
                -- upvalues: v60 (copy), l_Humanoid_0 (copy), l_HumanoidRootPart_1 (copy), v59 (copy), l_RunService_0 (ref), v63 (ref), l_identity_4 (ref), v69 (ref), l_identity_0 (ref), l_identity_1 (ref), l_identity_2 (ref), v68 (ref), l_identity_3 (ref)
                if not v60 or not v60.Parent or not l_Humanoid_0 or not l_Humanoid_0.Parent or not l_HumanoidRootPart_1 or not l_HumanoidRootPart_1.Parent or l_Humanoid_0.Health <= 0 then
                    v59.CamBobbingBound = false;
                    v59.CamBobbingActiveForCharacter = nil;
                    l_RunService_0:UnbindFromRenderStep("CamBobbing");
                    return;
                else
                    v63 = v63 + v76;
                    local v77 = v76 * 60;
                    local l_l_Humanoid_0_Attribute_0 = l_Humanoid_0:GetAttribute("Sliding");
                    local _ = l_Humanoid_0.MoveDirection * Vector3.new(1, 0, 1, 0);
                    if l_l_Humanoid_0_Attribute_0 then
                        l_identity_4 = l_identity_4:Lerp(CFrame.Angles(0, 0, 0.04619989196455578), v77 * 0.0625);
                    else
                        l_identity_4 = l_identity_4:Lerp(CFrame.identity, v77 * 0.0625);
                    end;
                    v59.CurDamageFlinchCF = v59.CurDamageFlinchCF:Lerp(CFrame.identity, v77 * 0.25);
                    local v80 = l_Humanoid_0.MoveDirection.Magnitude > 0.1;
                    if not v80 or l_Humanoid_0:GetState() ~= Enum.HumanoidStateType.Running or not l_Humanoid_0:GetAttribute("Sprinting") or l_l_Humanoid_0_Attribute_0 then
                        if not v69 then
                            local v81 = l_identity_0:Lerp(l_identity_1, v77 * 0.25);
                            l_identity_0 = v81 * l_identity_2:Inverse();
                            l_identity_2 = v81;
                            local v82, v83, v84 = l_identity_0:ToOrientation();
                            v82 = math.abs(v82 * 100);
                            v83 = math.abs(v83 * 100);
                            v84 = math.abs(v84 * 100);
                            if not (v82 >= 0.05 or not (v83 < 0.05) or v84 >= 0.05) then
                                l_identity_0 = CFrame.identity;
                                v69 = true;
                            end;
                        end;
                        v68 = false;
                    else
                        v69 = false;
                        local v85 = math.cos(v63 * 12) * 0.15;
                        local v86 = math.abs((math.sin(v63 * 12))) * -0.15;
                        local v87 = CFrame.Angles(0, v85 * 0.05, 0) * CFrame.Angles(v86 * 0.15, 0, 0);
                        l_identity_0 = l_identity_0:Lerp(v87 * l_identity_1:Inverse(), v77 * 0.25);
                        l_identity_1 = v87;
                        v68 = true;
                    end;
                    if v80 then
                        local l_Unit_0 = workspace.CurrentCamera.CFrame:VectorToObjectSpace(l_Humanoid_0.MoveDirection).Unit;
                        l_identity_3 = l_identity_3:Lerp(CFrame.Angles(0, 0, (math.rad(-l_Unit_0.X))), v77 * 0.15);
                    else
                        l_identity_3 = l_identity_3:Lerp(CFrame.identity, v77 * 0.15);
                    end;
                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * l_identity_0 * l_identity_4 * l_identity_3 * v59.CurDamageFlinchCF;
                    return;
                end;
            end);
            return;
        end;
    end;
end;
v7.SetupRecoil = function(v89, v90, v91) --[[ Line: 375 ]] --[[ Name: SetupRecoil ]]
    v89.RecoilCfg = v90;
    v89.RollRecoilCfg = v91;
end;
local function v103(v92, v93) --[[ Line: 380 ]] --[[ Name: doRecoilFor ]]
    -- upvalues: v9 (copy), v8 (copy), l_RunService_0 (copy)
    local v94 = v9.new(v92.RecoilSpringConfig.Mass, v92.RecoilSpringConfig.Damping, v92.RecoilSpringConfig.SpringConst, 0, v92.RecoilSpeed * 10, 0);
    local v95 = v8.new();
    v94:SetGoal(v92.Recoil);
    local v101 = v93 and function(v96) --[[ Line: 386 ]]
        workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, v96);
    end or function(v97) --[[ Line: 392 ]]
        local _, _, v100 = workspace.CurrentCamera.CFrame:ToEulerAnglesYXZ();
        workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, -v100) * CFrame.Angles(v97, 0, 0) * CFrame.Angles(0, 0, v100);
    end;
    local v102 = 0;
    v95:GiveTask(l_RunService_0.RenderStepped:Connect(function() --[[ Line: 403 ]]
        -- upvalues: v94 (copy), v92 (copy), v95 (copy), v101 (copy), v102 (ref)
        if math.abs(v94.Offset - v92.Recoil) < 0.05 and v94.Acceleration < 0.05 and v94.Velocity < 0.05 then
            v95:CleanUp();
            return;
        else
            v101((math.rad(v94.Offset - v102)));
            v102 = v94.Offset;
            return;
        end;
    end));
end;
v7.Recoil = function(v104) --[[ Line: 415 ]] --[[ Name: Recoil ]]
    -- upvalues: v103 (copy)
    if not v104.RecoilCfg then
        warn("Camera has no RecoilSpring set up!");
        return;
    else
        v103(v104.RecoilCfg, false);
        if v104.RollRecoilCfg then
            v103(v104.RollRecoilCfg, true);
        end;
        return;
    end;
end;
local _ = function(v105) --[[ Line: 427 ]] --[[ Name: rollAxisSpring ]]
    -- upvalues: v8 (copy), l_RunService_0 (copy)
    local v106 = v8.new();
    local v107 = 0;
    v106:GiveTask(l_RunService_0.RenderStepped:Connect(function(_) --[[ Line: 431 ]]
        -- upvalues: v105 (copy), v106 (copy), v107 (ref)
        if math.abs(v105.Offset) < 0.005 and v105.Acceleration < 0.005 and v105.Velocity < 0.005 then
            v106:CleanUp();
            return;
        else
            if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, (math.rad(v105.Offset - v107)));
            else
                workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, (math.rad(v105.Offset)));
            end;
            v107 = v105.Offset;
            return;
        end;
    end));
end;
v7.WhizRoll = function(_, v111) --[[ Line: 448 ]] --[[ Name: WhizRoll ]]
    -- upvalues: v6 (copy), v9 (copy), v8 (copy), l_RunService_0 (copy)
    if v6.Settings.CameraAnimationDisabled then
        return;
    else
        local v112 = v9.new(1, 28, 250, 0, v111 * 60, 0);
        local v113 = v8.new();
        local v114 = 0;
        v113:GiveTask(l_RunService_0.RenderStepped:Connect(function(_) --[[ Line: 431 ]]
            -- upvalues: v112 (copy), v113 (copy), v114 (ref)
            if math.abs(v112.Offset) < 0.005 and v112.Acceleration < 0.005 and v112.Velocity < 0.005 then
                v113:CleanUp();
                return;
            else
                if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, (math.rad(v112.Offset - v114)));
                else
                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, (math.rad(v112.Offset)));
                end;
                v114 = v112.Offset;
                return;
            end;
        end));
        return;
    end;
end;
v7.HeavyLanding = function(_) --[[ Line: 455 ]] --[[ Name: HeavyLanding ]]
    -- upvalues: v6 (copy), v9 (copy), v8 (copy), l_RunService_0 (copy)
    if v6.Settings.CameraAnimationDisabled then
        return;
    else
        local v117 = v9.new(0.4, 29, 100, 0, -125, 0);
        local v118 = v8.new();
        local v119 = 0;
        v118:GiveTask(l_RunService_0.RenderStepped:Connect(function(_) --[[ Line: 431 ]]
            -- upvalues: v117 (copy), v118 (copy), v119 (ref)
            if math.abs(v117.Offset) < 0.005 and v117.Acceleration < 0.005 and v117.Velocity < 0.005 then
                v118:CleanUp();
                return;
            else
                if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, (math.rad(v117.Offset - v119)));
                else
                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * CFrame.Angles(0, 0, (math.rad(v117.Offset)));
                end;
                v119 = v117.Offset;
                return;
            end;
        end));
        return;
    end;
end;
v7.DamageFlinch = function(v121, v122) --[[ Line: 463 ]] --[[ Name: DamageFlinch ]]
    -- upvalues: v6 (copy)
    if v6.Settings.CameraAnimationDisabled then
        return;
    else
        v121.CurDamageFlinchCF = CFrame.Angles(0, 0, -0.1308996938995747 * math.min(v122 / 75 + 0.15, 1));
        return;
    end;
end;
v7.SetFOV = function(v123, v124, v125) --[[ Line: 471 ]] --[[ Name: SetFOV ]]
    -- upvalues: v12 (ref), l_TweenService_0 (copy)
    if v123.FOVLocked then
        warn((("Attempt to change camera FOV while camera FOV is locked.\n%*\n%*"):format(debug.info(1, "sl"), (debug.info(2, "sl")))));
        return 0;
    else
        if v12 then
            v12:Cancel();
        end;
        local v126 = v124 - v123.FOV;
        v123.FOV = v124;
        if v125 then
            v12 = l_TweenService_0:Create(workspace.CurrentCamera, v125, {
                FieldOfView = v123.FOV
            });
            v12:Play();
            return v126;
        else
            if v12 then
                v12:Cancel();
            end;
            v123:ApplyToGameCamera();
            return v126;
        end;
    end;
end;
l_UserInputService_0.LastInputTypeChanged:Connect(function(v127) --[[ Line: 499 ]]
    -- upvalues: v11 (ref)
    if v127 == Enum.UserInputType.Touch or v127 == Enum.UserInputType.Gamepad1 then
        v11 = true;
        return;
    else
        v11 = false;
        return;
    end;
end);
v6:OnSettingChanged("FOV", function(_, v129) --[[ Line: 508 ]] --[[ Name: fovChange ]]
    -- upvalues: v7 (copy)
    v7.BaseFOV = v129;
    v7:ApplyToGameCamera();
end);
v7.BaseFOV = v6.Settings and v6.Settings.FOV or 70;
v7:ApplyToGameCamera();
v6:OnSettingChanged("CameraAnimationDisabled", function(_, v131) --[[ Line: 515 ]]
    -- upvalues: v7 (copy), l_RunService_0 (copy)
    if not v131 then
        if v7.CamBobbingActiveForCharacter and v7.CamBobbingActiveForCharacter.Parent and v7.CamBobbingActiveForCharacter:FindFirstChild("Humanoid") and v7.CamBobbingActiveForCharacter.Humanoid.Health > 0 then
            v7:InitBobbing(v7.CamBobbingActiveForCharacter);
            return;
        end;
    elseif v7.CamBobbingBound then
        v7.CamBobbingBound = false;
        l_RunService_0:UnbindFromRenderStep("CamBobbing");
    end;
end);
v6:OnSettingChanged("AimAssist", function(_, v133) --[[ Line: 528 ]]
    -- upvalues: l_l_UserInputService_0_LastInputType_0 (ref)
    l_l_UserInputService_0_LastInputType_0 = v133;
end);
return v7;