local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserGameSettings_0 = UserSettings():GetService("UserGameSettings");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v6 = require(l_ReplicatedStorage_0.Modules.Lib.Spring);
local v7 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v8 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v9 = {
    WeldAttachments = {}, 
    Enum = {
        Mode = {
            Default = 0, 
            Spectating = 1
        }
    }
};
v9.__index = v9;
v9.AttachWeld = function(v10, v11) --[[ Line: 102 ]] --[[ Name: AttachWeld ]]
    -- upvalues: v9 (copy), l_LocalPlayer_0 (copy)
    v9.WeldAttachments[v10] = v11;
    v10.Part0 = v9.activeViewmodel and v9.activeViewmodel.viewmodelModel:FindFirstChild(v11) or l_LocalPlayer_0.Character:FindFirstChild(v11);
end;
v9.DetachWeld = function(v12) --[[ Line: 108 ]] --[[ Name: DetachWeld ]]
    -- upvalues: v9 (copy)
    v9.WeldAttachments[v12] = nil;
end;
v9.SetScopeTransparency = function(v13, v14) --[[ Line: 112 ]] --[[ Name: SetScopeTransparency ]]
    if v13.ActiveToolHighlight then
        v14 = math.sign(v14);
    end;
    for _, v16 in pairs(v13.ScopeTransparencyInstances) do
        v16.part.Transparency = math.lerp(v16.ogt, 1, v14);
    end;
end;
v9.Destroy = function(v17) --[[ Line: 122 ]] --[[ Name: Destroy ]]
    -- upvalues: l_RunService_0 (copy), v9 (copy)
    l_RunService_0:UnbindFromRenderStep("Viewmodel");
    v17.Maid:CleanUp();
    v17.viewmodelModel:Destroy();
    v17:SetScopeTransparency(0);
    table.clear(v17.ScopeTransparencyInstances);
    v9.activeViewmodel = nil;
