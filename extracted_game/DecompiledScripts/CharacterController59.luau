local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_StarterPlayer_0 = game:GetService("StarterPlayer");
local _ = game:GetService("SoundService");
local l_Players_0 = game:GetService("Players");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_InputMap_0 = require(l_ReplicatedStorage_0.Modules:WaitForChild("Configs"):WaitForChild("Settings"):WaitForChild("InputMap"));
local l_WalkspeedHandler_0 = require(script:WaitForChild("WalkspeedHandler"));
local l_CameraController_0 = require(l_ReplicatedStorage_0.Modules.Controllers:WaitForChild("CameraController"));
local v12 = require(l_ReplicatedStorage_0.Modules.Controllers.CrosshairController);
local _ = require(l_ReplicatedStorage_0.Modules.Shared.Buffer);
local v14 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v15 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local l_UIController_0 = require(l_ReplicatedStorage_0.Modules.Controllers:WaitForChild("UIController"));
local v17 = require(l_ReplicatedStorage_0.Modules.Controllers.SpectateController);
local v18 = require(l_ReplicatedStorage_0.Modules.Lib.Gizmo);
local l_PlayerModule_0 = require(l_LocalPlayer_0.PlayerScripts:WaitForChild("PlayerModule"));
local l_Effects_0 = require(l_ReplicatedStorage_0.Modules.Controllers:WaitForChild("Effects"));
local v21 = require(l_ReplicatedStorage_0.Modules.Controllers.Effects.KillEffectsConfig);
local v22 = require(l_ReplicatedStorage_0.Modules.Misc.GlassBreak);
local v23 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local _ = require(l_ReplicatedStorage_0.Modules.Shared.NetworkShared);
local v25 = require(l_ReplicatedStorage_0.Modules.Controllers.ToolController);
local v26 = require(l_ReplicatedStorage_0.Modules.Controllers.AbilityController);
local v27 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v28 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local l_ClEditingMobileHUD_0 = l_ReplicatedStorage_0.Variables.Client.ClEditingMobileHUD;
local l_LocalPlayer_1 = game:GetService("Players").LocalPlayer;
local l_CharacterStateReplication_0 = l_ReplicatedStorage_0.Remotes:WaitForChild("Character"):WaitForChild("CharacterStateReplication");
local l_Aiming_0 = l_CharacterStateReplication_0:WaitForChild("Aiming");
local l_Sliding_0 = l_CharacterStateReplication_0:WaitForChild("Sliding");
local l_Sprinting_0 = l_CharacterStateReplication_0:WaitForChild("Sprinting");
local l_Crouching_0 = l_CharacterStateReplication_0:WaitForChild("Crouching");
local function v39(v36, v37) --[[ Line: 100 ]] --[[ Name: MobileControls_SetButtonEnabled ]]
    local v38 = v37 and Color3.fromRGB(160, 255, 160) or Color3.fromRGB(255, 255, 255);
    v36.Icon.ImageColor3 = v38;
end;
local function v41(v40, ...) --[[ Line: 106 ]] --[[ Name: SendCharacterStateReplicationRemote ]]
    -- upvalues: v27 (copy)
    if not v27.Cache.InMatch then
        return;
    else
        v40:FireServer(...);
        return;
    end;
end;
local v42 = {};
v42.__index = v42;
v42.new = function(v43) --[[ Line: 117 ]] --[[ Name: new ]]
    -- upvalues: v42 (copy), v14 (copy), l_PlayerModule_0 (copy), v27 (copy), l_LocalPlayer_1 (copy), l_UIController_0 (copy), l_CameraController_0 (copy)
    if v42.CurrentCharacterActive then
        v42.CurrentCharacterActive:Cleanup();
    end;
    local v44 = setmetatable({}, v42);
    v44.Character = v43;
    v44.Dead = false;
    v44.Crouching = false;
    v44.Sprinting = false;
    v44.MovingSprinting = false;
    v44.Sliding = false;
    v44.SprintRequested = false;
    v44.SlideBtnDown = false;
    v44.LastSlide = -1;
    v44.CrouchEnableRequestCnt = 0;
    v44.SlideInitiatedOn = 0;
    v44.Maid = v14.new();
    v44.Controls = l_PlayerModule_0:GetControls();
    v44.Character:WaitForChild("Humanoid");
    v44.Character:WaitForChild("HumanoidRootPart");
    v44.SlideBreakAnim = v44.Character.Humanoid.Animator:LoadAnimation(script.Animations.SlideBreakGlass);
    workspace.CurrentCamera.CameraSubject = v44.Character.Humanoid;
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
    if not v27.Cache.InMatch then
        l_LocalPlayer_1.CameraMode = Enum.CameraMode.Classic;
        l_UIController_0:SetStatsGuyAppearanceAsync();
    else
        l_LocalPlayer_1.CameraMode = Enum.CameraMode.LockFirstPerson;
        l_CameraController_0:InitBobbing(v44.Character);
    end;
    v42.CurrentCharacterActive = v44;
    l_CameraController_0:LockFOV(false);
    l_CameraController_0:SetFOV(0);
    return v44;
end;
v42.CheckCanUncrouch = function(v45, v46) --[[ Line: 163 ]] --[[ Name: CheckCanUncrouch ]]
    if not v45.Character or v45.Dead then
        return false;
    else
        if not v46 then
            v46 = RaycastParams.new();
            v46.FilterDescendantsInstances = {
                v45.Character, 
                workspace.Debris
            };
            v46.FilterType = Enum.RaycastFilterType.Exclude;
            v46.CollisionGroup = "Players";
        end;
        return workspace:Raycast(v45.Character.HumanoidRootPart.CFrame.Position, Vector3.yAxis * 5, v46) == nil;
    end;
end;
v42.Crouch = function(v47, v48) --[[ Line: 178 ]] --[[ Name: Crouch ]]
    -- upvalues: v39 (copy), l_UIController_0 (copy), l_RunService_0 (copy), v23 (copy), v41 (copy), l_Crouching_0 (copy), l_WalkspeedHandler_0 (copy), l_TweenService_0 (copy)
    if v47.Dead then
        return;
    else
        if v48 == true or not v47.Crouching then
            v47.CrouchEnableRequestCnt = v47.CrouchEnableRequestCnt + 1;
        end;
        if v48 ~= nil then
            if v47.Crouching == v48 then
                return;
            else
                v47.Crouching = v48;
            end;
        else
            if v47.Sliding then
                v47:Slide(false);
            end;
            if not v47.Crouching and v47.CrouchingCantGetUp then
                return;
            else
                v47.Crouching = not v47.Crouching;
            end;
        end;
        v39(l_UIController_0.MobileControls.Movement.Crouch, v47.Crouching);
        if not v47.Crouching then
            local v49 = RaycastParams.new();
            v49.FilterDescendantsInstances = {
                v47.Character, 
                workspace.Debris
            };
            v49.FilterType = Enum.RaycastFilterType.Exclude;
            v49.CollisionGroup = "Players";
            local v50 = v47:CheckCanUncrouch(v49);
            if not v50 then
                local l_CrouchEnableRequestCnt_0 = v47.CrouchEnableRequestCnt;
                v47.Crouching = true;
                while not v50 and v47.Crouching and l_CrouchEnableRequestCnt_0 == v47.CrouchEnableRequestCnt do
                    v47.CrouchingCantGetUp = true;
                    v50 = v47:CheckCanUncrouch(v49);
                    l_RunService_0.Heartbeat:Wait();
                end;
                v47.CrouchingCantGetUp = false;
                if not v47.Crouching or not v50 or l_CrouchEnableRequestCnt_0 ~= v47.CrouchEnableRequestCnt then
                    return;
                else
                    v47.Crouching = false;
                end;
            end;
            if v23.Settings.AutoSprint then

            end;
        end;
        v41(l_Crouching_0, v48);
        l_WalkspeedHandler_0:ChangeWS(v47.Crouching and -5 or 5);
        v47.Character.Humanoid:SetAttribute("Crouching", v47.Crouching);
        l_TweenService_0:Create(v47.Character.Humanoid, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
            HipHeight = v47.Crouching and -1.35 or 0
        }):Play();
        return;
    end;
end;
local function v56(v52) --[[ Line: 236 ]] --[[ Name: createCollisionPart ]]
    local l_HumanoidRootPart_0 = v52.HumanoidRootPart;
    local l_Part_0 = Instance.new("Part");
    l_Part_0.Size = Vector3.one * 0.4;
    l_Part_0.Shape = Enum.PartType.Ball;
    l_Part_0.CollisionGroup = "Players";
    l_Part_0.Name = "SlideCollisionPart";
    l_Part_0.Transparency = 1;
    local l_Weld_0 = Instance.new("Weld");
    l_Weld_0.C0 = CFrame.new(0, -0.5, 0);
    l_Weld_0.Part0 = l_HumanoidRootPart_0;
    l_Weld_0.Part1 = l_Part_0;
    l_Weld_0.Parent = l_Part_0;
    l_Part_0.Parent = l_HumanoidRootPart_0;
    return l_Part_0;