end;
v9._Setup = function(v18) --[[ Line: 132 ]] --[[ Name: _Setup ]]
    -- upvalues: l_UserGameSettings_0 (copy), v6 (copy), l_UserInputService_0 (copy), v9 (copy), l_LocalPlayer_0 (copy)
    if v18.Character then
        local l_FirstChild_0 = v18.Character:FindFirstChild("Body Colors");
        local l_Shirt_0 = v18.Character:FindFirstChild("Shirt");
        if l_FirstChild_0 then
            l_FirstChild_0 = l_FirstChild_0:Clone();
            l_FirstChild_0.Parent = v18.viewmodelModel;
        end;
        if l_Shirt_0 then
            l_Shirt_0 = l_Shirt_0:Clone();
            l_Shirt_0.Parent = v18.viewmodelModel;
        end;
        do
            local l_l_FirstChild_0_0, l_l_Shirt_0_0 = l_FirstChild_0, l_Shirt_0;
            if not l_l_FirstChild_0_0 or not l_l_Shirt_0_0 then
                local v23 = nil;
                do
                    local l_v23_0 = v23;
                    l_v23_0 = v18.Character.ChildAdded:Connect(function(v25) --[[ Line: 148 ]]
                        -- upvalues: l_l_FirstChild_0_0 (ref), v18 (copy), l_l_Shirt_0_0 (ref), l_v23_0 (ref)
                        if v25:IsA("BodyColors") then
                            if not l_l_FirstChild_0_0 then
                                l_l_FirstChild_0_0 = v25:Clone();
                                l_l_FirstChild_0_0.Parent = v18.viewmodelModel;
                            end;
                        elseif v25:IsA("Shirt") and not l_l_Shirt_0_0 then
                            l_l_Shirt_0_0 = v25:Clone();
                            l_l_Shirt_0_0.Parent = v18.viewmodelModel;
                        end;
                        if l_l_FirstChild_0_0 and l_l_Shirt_0_0 then
                            l_v23_0:Disconnect();
                        end;
                    end);
                    task.delay(6, function() --[[ Line: 166 ]]
                        -- upvalues: l_v23_0 (ref)
                        l_v23_0:Disconnect();
                    end);
                end;
            end;
        end;
    else
        warn("Viewmodel::Viewmodel:_Setup() called without a character!");
    end;
    v18.BobbingEnabled = true;
    v18.BobbingAlpha = 1;
    v18.Thumbstick2Position = Vector2.zero;
    v18.UserMouseSens = l_UserGameSettings_0.MouseSensitivity;
    v18.Springs = {
        SwayX = v6.new(0.5, 21.5, 90, 0, 0, 0), 
        SwayY = v6.new(0.5, 21.54, 90, 0, 0, 0), 
        JumpSpring = v6.new(2.4, 10, 100, 0, 0, 0), 
        JumpSpringPositional = v6.new(2, 10, 100, 0, 0, 0), 
        LandSpring = v6.new(1.5, 10, 65, 0, 0, 0)
    };
    local v26 = 0;
    local function v33() --[[ Line: 191 ]] --[[ Name: updateGhost ]]
        -- upvalues: v18 (copy)
        if v18.Character.Humanoid:GetAttribute("Ghost") == true then
            for _, v28 in v18.viewmodelModel:GetChildren() do
                if v28:IsA("BasePart") and v28.Transparency ~= 1 and v18.viewmodelModel.Humanoid:GetLimb(v28) ~= Enum.Limb.Unknown then
                    v28.BrickColor = BrickColor.new("Ghost grey");
                    v28.Transparency = 0.5;
                end;
            end;
            return;
        else
            local v29 = v18.viewmodelModel:FindFirstChildOfClass("BodyColors") or Instance.new("BodyColors");
            for _, v31 in v18.viewmodelModel:GetChildren() do
                if v31:IsA("BasePart") and v31.Transparency ~= 1 then
                    local l_Limb_0 = v18.viewmodelModel.Humanoid:GetLimb(v31);
                    if l_Limb_0 ~= Enum.Limb.Unknown then
                        v31.Color = v29[("%*Color3"):format(l_Limb_0.Name)];
                        v31.Transparency = 0;
                    end;
                end;
            end;
            return;
        end;
    end;
    local function v35() --[[ Line: 214 ]] --[[ Name: spring_jumped ]]
        -- upvalues: v26 (ref), v18 (copy)
        v26 = v26 + 1;
        local l_v26_0 = v26;
        v18.Springs.JumpSpring:AddVelocity(-150);
        v18.Springs.JumpSpring:SetGoal(5);
        v18.Springs.JumpSpringPositional:AddVelocity(-2);
        task.delay(3, function() --[[ Line: 222 ]]
            -- upvalues: l_v26_0 (copy), v26 (ref), v18 (ref)
            if l_v26_0 ~= v26 then
                return;
            else
                v18.Springs.JumpSpring:SetGoal(0);
                return;
            end;
        end);
    end;
    local function _() --[[ Line: 227 ]] --[[ Name: spring_landed ]]
        -- upvalues: v26 (ref), v18 (copy)
        v26 = v26 + 1;
        v18.Springs.JumpSpring:SetGoal(0);
        v18.Springs.LandSpring:AddVelocity(-140);
        v18.Springs.JumpSpringPositional:AddVelocity(-1.5);
    end;
    v33();
    if v18.Mode == v18.Enum.Mode.Spectating then
        local v37 = false;
        do
            local l_v37_0 = v37;
            v18.Maid:GiveTask(v18.Character.Humanoid:GetPropertyChangedSignal("FloorMaterial"):Connect(function() --[[ Line: 240 ]]
                -- upvalues: v18 (copy), l_v37_0 (ref), v35 (copy), v26 (ref)
                if v18.Character.Humanoid.FloorMaterial == Enum.Material.Air then
                    if l_v37_0 then
                        return;
                    else
                        l_v37_0 = true;
                        v35();
                        return;
                    end;
                elseif not l_v37_0 then
                    return;
                else
                    l_v37_0 = false;
                    v26 = v26 + 1;
                    v18.Springs.JumpSpring:SetGoal(0);
                    v18.Springs.LandSpring:AddVelocity(-140);
                    v18.Springs.JumpSpringPositional:AddVelocity(-1.5);
                    return;
                end;
            end));
        end;
    else
        v18.Maid:GiveTask(v18.Character.Humanoid.StateChanged:Connect(function(_, v40) --[[ Line: 262 ]]
            -- upvalues: v35 (copy), v26 (ref), v18 (copy)
            if v40 == Enum.HumanoidStateType.Jumping then
                v35();
                return;
            else
                if v40 == Enum.HumanoidStateType.Landed then
                    v26 = v26 + 1;
                    v18.Springs.JumpSpring:SetGoal(0);
                    v18.Springs.LandSpring:AddVelocity(-140);
                    v18.Springs.JumpSpringPositional:AddVelocity(-1.5);
                end;
                return;
            end;
        end));
    end;
    v18.Maid:GiveTask(v18.Character.Humanoid:GetAttributeChangedSignal("Ghost"):Connect(v33));
    v18.Maid:GiveTask(l_UserInputService_0.InputChanged:Connect(function(v41) --[[ Line: 273 ]]
        -- upvalues: v18 (copy)
        if v41.KeyCode == Enum.KeyCode.Thumbstick2 then
            v18.Thumbstick2Position = Vector2.new(v41.Position.X, -v41.Position.Y);
        end;
    end));
    v18.Maid:GiveTask(l_UserGameSettings_0:GetPropertyChangedSignal("MouseSensitivity"):Connect(function() --[[ Line: 279 ]]
        -- upvalues: v18 (copy), l_UserGameSettings_0 (ref)
        v18.UserMouseSens = l_UserGameSettings_0.MouseSensitivity;
    end));
    for v42, v43 in pairs(v9.WeldAttachments) do
        v42.Part0 = v18.viewmodelModel:FindFirstChild(v43) or l_LocalPlayer_0.Character:FindFirstChild(v43);
    end;
    v18:Bind();
end;
v9.Aim = function(v44, v45) --[[ Line: 290 ]] --[[ Name: Aim ]]
    if v45 and not v44.Aiming then
        v44.Springs.JumpSpring:SetGoal(0);
        v44.ShouldAim = true;
        return;
    else
        if not v45 then
            v44.Aiming = false;
        end;
        return;
    end;
end;
v9.GetCurrentAimOffset = function(v46) --[[ Line: 299 ]] --[[ Name: GetCurrentAimOffset ]]
    if not v46.Tool then
        return CFrame.identity;
    else
        return (v46.viewmodelModel.PrimaryPart.CFrame * v46.offset:Inverse()):ToObjectSpace(v46.Tool.AimPart.CFrame):Inverse();
    end;
end;
v9.GetCurrentSwayPivotOffset = function(v47) --[[ Line: 307 ]] --[[ Name: GetCurrentSwayPivotOffset ]]
    return v47.viewmodelModel.HumanoidRootPart.CFrame:ToObjectSpace(v47.Tool and v47.Tool.BarrelPart.CFrame or workspace.CurrentCamera.CFrame * CFrame.new(0, -1.25, -5));
end;
v9.Bind = function(v48) --[[ Line: 311 ]] --[[ Name: Bind ]]
    -- upvalues: l_RunService_0 (copy), l_TweenService_0 (copy), v8 (copy), l_UserInputService_0 (copy)
    local l_Character_0 = v48.Character;
    local v50 = l_Character_0:WaitForChild("Humanoid", 8);
    local v51 = l_Character_0:WaitForChild("HumanoidRootPart", 8);
    local l_CurrentCamera_0 = workspace.CurrentCamera;
    local v53 = v48.Mode == v48.Enum.Mode.Spectating;
    local v54 = l_Character_0:WaitForChild("Torso", 8);
    local v55 = l_Character_0:WaitForChild("FakeHead", 8);
    local v56 = l_Character_0.Torso:WaitForChild("Right Shoulder", 8);
    local v57 = l_Character_0.Torso:WaitForChild("Left Shoulder", 8);
    local v58 = v51:WaitForChild("RootJoint", 8);
    local v59 = v48.viewmodelModel.Torso["Right Shoulder"];
    local v60 = v48.viewmodelModel.Torso["Left Shoulder"];
    local l_RootJoint_0 = v48.viewmodelModel.HumanoidRootPart.RootJoint;
    v48.viewmodelModel["Left Arm"].CastShadow = false;
    v48.viewmodelModel["Right Arm"].CastShadow = false;
    local l_identity_0 = CFrame.identity;
    local l_identity_1 = CFrame.identity;
    local l_identity_2 = CFrame.identity;
    local v65 = 0;
    local l_identity_3 = CFrame.identity;
    local l_identity_4 = CFrame.identity;
    local v68 = -1;
    local v69 = 0;
    local v70 = true;
    local v71 = v55.CFrame:ToObjectSpace(v54.CFrame):Inverse();
    local l_CFrame_0 = l_CurrentCamera_0.CFrame;
    l_RunService_0:BindToRenderStep("Viewmodel", 201, function(v73) --[[ Line: 346 ]]
        -- upvalues: v65 (ref), v48 (copy), l_identity_4 (ref), l_identity_3 (ref), v68 (ref), v59 (copy), v56 (copy), v60 (copy), v57 (copy), l_RootJoint_0 (copy), v58 (copy), l_TweenService_0 (ref), v69 (ref), v8 (ref), v70 (ref), v50 (copy), l_identity_2 (ref), v53 (copy), l_UserInputService_0 (ref), l_CurrentCamera_0 (copy), l_CFrame_0 (ref), l_identity_0 (ref), v51 (copy), l_identity_1 (ref), v55 (copy), v54 (copy), v71 (ref)
        v65 = v65 + v73;
        if v48.ShouldAim then
            l_identity_4 = l_identity_3;
            v68 = v65;
            v48.Aiming = true;
            v48.ShouldAim = false;
        end;
        v59.Transform = v56.Transform;
        v60.Transform = v57.Transform;
        l_RootJoint_0.Transform = v48.AnimationsUseTorso and v58.Transform or CFrame.identity;
        if v48.Aiming then
            if v48.AimInConfig then
                local v74 = (v65 - v68) / v48.AimInConfig.Time;
                v74 = if v74 < 1 then l_TweenService_0:GetValue(v74, table.unpack(v48.AimInConfig.Easing)) else 1;
                v69 = v74;
                l_identity_3 = l_identity_4:Lerp(v48.AimOffset, v74);
            else
                v69 = math.lerp(v69, 1, v73 * 15);
                l_identity_3 = l_identity_3:Lerp(v48.AimOffset, v69);
            end;
        else
            v69 = math.lerp(v69, 0, v73 * 15);
            l_identity_3 = l_identity_3:Lerp(CFrame.identity, v73 * 15);
        end;
        if v69 > 0.1 and v8.Settings.AimVMFadesOut then
            v70 = false;
            v48:SetScopeTransparency(v69);
        else
            if not v70 then
                v48:SetScopeTransparency(0);
            end;
            v70 = true;
        end;
        if v50:GetAttribute("Sliding") then
            l_identity_2 = l_identity_2:Lerp(CFrame.new(0, -0.3, 0) * CFrame.Angles(0, 0, 0.4363323129985824), v73 * 9);
        elseif v50:GetAttribute("Crouching") then
            l_identity_2 = l_identity_2:Lerp(CFrame.new(0, -0.3, 0) * CFrame.Angles(0, 0, 0.2617993877991494), v73 * 4.2);
        else
            l_identity_2 = l_identity_2:Lerp(CFrame.identity, v73 * 6);
        end;
        local v75 = nil;
        if not v53 then
            v75 = l_UserInputService_0:GetMouseDelta() + v48.Thumbstick2Position * v48.UserMouseSens * 7.3;
            if not l_UserInputService_0.MouseEnabled then
                v75 = v75 * 0.1;
            end;
            v75 = Vector2.new(math.rad((math.min(v75.X / 15, 0.6))), (math.rad((math.min(v75.Y / 15, 0.6)))));
        else
            local v76 = l_CurrentCamera_0.CFrame:VectorToObjectSpace(l_CFrame_0.LookVector);
            v75 = Vector2.new(math.rad((math.min(-v76.X * 6, 0.6))), (math.rad((math.min(-v76.Y * 6, 0.6)))));
        end;
        v48.Springs.SwayX:AddOffset(v75.X * (1 - math.min(math.abs(v48.Springs.SwayX.Offset) / 0.05, 1)));
        v48.Springs.SwayY:AddOffset(v75.Y * (1 - math.min(math.abs(v48.Springs.SwayY.Offset) / 0.05, 1)));
        l_identity_0 = v48.SwayPivotOffset * CFrame.new(-v48.Springs.SwayX.Offset * 5, -v48.Springs.SwayY.Offset * 5, 0) * CFrame.Angles(0, -v48.Springs.SwayX.Offset, 0) * CFrame.Angles(-v48.Springs.SwayY.Offset, 0, 0);
        l_identity_0 = l_identity_0 * CFrame.new(l_identity_0.Position):Inverse();
        if v50.MoveDirection.Magnitude > 0.1 and (v53 or v51.AssemblyLinearVelocity.Magnitude > 1) and v50.WalkSpeed > 0 and not v48.Aiming then
            local v77 = true;
            local v78 = nil;
            if v53 then
                v78 = 18;
                local v79 = v50:GetAttribute("Sprinting") and true or false;
                local v80 = v50:GetAttribute("Crouching") and true or false;
                if v79 then
                    v78 = v78 + 9;
                    v77 = v50:GetAttribute("Inspecting") and true or false;
                elseif v80 then
                    v78 = v78 - 5;
                end;
            else
                v78 = v50.WalkSpeed;
            end;
            if v77 then
                local v81 = v78 / 20;
                local v82 = math.cos(v65 * 9 * v81) * 0.1;
                local v83 = math.sin(v65 * 18 * v81) * 0.1;
                local v84 = -math.cos(v65 * 18 * v81) * 0.025;
                local v85 = -v50.MoveDirection:Dot(l_CurrentCamera_0.CFrame.RightVector);
                l_identity_1 = l_identity_1:Lerp(CFrame.new(v82, v83, 0) * CFrame.Angles(v84, 0, 0.08726646259971647 * v85), v73 * 9);
            else
                l_identity_1 = l_identity_1:Lerp(CFrame.identity, v73 * 4.2);
            end;
        else
            l_identity_1 = l_identity_1:Lerp(CFrame.identity, v73 * 4.2);
        end;
        v48.BobbingAlpha = math.lerp(v48.BobbingAlpha, v48.BobbingEnabled and 1 or 0, v73 * 15);
        l_identity_1 = l_identity_1:Lerp(CFrame.identity, 1 - v48.BobbingAlpha);
        local v86 = CFrame.Angles(math.rad(v48.Springs.JumpSpring.Offset), 0, 0) * CFrame.new(0, v48.Springs.JumpSpringPositional.Offset, 0) * CFrame.Angles(math.rad(v48.Springs.LandSpring.Offset), 0, 0);
        local v87 = v55.CFrame:ToObjectSpace(v54.CFrame):Inverse();
        local v88 = if not v8.Settings.CameraAnimationDisabled then l_CurrentCamera_0.CFrame * v87.Rotation:Inverse() else l_CurrentCamera_0.CFrame;
        if not v8.Settings.CameraAnimationDisabled and not v48.Aiming then
            if v53 then
                l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v87.Rotation;
            else
                l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v87 * v71:Inverse();
            end;
        end;
        v48.viewmodelModel:PivotTo(v88 * l_identity_3 * v48.offset * l_identity_1:Lerp(CFrame.identity, v69) * l_identity_0:Lerp(CFrame.identity, v69) * l_identity_2:Lerp(CFrame.identity, v69) * v86);
        v71 = v87;
        l_CFrame_0 = l_CurrentCamera_0.CFrame;
    end);