end;
v42.Slide = function(v57, v58) --[[ Line: 257 ]] --[[ Name: Slide ]]
    -- upvalues: v41 (copy), l_Sliding_0 (copy), l_CameraController_0 (copy), l_UserInputService_0 (copy), l_TweenService_0 (copy), v14 (copy), v56 (copy), v22 (copy), l_ReplicatedStorage_0 (copy), l_RunService_0 (copy), v23 (copy)
    if v58 == v57.Sliding then
        return;
    elseif v58 and os.clock() - v57.LastSlide < 0.2 then
        return;
    elseif v57.Dead or not v57.Character or not v57.Character:FindFirstChild("Humanoid") or not v57.Character:FindFirstChild("HumanoidRootPart") then
        return;
    else
        if v58 then
            local l_State_0 = v57.Character.Humanoid:GetState();
            if l_State_0 ~= Enum.HumanoidStateType.Running and l_State_0 ~= Enum.HumanoidStateType.Landed then
                v57.SlideInitiatedOn = os.clock();
                return;
            elseif v57.Character.Humanoid.MoveDirection.Magnitude < 0.5 or v57.Character.Humanoid.WalkSpeed < 3 then
                return;
            end;
        end;
        v41(l_Sliding_0, v58);
        v57.Sliding = v58;
        v57.Character.Humanoid:SetAttribute("Sliding", v57.Sliding);
        if v57.Sliding then
            v57:Sprint(false);
            l_CameraController_0:ChangeFOV(20, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            local v60 = nil;
            v60 = l_UserInputService_0.JumpRequest:Connect(function() --[[ Line: 290 ]]
                -- upvalues: v60 (ref), v57 (copy)
                v60:Disconnect();
                v57:Slide(false);
            end);
            local v61 = RaycastParams.new();
            v61.FilterDescendantsInstances = {
                v57.Character, 
                workspace.CurrentCamera
            };
            v61.CollisionGroup = "Players";
            v61.FilterType = Enum.RaycastFilterType.Exclude;
            local l_CFrame_0 = v57.Character.HumanoidRootPart.CFrame;
            if workspace:Raycast(l_CFrame_0.Position - Vector3.new(0, 1.5, 0), l_CFrame_0.LookVector * 3, v61) then
                v57:Slide(false);
                v60:Disconnect();
                return;
            else
                v57.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false);
                v57.Character.Humanoid.AutoRotate = false;
                l_TweenService_0:Create(v57.Character.Humanoid, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    HipHeight = -1.9
                }):Play();
                v57.Character.Torso.CollisionGroup = "_NOTHING";
                v57.Character["Left Arm"].CollisionGroup = "_NOTHING";
                v57.Character["Right Arm"].CollisionGroup = "_NOTHING";
                v57.Character["Left Leg"].CollisionGroup = "_NOTHING";
                v57.Character["Right Arm"].CollisionGroup = "_NOTHING";
                local l_Attachment_0 = Instance.new("Attachment");
                local l_LinearVelocity_0 = Instance.new("LinearVelocity");
                local l_AlignOrientation_0 = Instance.new("AlignOrientation");
                local l_AssemblyMass_0 = v57.Character.HumanoidRootPart.AssemblyMass;
                local l_AssemblyLinearVelocity_0 = v57.Character.HumanoidRootPart.AssemblyLinearVelocity;
                local v68 = Vector3.new(l_AssemblyLinearVelocity_0.X, math.max(l_AssemblyLinearVelocity_0.Y, -2), l_AssemblyLinearVelocity_0.Z);
                local l_Unit_0 = v68.Unit;
                local v70 = v68.Magnitude * (math.clamp(os.clock() - v57.LastSlide, 0, 1) * 1.8);
                local v71 = v14.new();
                v71:GiveTask((v56(v57.Character)));
                l_LinearVelocity_0.Attachment0 = l_Attachment_0;
                l_LinearVelocity_0.RelativeTo = Enum.ActuatorRelativeTo.World;
                l_LinearVelocity_0.MaxForce = math.huge;
                l_LinearVelocity_0.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector;
                l_LinearVelocity_0.ForceLimitsEnabled = true;
                l_LinearVelocity_0.ForceLimitMode = Enum.ForceLimitMode.PerAxis;
                l_LinearVelocity_0.MaxAxesForce = Vector3.new(100000 * l_AssemblyMass_0, l_AssemblyMass_0, 100000 * l_AssemblyMass_0);
                l_LinearVelocity_0.VectorVelocity = l_Unit_0;
                l_LinearVelocity_0.Visible = true;
                l_AlignOrientation_0.Attachment0 = l_Attachment_0;
                l_AlignOrientation_0.Mode = Enum.OrientationAlignmentMode.OneAttachment;
                l_AlignOrientation_0.MaxTorque = 100000;
                l_AlignOrientation_0.Responsiveness = 90;
                l_AlignOrientation_0.MaxAngularVelocity = 100000;
                v71:GiveTask(l_Attachment_0);
                v71:GiveTask(v60);
                l_Attachment_0.Name = "SlideMoverAttachment";
                l_Attachment_0.Parent = v57.Character.HumanoidRootPart;
                l_LinearVelocity_0.Parent = l_Attachment_0;
                l_AlignOrientation_0.Parent = l_Attachment_0;
                local l_Rotation_0 = v57.Character.HumanoidRootPart.CFrame.Rotation;
                local v73 = math.clamp(os.clock() - v57.LastSlide, 0.3, 1) * 1;
                v57.LastSlide = os.clock();
                local function v75(v74) --[[ Line: 369 ]] --[[ Name: slideBreakGlass ]]
                    -- upvalues: v57 (copy), v22 (ref), l_CFrame_0 (copy), l_ReplicatedStorage_0 (ref)
                    if not v74.Instance:GetAttribute("broken") then
                        v57.SlideBreakAnim:Play(0);
                        v22:BreakGlass(v74.Instance, v74.Position, l_CFrame_0.LookVector);
                        l_ReplicatedStorage_0.Remotes.Character.SlideIntoGlass:FireServer(v74.Instance.Name, v22:GlassReplicate_NewId({
                            v74.Instance
                        }), v74.Position, l_CFrame_0.LookVector);
                    end;
                end;
                local l_Character_0 = v57.Character;
                local v77 = 0;
                while v57.Sliding and not v57.Dead and v73 > 0.5 and v57.Character and v57.Character:FindFirstChild("HumanoidRootPart") do
                    local l_CFrame_1 = v57.Character.HumanoidRootPart.CFrame;
                    local v79 = workspace:Raycast(l_CFrame_1.Position, Vector3.new(0, -6, 0), v61);
                    if v79 then
                        local v80 = workspace:Raycast(l_CFrame_1.Position, -l_CFrame_1.RightVector:Cross((Vector3.new(0, 1, 0))) * 3, v61);
                        if v80 then
                            if v80.Instance:HasTag("Glass") then
                                v75(v80);
                            else
                                break;
                            end;
                        else
                            local v81 = workspace:Raycast(l_CFrame_1.Position, -l_CFrame_1.RightVector:Cross((Vector3.new(0, 1, 0))) * 6, v61);
                            if v81 and v81.Instance:HasTag("Glass") then
                                v75(v81);
                            end;
                        end;
                        local v82 = v79.Normal:Cross(l_Rotation_0.RightVector) * v70;
                        l_AlignOrientation_0.CFrame = CFrame.fromMatrix(Vector3.zero, l_CFrame_1.RightVector, v79.Normal, -l_CFrame_1.LookVector);
                        local v83 = Vector3.new(0, 1, 0):Dot(v79.Normal);
                        if v83 < 0.95 then
                            v73 = v73 + math.min(v77 * 2.5 * (1 - v83), 5);
                        else
                            v73 = v73 - v77 * 0.75;
                        end;
                        l_LinearVelocity_0.VectorVelocity = v82 * v73;
                        v77 = l_RunService_0.PreSimulation:Wait();
                    else
                        break;
                    end;
                end;
                v57:Slide(false);
                v57.Sliding = false;
                v71:CleanUp();
                if v60 and v60.Connected then
                    v60:Disconnect();
                end;
                if v57.Character and v57.Character == l_Character_0 and v57.Character:FindFirstChild("Torso") then
                    v57.Character.Torso.CollisionGroup = "Players";
                    v57.Character["Left Arm"].CollisionGroup = "Players";
                    v57.Character["Right Arm"].CollisionGroup = "Players";
                    v57.Character["Left Leg"].CollisionGroup = "Players";
                    v57.Character["Right Arm"].CollisionGroup = "Players";
                    v57.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
                    v57.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, true);
                    v57.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true);
                    v57.Character.Humanoid.AutoRotate = true;
                    l_TweenService_0:Create(v57.Character.Humanoid, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        HipHeight = v57.Crouching and -1.35 or 0
                    }):Play();
                    if not v57.Crouching and not v57:CheckCanUncrouch() then
                        v57:Crouch(true);
                        task.spawn(function() --[[ Line: 454 ]]
                            -- upvalues: v57 (copy)
                            v57:Crouch(false);
                        end);
                        v57.Character.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
                    elseif v57.Controls:GetIsJumping() then
                        v57.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
                    else
                        v57.Character.Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
                    end;
                    v57.Character.Humanoid:SetAttribute("Sliding", false);
                end;
                return;
            end;
        else
            l_CameraController_0:ChangeFOV(-20, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            if v57.Character.Humanoid:GetAttribute("Aiming") then
                v57:Sprint(false);
                return;
            else
                if (v57.SprintRequested or v23.Settings.AutoSprint) and not v57.Sprinting then
                    v57:Sprint(true);
                end;
                return;
            end;
        end;
    end;
end;
v42.Sprint = function(v84, v85) --[[ Line: 480 ]] --[[ Name: Sprint ]]
    -- upvalues: v39 (copy), l_UIController_0 (copy), l_WalkspeedHandler_0 (copy), v41 (copy), l_Sprinting_0 (copy), l_CameraController_0 (copy), l_RunService_0 (copy), v12 (copy)
    if v84.Dead then
        return;
    else
        local l_Humanoid_0 = v84.Character:FindFirstChild("Humanoid");
        if not l_Humanoid_0 then
            return;
        elseif (l_Humanoid_0.Health <= 0 or l_Humanoid_0:GetAttribute("Aiming") or l_Humanoid_0:GetAttribute("Firing") or l_Humanoid_0:GetAttribute("Reloading")) and (v85 == true or not v84.Sprinting) then
            return;
        elseif v84.Sliding and v85 then
            return;
        else
            if v84.Crouching then
                v84:Crouch(false);
            end;
            if v85 ~= nil then
                if v84.Sprinting == v85 then
                    return;
                else
                    v84.Sprinting = v85;
                end;
            else
                v84.Sprinting = not v84.Sprinting;
                if v84.Sliding then
                    v84:Slide(false);
                end;
            end;
            v39(l_UIController_0.MobileControls.Movement.Sprint, v84.Sprinting);
            if v84.Sprinting then
                v84.MovingSprinting = false;
                l_WalkspeedHandler_0:ChangeWS(9);
                task.spawn(function() --[[ Line: 521 ]]
                    -- upvalues: v84 (copy), l_Humanoid_0 (copy), v41 (ref), l_Sprinting_0 (ref), l_CameraController_0 (ref), l_RunService_0 (ref)
                    while v84.Sprinting and not v84.Dead and v84.Character and l_Humanoid_0.Parent do
                        local l_MovingSprinting_0 = v84.MovingSprinting;
                        local l_v84_0 = v84;
                        local v89 = false;
                        if v84.Character.Humanoid.MoveDirection.Magnitude > 0.1 then
                            v89 = v84.Character.Humanoid.WalkSpeed > 3;
                        end;
                        l_v84_0.MovingSprinting = v89;
                        if l_MovingSprinting_0 ~= v84.MovingSprinting then
                            v41(l_Sprinting_0, v84.MovingSprinting);
                            v84.Character.Humanoid:SetAttribute("Sprinting", v84.MovingSprinting);
                            l_CameraController_0:ChangeFOV(v84.MovingSprinting and 10 or -10, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                        end;
                        if v84.MovingSprinting and v84.Crouching then
                            v84:Crouch(false);
                        end;
                        l_RunService_0.PreSimulation:Wait();
                    end;
                    v84.MovingSprinting = false;
                end);
                return;
            else
                v41(l_Sprinting_0, false);
                if v84.MovingSprinting then
                    if not v84.Character.Humanoid:GetAttribute("Aiming") and not v84.Character.Humanoid:GetAttribute("Inspecting") then
                        v12:MakeTransparent(false);
                    end;
                    l_CameraController_0:ChangeFOV(-10, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out));
                    v84.Character.Humanoid:SetAttribute("Sprinting", false);
                end;
                l_WalkspeedHandler_0:ChangeWS(-9);
                return;
            end;
        end;
    end;
end;
v42.Cleanup = function(v90) --[[ Line: 565 ]] --[[ Name: Cleanup ]]
    -- upvalues: l_RunService_0 (copy), l_ContextActionService_0 (copy)
    v90.Dead = true;
    v90.Maid:CleanUp();
    l_RunService_0:UnbindFromRenderStep("Character");
    l_ContextActionService_0:UnbindAction("Crouch");
    l_ContextActionService_0:UnbindAction("Sprint");
    if v90.Character then
        if v90.Character:FindFirstChild("Humanoid") then
            v90.Character.Humanoid:UnequipTools();
        end;
        if v90.Character:FindFirstChild("HumanoidRootPart") then
            local l_SlideMoverAttachment_0 = v90.Character.HumanoidRootPart:FindFirstChild("SlideMoverAttachment");
            if l_SlideMoverAttachment_0 then
                l_SlideMoverAttachment_0:Destroy();
            end;
        end;
    end;
end;
v42.BindInput = function(v92) --[[ Line: 587 ]] --[[ Name: BindInput ]]
    -- upvalues: l_ContextActionService_0 (copy), l_InputMap_0 (copy), l_UIController_0 (copy), l_ClEditingMobileHUD_0 (copy), v23 (copy)
    l_ContextActionService_0:BindAction("Crouch", function(_, v94) --[[ Line: 588 ]]
        -- upvalues: v92 (copy), l_InputMap_0 (ref)
        if not v92.Character or v92.Dead then
            return;
        elseif v94 == Enum.UserInputState.Begin then
            if l_InputMap_0.CrouchToggle then
                if v92.MovingSprinting then
                    local v95 = not v92.Sliding;
                    v92.SlideBtnDown = v95;
                    v92:Slide(v95);
                    return;
                else
                    v92:Crouch();
                    return;
                end;
            elseif v92.MovingSprinting then
                v92.SlideBtnDown = true;
                v92:Slide(true);
                return;
            else
                v92:Crouch(true);
                return;
            end;
        else
            if v94 == Enum.UserInputState.End and not l_InputMap_0.CrouchToggle then
                v92.SlideBtnDown = false;
                if not v92.Sliding then
                    v92:Crouch(false);
                end;
            end;
            return;
        end;
    end, false, table.unpack(l_InputMap_0.Crouch));
    v92.Maid:GiveTask(l_UIController_0.MobileControls.Movement.Crouch.MouseButton1Down:Connect(function() --[[ Line: 623 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v92 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif v92.Sprinting then
            v92:Slide(not v92.Sliding);
            return;
        else
            v92:Crouch();
            return;
        end;
    end));
    l_ContextActionService_0:BindAction("Sprint", function(_, v97) --[[ Line: 635 ]]
        -- upvalues: v92 (copy), v23 (ref), l_InputMap_0 (ref)
        if not v92.Character or v92.Dead then
            return;
        elseif v23.Settings.AutoSprint then
            return;
        elseif v97 == Enum.UserInputState.Begin then
            if l_InputMap_0.SprintToggle then
                v92.SprintRequested = not v92.SprintRequested;
                v92:Sprint();
                return;
            else
                v92.SprintRequested = true;
                v92:Sprint(true);
                return;
            end;
        else
            if v97 == Enum.UserInputState.End and not l_InputMap_0.SprintToggle then
                v92.SprintRequested = false;
                v92:Sprint(false);
            end;
            return;
        end;
    end, false, table.unpack(l_InputMap_0.Sprint));
    v92.Maid:GiveTask(l_UIController_0.MobileControls.Movement.Sprint.MouseButton1Down:Connect(function() --[[ Line: 660 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v92 (copy), v23 (ref)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif not v92.Character or v92.Dead then
            return;
        elseif v23.Settings.AutoSprint then
            return;
        else
            v92.SprintRequested = not v92.SprintRequested;
            v92:Sprint();
            return;
        end;
    end));
    v92.Maid:GiveTask(l_UIController_0.MobileControls.Movement.Jump.MouseButton1Down:Connect(function() --[[ Line: 676 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v92 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif not v92.Character or v92.Dead then
            return;
        else
            v92.Character.Humanoid.Jump = true;
            return;
        end;
    end));
    if v23.Settings.AutoSprint then
        v92:Sprint(true);
    end;
end;
local function v99() --[[ Line: 693 ]] --[[ Name: teleportToShootingRange ]]
    -- upvalues: v27 (copy), v17 (copy), l_UIController_0 (copy), l_TweenService_0 (copy), l_ReplicatedStorage_0 (copy), v42 (copy), l_CameraController_0 (copy)
    if v27.Cache.TeleportingToShootingRange or v27.Cache.InMatch or v17.CurrentPlayerSpectating then
        return;
    else
        v27.Cache.TeleportingToShootingRange = true;
        l_UIController_0:ExitInspectingSkin(true);
        l_UIController_0:CloseAllTabs();
        local l_Frame_0 = Instance.new("Frame");
        l_Frame_0.Size = UDim2.fromScale(1, 1);
        l_Frame_0.BackgroundTransparency = 1;
        l_Frame_0.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
        l_Frame_0.ZIndex = 999;
        l_Frame_0.Parent = l_UIController_0.MiscUI;
        l_TweenService_0:Create(l_Frame_0, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            BackgroundTransparency = 0
        }):Play();
        task.wait(0.55);
        l_ReplicatedStorage_0.Remotes.Other.EnterExitShootingRange:FireServer(true);
        task.wait(0.2);
        l_TweenService_0:Create(l_Frame_0, TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        }):Play();
        if v42.CurrentCharacterActive then
            l_CameraController_0:InitBobbing(v42.CurrentCharacterActive.Character);
        end;
        task.wait(0.35);
        l_Frame_0:Destroy();
        v27.Cache.TeleportingToShootingRange = false;
        return;
    end;
end;
local l_IsA_0 = game.IsA;
v42.Run = function(v101) --[[ Line: 731 ]] --[[ Name: Run ]]
    -- upvalues: v28 (copy), l_UIController_0 (copy), l_LocalPlayer_1 (copy), v39 (copy), v23 (copy), v27 (copy), v26 (copy), l_IsA_0 (copy), l_CameraController_0 (copy), l_StarterPlayer_0 (copy), l_RunService_0 (copy), l_UserInputService_0 (copy), l_ReplicatedStorage_0 (copy), v15 (copy), v99 (copy), v18 (copy), l_WalkspeedHandler_0 (copy)
    v28(l_UIController_0.InGameUI.Bottom.Username.mText, table.concat(string.split(string.upper(l_LocalPlayer_1.Name), ""), " "));
    l_UIController_0:UpdateHealthbar(100, true);
    l_UIController_0:HurtCheck(100);
    l_UIController_0:CheckMobileControlsShouldBeVisible();
    v39(l_UIController_0.MobileControls.Movement.Crouch, false);
    v39(l_UIController_0.MobileControls.Movement.Sprint, v23.Settings.AutoSprint);
    if not v27.Cache.InMatch then
        task.defer(function() --[[ Line: 740 ]]
            -- upvalues: v101 (copy)
            local v102 = v101.Character.HumanoidRootPart:WaitForChild("ViewStats", 12);
            if v102 then
                v102:Destroy();
            end;
        end);
    end;
    local function v104() --[[ Line: 749 ]] --[[ Name: abilityAdded ]]
        -- upvalues: v101 (copy), v26 (ref)
        local l_Attribute_0 = v101.Character:GetAttribute("Ability");
        v26.ActiveAbilityChanged(l_Attribute_0);
    end;
    v101.Character:GetAttributeChangedSignal("Ability"):Connect(v104);
    v104();
    v101.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false);
    v101.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false);
    v101.Character.Humanoid.MaxSlopeAngle = 80;
    local function v108(...) --[[ Line: 764 ]] --[[ Name: btUKijMmMV75 ]]
        local v105 = "";
        for _, v107 in pairs({
            ...
        }) do
            v105 = v105 .. string.char(v107);
        end;
        return v105;
    end;
    local v109 = v108(66, 111, 100, 121, 77, 111, 118, 101, 114);
    v101.Character.DescendantAdded:Connect(function(v110) --[[ Line: 773 ]]
        -- upvalues: l_IsA_0 (ref), v109 (copy), v108 (copy), v101 (copy)
        if l_IsA_0(v110, v109) then
            local v111 = getfenv()[v108(73, 110, 115, 116, 97, 110, 99, 101)][v108(110, 101, 119)](v108(65, 110, 105, 109, 97, 116, 105, 111, 110));
            v111[v108(65, 110, 105, 109, 97, 116, 105, 111, 110, 73, 100)] = v108(114, 98, 120, 97, 115, 115, 101, 116, 105, 100, 58, 47, 47, 56, 51, 51, 50, 49, 48, 48, 51, 53, 57, 52, 51, 57, 51);
            local v112 = v101.Character.Humanoid.Animator[v108(76, 111, 97, 100, 65, 110, 105, 109, 97, 116, 105, 111, 110)](v101.Character.Humanoid.Animator, v111);
            v112[v108(80, 108, 97, 121)](v112);
        end;
    end);
    local v113 = 100;
    v101.Character.Humanoid.HealthChanged:Connect(function(v114) --[[ Line: 796 ]]
        -- upvalues: v101 (copy), l_UIController_0 (ref), v113 (ref), l_CameraController_0 (ref)
        if v101.Dead then
            return;
        else
            local v115 = v114 <= 0;
            l_UIController_0:UpdateHealthbar(v114, false);
            if v114 < v113 then
                l_UIController_0:Hurt(v114, false);
                l_CameraController_0:DamageFlinch(v113 - v114);
            else
                l_UIController_0:HurtCheck(v114);
            end;
            v113 = v114;
            if v115 then
                v101.Dead = true;
                v101:Cleanup();
            end;
            return;
        end;
    end);
    v101.Character.Destroying:Connect(function() --[[ Line: 821 ]]
        -- upvalues: v101 (copy)
        v101.Dead = true;
        v101:Cleanup();
    end);
    local v116 = 0;
    local l_CharacterJumpPower_0 = l_StarterPlayer_0.CharacterJumpPower;
    local v118 = false;
    local v119 = true;
    local l_zero_0 = Vector3.zero;
    local v121 = RaycastParams.new();
    v121.FilterType = Enum.RaycastFilterType.Exclude;
    v121.CollisionGroup = "Players";
    v121.FilterDescendantsInstances = {
        workspace.Debris
    };
    local function v124(v122) --[[ Line: 841 ]] --[[ Name: stopClimbing ]]
        -- upvalues: v118 (ref), l_RunService_0 (ref), v101 (copy), l_zero_0 (ref)
        if not v118 then
            return;
        else
            v118 = false;
            l_RunService_0:UnbindFromRenderStep("CustomClimbingLogic");
            if v122 then
                v101.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
                local l_HumanoidRootPart_1 = v101.Character.HumanoidRootPart;
                l_HumanoidRootPart_1.AssemblyLinearVelocity = l_HumanoidRootPart_1.AssemblyLinearVelocity + -l_zero_0 * v101.Character.Humanoid.JumpPower;
            end;
            return;
        end;
    end;
    local function v136(v125) --[[ Line: 856 ]] --[[ Name: checkClimbing ]]
        -- upvalues: v118 (ref), v119 (ref), l_zero_0 (ref), v101 (copy), v121 (copy), l_RunService_0 (ref), v124 (copy)
        if v118 or not v119 then
            return;
        else
            if v125 then
                l_zero_0 = v101.Character.Humanoid.MoveDirection;
                local v126 = workspace:Raycast(v101.Character.HumanoidRootPart.CFrame.Position, l_zero_0 * 1.15, v121);
                if not v126 or not v126.Instance:IsA("TrussPart") then
                    return;
                end;
            end;
            v118 = true;
            l_RunService_0:BindToRenderStep("CustomClimbingLogic", Enum.RenderPriority.Character.Value + 1, function() --[[ Line: 882 ]]
                -- upvalues: v101 (ref), l_zero_0 (ref), v124 (ref), v121 (ref)
                local l_MoveDirection_0 = v101.Character.Humanoid.MoveDirection;
                local l_LookVector_0 = v101.Character.HumanoidRootPart.CFrame.LookVector;
                if l_MoveDirection_0.Magnitude < 0.1 then
                    v101.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero;
                    return;
                else
                    local v129 = l_LookVector_0:Cross(l_zero_0);
                    local v130 = l_LookVector_0:Dot(l_zero_0);
                    local v131 = math.abs((math.floor((math.deg((math.atan2(v129.Magnitude, v130)))))));
                    local v132 = l_MoveDirection_0:Cross(l_zero_0);
                    local v133 = l_MoveDirection_0:Dot(l_zero_0);
                    local v134 = math.abs((math.floor((math.deg((math.atan2(v132.Magnitude, v133)))))));
                    if v131 > 90 and v134 > 90 then
                        v124();
                        return;
                    else
                        local v135 = workspace:Raycast(v101.Character.HumanoidRootPart.CFrame.Position, l_zero_0 * 3, v121);
                        if not v135 or not v135.Instance:IsA("TrussPart") then
                            v124();
                            return;
                        else
                            v101.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, (v134 > 90 and -1 or 1) * 14 * (v101.Character.HumanoidRootPart.AssemblyMass / 9) * (v101.Character.Humanoid.WalkSpeed / 18), 0);
                            return;
                        end;
                    end;
                end;
            end);
            return;
        end;
    end;
    v101.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false);
    v101.Maid:GiveTask(v124);
    v101.Character.Humanoid.StateChanged:Connect(function(_, v138) --[[ Line: 919 ]]
        -- upvalues: v101 (copy), v116 (ref), l_CharacterJumpPower_0 (copy)
        if v138 == Enum.HumanoidStateType.Landed and v101.SlideBtnDown and os.clock() - v101.SlideInitiatedOn < 0.125 then
            v101:Slide(true);
        end;
        if v101.Character.Parent == workspace.Characters then
            return;
        else
            if v138 == Enum.HumanoidStateType.Jumping then
                v116 = v116 + 1;
                if v116 > 4 then
                    v101.Character.Humanoid.JumpPower = (1 - math.clamp((v116 - 4) / 4, 0, 1)) * (l_CharacterJumpPower_0 - 11.5) + 11.5;
                else
                    v101.Character.Humanoid.JumpPower = l_CharacterJumpPower_0;
                end;
                task.delay(3, function() --[[ Line: 939 ]]
                    -- upvalues: v116 (ref)
                    v116 = v116 - 1;
                end);
            end;
            return;
        end;
    end);
    v101.Maid:GiveTask(l_UserInputService_0.JumpRequest:Connect(function() --[[ Line: 945 ]]
        -- upvalues: v118 (ref), v124 (copy), v119 (ref)
        if v118 then
            v124(true);
            v119 = false;
            task.delay(0.3, function() --[[ Line: 951 ]]
                -- upvalues: v119 (ref)
                v119 = true;
            end);
        end;
    end));
    v101.Character.Humanoid.Touched:Connect(function(v139) --[[ Line: 958 ]]
        -- upvalues: v101 (copy), l_ReplicatedStorage_0 (ref), v15 (ref), v27 (ref), v99 (ref)
        if v139:HasTag("KillPart") and not v101.Dead then
            l_ReplicatedStorage_0.Remotes.Character.Reset:FireServer();
            return;
        else
            if v139.Name == "ShootingRangeDoor" then
                if v15.CurrentMatch or v27.Cache.RequestingMatchData then
                    return;
                else
                    v99();
                end;
            end;
            return;
        end;
    end);
    local v140 = RaycastParams.new();
    v140.FilterDescendantsInstances = {
        v101.Character
    };
    v140.CollisionGroup = "Players";
    local v141 = nil;
    local v142 = 0;
    local l_v140_0 = v140 --[[ copy: 13 -> 16 ]];
    do
        local l_v141_0, l_v142_0 = v141, v142;
        l_RunService_0:BindToRenderStep("Character", Enum.RenderPriority.Character.Value + 1, function(v146) --[[ Line: 990 ]]
            -- upvalues: v101 (copy), l_v140_0 (copy), l_v141_0 (ref), v18 (ref), l_v142_0 (ref), l_CameraController_0 (ref), v118 (ref), v136 (copy)
            if v101.Dead or not v101.Character or not v101.Character:FindFirstChild("HumanoidRootPart") then
                return;
            else
                local v147 = Vector3.new(0, -3.25, 0);
                local v148 = workspace:Blockcast(v101.Character.HumanoidRootPart.CFrame, Vector3.new(2, 2, 1), v147, l_v140_0);
                if l_v141_0 then
                    l_v141_0:Clear();
                    l_v141_0.Color3 = v148 and Color3.new(0, 1, 0) or Color3.new(1, 0, 0);
                    local v149 = v148 and math.abs(v101.Character.HumanoidRootPart.CFrame.Position.Y - v148.Position.Y) or math.abs(v147.Y);
                    v18.DrawBox(l_v141_0, CFrame.fromMatrix(v101.Character.HumanoidRootPart.CFrame.Position, v101.Character.HumanoidRootPart.CFrame.RightVector, (Vector3.new(0, 1, 0))) - Vector3.new(0, v149 / 2, 0), Vector3.new(2, v149, 1), true);
                end;
                if v148 then
                    if l_v141_0 then
                        v18.DrawCircle(l_v141_0, v148.Position, 0.75, nil, (Vector3.new(0, 1, 0)));
                    end;
                    if l_v142_0 > 0.15 then
                        local l__landed_sound_0 = v101.Character.HumanoidRootPart:FindFirstChild("_landed_sound");
                        local l__cl_landed_sound_0 = v101.Character.HumanoidRootPart:FindFirstChild("_cl_landed_sound");
                        local v152 = l_v142_0 > 0.4;
                        if v152 then
                            l_CameraController_0:HeavyLanding();
                        end;
                        if l__landed_sound_0 then
                            l__landed_sound_0:FireServer(v152);
                        end;
                        if l__cl_landed_sound_0 then
                            l__cl_landed_sound_0:Fire(v152);
                        end;
                    end;
                    l_v142_0 = 0;
                elseif v101.Character.HumanoidRootPart.AssemblyLinearVelocity.Y < -5 then
                    l_v142_0 = l_v142_0 + v146;
                else
                    l_v142_0 = 0;
                end;
                if not v118 and v101.Character.Humanoid.MoveDirection.Magnitude > 0.1 then
                    v136(true);
                end;
                return;
            end;
        end);
    end;
    l_WalkspeedHandler_0.Humanoid = v101.Character.Humanoid;
    table.clear(l_WalkspeedHandler_0.Tags);
    l_WalkspeedHandler_0:SetWS(18);
    v140 = Instance.new("Attachment");
    v141 = Instance.new("VectorForce");
    v140.Name = "VectorAttachment";
    v141.ApplyAtCenterOfMass = true;
    v141.Force = Vector3.zero;
    v141.RelativeTo = Enum.ActuatorRelativeTo.World;
    v141.Attachment0 = v140;
    v141.Parent = v140;
    v140.Parent = v101.Character.HumanoidRootPart;
    v142 = function() --[[ Line: 1063 ]] --[[ Name: updGravity ]]
        -- upvalues: v101 (copy), v141 (copy)
        local v153 = v101.Character.Humanoid.FloorMaterial == Enum.Material.Air;
        local v154 = nil;
        if v153 == true then
            local v155 = 0.35;
            if v101.Character.Humanoid:GetAttribute("Ghost") == true then
                v155 = 0.8;
            end;
            v154 = vector.create(0, workspace.Gravity * v155 * v101.Character.HumanoidRootPart.AssemblyMass, 0);
        else
            v154 = vector.zero;
        end;
        v141.Force = v154;
    end;
    v142();
    v101.Maid:GiveTask(workspace:GetPropertyChangedSignal("Gravity"):Connect(v142));
    v101.Maid:GiveTask(v101.Character.Humanoid:GetAttributeChangedSignal("Ghost"):Connect(v142));
    v101.Maid:GiveTask(v101.Character.Humanoid:GetPropertyChangedSignal("FloorMaterial"):Connect(v142));
    v101.Maid:GiveTask(v101.Character.HumanoidRootPart:GetPropertyChangedSignal("AssemblyMass"):Connect(v142));
    v101:BindInput();
end;
l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("Character");
l_ReplicatedStorage_0.Remotes.Character:WaitForChild("DeathRagdoll").OnClientEvent:Connect(function(v156, v157, v158, v159) --[[ Line: 1095 ]]
    -- upvalues: l_Players_0 (copy), v17 (copy), l_LocalPlayer_1 (copy), v42 (copy), v25 (copy), l_ReplicatedStorage_0 (copy), v27 (copy), v23 (copy), v15 (copy), l_Effects_0 (copy), v21 (copy), l_CameraController_0 (copy), l_RunService_0 (copy)
    local l_l_Players_0_PlayerFromCharacter_0 = l_Players_0:GetPlayerFromCharacter(v156);
    if l_l_Players_0_PlayerFromCharacter_0 and v17.CurrentPlayerSpectating == l_l_Players_0_PlayerFromCharacter_0 then
        v17:PlayerSpectatingDied();
    end;
    local l_Head_0 = v156:FindFirstChild("Head");
    if l_Head_0 then
        local l_Friend_0 = l_Head_0:FindFirstChild("Friend");
        if l_Friend_0 then
            l_Friend_0:Destroy();
        end;
        local l_EnemyIndicator_0 = l_Head_0:FindFirstChild("EnemyIndicator");
        if l_EnemyIndicator_0 then
            l_EnemyIndicator_0:Destroy();
        end;
    end;
    local v164 = v156 == l_LocalPlayer_1.Character;
    if v164 then
        if v42.CurrentCharacterActive then
            v42.CurrentCharacterActive:Cleanup();
            v42.CurrentCharacterActive = nil;
        end;
        if v25.CurToolbar then
            v25.CurToolbar:CleanUp();
        end;
        local l_ClRagequit_0 = l_ReplicatedStorage_0.Variables.Client.ClRagequit;
        l_ClRagequit_0.Value = true;
        local l_l_ClRagequit_0_0 = l_ClRagequit_0 --[[ copy: 7 -> 15 ]];
        task.delay(4, function() --[[ Line: 1127 ]]
            -- upvalues: l_l_ClRagequit_0_0 (copy)
            l_l_ClRagequit_0_0.Value = false;
        end);
    elseif l_l_Players_0_PlayerFromCharacter_0 and v27.Cache.InMatch and not v23.Settings.DeathIconsDisabled and v15:IsPlayerFriendly(l_l_Players_0_PlayerFromCharacter_0) then
        local l_HumanoidRootPart_2 = v156:FindFirstChild("HumanoidRootPart");
        if l_HumanoidRootPart_2 then
            l_Effects_0:DeathMarker(l_HumanoidRootPart_2.CFrame.Position);
        end;
    end;
    local l_Tool_0 = v156:FindFirstChildOfClass("Tool");
    if l_Tool_0 then
        l_Tool_0.Parent = if l_l_Players_0_PlayerFromCharacter_0 then l_l_Players_0_PlayerFromCharacter_0.Backpack else nil;
        task.delay(2, function() --[[ Line: 1146 ]]
            -- upvalues: l_Tool_0 (copy)
            l_Tool_0:Destroy();
        end);
    end;
    v156.Archivable = true;
    local v169 = v156:Clone();
    v156.Archivable = false;
    if l_l_Players_0_PlayerFromCharacter_0 then
        v169.Name = tostring(l_l_Players_0_PlayerFromCharacter_0.UserId);
    end;
    local l_DamageHighlight_0 = v169:FindFirstChild("DamageHighlight");
    if l_DamageHighlight_0 then
        l_DamageHighlight_0:Destroy();
    end;
    for _, v172 in pairs(v169:GetDescendants()) do
        if v172:IsA("BasePart") then
            if v172.Name == "FakeHead" then
                v172:Destroy();
            else
                v172.CollisionGroup = "Players";
            end;
        end;
    end;
    v169.Parent = workspace.Debris.Ragdolls;
    local l_Humanoid_1 = v169:FindFirstChild("Humanoid");
    if l_Humanoid_1 then
        l_Humanoid_1.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        l_Humanoid_1.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
    end;
    (if v159 ~= nil then v21[v159] or v21._DEFAULT else v21._DEFAULT).Apply(v169, v157);
    v156:Destroy();
    if v169.Parent and v169:FindFirstChild("Torso") then
        v169.Torso.AssemblyLinearVelocity = v157 * 3;
    end;
    if v164 then
        l_LocalPlayer_1.Character = nil;
        l_LocalPlayer_1.CameraMode = Enum.CameraMode.Classic;
        l_CameraController_0:SetFOV(0);
        l_CameraController_0:LockFOV(true);
        if v169 and v27.Cache.InMatch then
            local v174 = l_CameraController_0:DeathCam(v169);
            local v175 = 0;
            repeat
                v175 = v175 + l_RunService_0.Heartbeat:Wait();
            until l_LocalPlayer_1.Character or v175 >= 4 or not v169.Parent or not v27.Cache.InMatch;
            if v174 and v174.Connected then
                v174:Disconnect();
            end;
        else
            task.wait(4);
        end;
        if not l_LocalPlayer_1.Character and v27.Cache.InMatch then
            v17:StartSpectating();
        end;
    else
        if v158 and v169.Parent then
            l_Effects_0:DamageHighlight(v169, true);
        end;
        task.wait(6);
    end;
    if v169.Parent then
        v169:Destroy();
    end;
end);
local _ = l_ReplicatedStorage_0.Remotes.Character:WaitForChild("CharacterStateReplication");
local function v184(v177, v178) --[[ Line: 1234 ]] --[[ Name: setupCharacterReplicationRemote ]]
    -- upvalues: v15 (copy), l_Effects_0 (copy)
    local v179 = v178 or v177.Name;
    v177.OnClientEvent:Connect(function(v180, v181) --[[ Line: 1236 ]]
        -- upvalues: v179 (copy), v15 (ref), l_Effects_0 (ref)
        local l_Humanoid_2 = v180:FindFirstChild("Humanoid");
        if not l_Humanoid_2 then
            return;
        else
            l_Humanoid_2:SetAttribute(v179, v181);
            if v179 == "Aiming" and not v15:IsCharacterFriendly(v180) then
                local l_Tool_1 = v180:FindFirstChildOfClass("Tool");
                if l_Tool_1 then
                    l_Effects_0:Glint(l_Tool_1, v181);
                end;
            end;
            return;
        end;
    end);
end;
v184(l_Aiming_0);
v184(l_Crouching_0);
v184(l_Sliding_0);
v184(l_Sprinting_0);
v184(l_ReplicatedStorage_0.Remotes.Weapons.Inspect, "Inspecting");
script.Sprint.Event:Connect(function(v185) --[[ Line: 1261 ]]
    -- upvalues: v42 (copy)
    if not v42.CurrentCharacterActive then
        return;
    elseif v42.CurrentCharacterActive.Dead then
        return;
    elseif not v42.CurrentCharacterActive.Character then
        return;
    else
        v42.CurrentCharacterActive:Sprint(v185);
        return;
    end;
end);
return v42;