end;
v9.SetBobbingEnabled = function(v89, v90) --[[ Line: 492 ]] --[[ Name: SetBobbingEnabled ]]
    v89.BobbingEnabled = v90;
end;
v9.new = function(v91) --[[ Line: 497 ]] --[[ Name: new ]]
    -- upvalues: v9 (copy), l_ReplicatedStorage_0 (copy), v7 (copy), l_LocalPlayer_0 (copy)
    local v92 = setmetatable({}, v9);
    if v9.activeViewmodel then
        v9.activeViewmodel:Destroy();
    end;
    local v93 = l_ReplicatedStorage_0.Assets.Essential.Viewmodel:Clone();
    v93.Parent = workspace.CurrentCamera;
    v92.Tool = v91.Tool;
    v92.viewmodelModel = v93;
    v92.offset = CFrame.new(0, -1.25, 0);
    if v91.StaticOffsetAddition then
        v92.offset = v92.offset * v91.StaticOffsetAddition;
    end;
    v92.Maid = v7.new();
    v92.Mode = v91.Mode or v9.Enum.Mode.Default;
    v92.AimInConfig = v91.AimInConfig;
    v92.AimOffset = v91.AimOffset or CFrame.identity;
    v92.SwayPivotOffset = v91.SwayPivotOffset or CFrame.identity;
    v92.Character = v91.Character or l_LocalPlayer_0.Character;
    v92.AnimationsUseTorso = v91.AnimationsUseTorso;
    v92.ScopeTransparencyInstances = {};
    if v92.Tool then
        local l_Gun_0 = v92.Tool:FindFirstChild("Gun");
        if l_Gun_0 then
            local l_Scope_0 = l_Gun_0.Object.FirstPerson:FindFirstChild("Scope");
            if l_Scope_0 and l_Scope_0:IsA("BasePart") then
                table.insert(v92.ScopeTransparencyInstances, {
                    ogt = l_Scope_0.Transparency, 
                    part = l_Scope_0
                });
            end;
            local v96 = l_Gun_0:QueryDescendants("#Object > #FirstPerson > Highlight");
            if v96 and v96[1] then
                v96 = v96[1];
                v92.ActiveToolHighlight = true;
            end;
        end;
    end;
    v9.activeViewmodel = v92;
    v92:_Setup();
    return v92;
end;
return v9;