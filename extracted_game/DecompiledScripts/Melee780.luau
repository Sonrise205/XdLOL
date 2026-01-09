local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("RunService");
local _ = game:GetService("UserInputService");
local l_SoundService_0 = game:GetService("SoundService");
local v5 = require(script.Parent);
local v6 = setmetatable({}, v5);
v6.__index = v6;
local v7 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.InputMap);
local v8 = require(l_ReplicatedStorage_0.Modules.Controllers.CrosshairController);
local v9 = require(l_ReplicatedStorage_0.Modules.Controllers.Effects);
local v10 = require(l_ReplicatedStorage_0.Modules.Shared.Buffer);
local v11 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v12 = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController);
local v13 = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController.WalkspeedHandler);
local v14 = require(l_ReplicatedStorage_0.Modules.Shared.ProjectileService);
local v15 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local v16 = require(l_ReplicatedStorage_0.Modules.Misc.GlassBreak);
local v17 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v18 = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v19 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v20 = require(l_ReplicatedStorage_0.Modules.Controllers.EnvironmentalSound);
local v21 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local l_Remotes_0 = l_ReplicatedStorage_0.Remotes;
local l_Variables_0 = l_ReplicatedStorage_0.Variables;
local l_Experiments_0 = l_Variables_0.Experiments;
local l_Inspect_0 = l_Remotes_0.Weapons.Inspect;
local l_ClEditingMobileHUD_0 = l_Variables_0.Client.ClEditingMobileHUD;
local v27 = {
    "Equip", 
    "Inspect", 
    "SimpleInspect"
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
v6.new = function(v29) --[[ Line: 99 ]] --[[ Name: new ]]
    -- upvalues: v5 (copy), v6 (copy), l_LocalPlayer_0 (copy), v11 (copy), v27 (copy), l_Remotes_0 (copy), v20 (copy), l_SoundService_0 (copy), l_Inspect_0 (copy), v12 (copy), v8 (copy)
    local v30 = setmetatable(v5.new(v29), v6);
    local l_Character_0 = l_LocalPlayer_0.Character;
    local l_Humanoid_0 = l_Character_0.Humanoid;
    local l_Animator_0 = l_Humanoid_0.Animator;
    v30.MobileButtonsConnectionsMaid = v11.new();
    v30.Animations = {};
    v30.SwingAnimations = {};
    v30.BufferedInputs = {};
    v30.weaponTool:WaitForChild("Animations");
    v30.Animations.EquipAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Equip"));
    v30.Animations.IdleAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Idle"));
    v30.Animations.InspectAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Inspect"));
    v30.Animations.SimpleInspectAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("SimpleInspect"));
    v30.Animations.SprintInAnim = if not v30.Config.NoSprintTransition then l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("SprintIn")) else nil;
    v30.Animations.SprintingAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Sprint"));
    v30.Animations.SprintOutAnim = if not v30.Config.NoSprintTransition then l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("SprintOut")) else nil;
    v30.Animations.ReadyThrowAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("ReadyThrow"));
    v30.Animations.ThrowIdleAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("ThrowIdle"));
    v30.Animations.ThrowAnim = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Throw"));
    for _, v35 in pairs(v30.Animations) do
        if table.find(v27, v35.Name) then
            v35.KeyframeReached:Connect(function(v36) --[[ Line: 130 ]]
                -- upvalues: v30 (copy), l_Remotes_0 (ref), v20 (ref), l_SoundService_0 (ref)
                if v30.Config.KeyframeFoleySounds[v36] then
                    l_Remotes_0.Weapons.PlayFoley:FireServer(v36);
                    local l_FirstChild_0 = v30.weaponTool.ToolHandle.SoundPoint:FindFirstChild(v36);
                    if l_FirstChild_0 then
                        v20:SetSoundGroup(l_FirstChild_0, l_SoundService_0.Game.World.Weapons.Firearm.Foley, v30.weaponTool.ToolHandle.CFrame.Position);
                        l_FirstChild_0:Play();
                    end;
                end;
            end);
        end;
    end;
    v30.SwingAnimations[1] = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Swing1"));
    v30.SwingAnimations[2] = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Swing2"));
    v30.SwingAnimations[3] = l_Animator_0:LoadAnimation(v30.weaponTool.Animations:WaitForChild("Swing3"));
    v30.ConnectionsMaid = v11.new();
    v30.EquipAnimCnt = 0;
    v30.TimeSwingCooldownEnded = 0;
    v30.MB1SwingRequestCnt = 0;
    v30.SprintAnimInitiatedCnt = 0;
    v30.CurrentSwing = 1;
    v30.MB1Swinging = false;
    v30.KnifeInHand = true;
    v30.ReadyingThrow = false;
    v30.CanThrow = false;
    v30.Throwing = false;
    local function v38() --[[ Line: 159 ]] --[[ Name: inspectEnd ]]
        -- upvalues: l_Inspect_0 (ref), v12 (ref), v8 (ref), v30 (copy)
        l_Inspect_0:FireServer(false);
        if v12.CurrentCharacterActive and v12.CurrentCharacterActive.Character and not v12.CurrentCharacterActive.Dead then
            v12.CurrentCharacterActive.Character.Humanoid:SetAttribute("Inspecting", false);
            if v12.CurrentCharacterActive.Sliding then
                v8:Visible(true);
            elseif v12.CurrentCharacterActive.MovingSprinting then
                v8:MakeTransparent(true);
            else
                v8:Visible(true);
            end;
        end;
        if v30.CurVM and v12.CurrentCharacterActive then
            task.spawn(v30.CurVM.SetBobbingEnabled, v30.CurVM, not v12.CurrentCharacterActive.Sprinting);
        end;
    end;
    v30.Animations.InspectAnim.Ended:Connect(v38);
    v30.Animations.SimpleInspectAnim.Ended:Connect(v38);
    v30.Animations.ThrowAnim.KeyframeReached:Connect(function(v39) --[[ Line: 181 ]]
        -- upvalues: v30 (copy)
        if v39 == "throw" then
            v30:ActualThrow();
        end;
    end);
    v29.Destroying:Connect(function() --[[ Line: 187 ]]
        -- upvalues: v30 (copy)
        v30:Destroy();
    end);
    v30.ConnectionsMaid:GiveTask(l_Humanoid_0:GetAttributeChangedSignal("Sprinting"):Connect(function() --[[ Line: 191 ]]
        -- upvalues: v30 (copy), l_Character_0 (copy), l_Humanoid_0 (copy)
        if v30.weaponTool.Parent ~= l_Character_0 then
            return;
        elseif l_Humanoid_0:GetAttribute("Sprinting") then
            v30:SprintAnimation(true, false);
            return;
        else
            if not v30.ReadyingThrow and not v30.CanThrow then
                v30:SprintAnimation(false, false);
            end;
            return;
        end;
    end));
    v30.ConnectionsMaid:GiveTask(l_Humanoid_0:GetAttributeChangedSignal("Sliding"):Connect(function() --[[ Line: 207 ]]
        -- upvalues: v30 (copy), l_Character_0 (copy), v12 (ref), l_Humanoid_0 (copy)
        if v30.weaponTool.Parent ~= l_Character_0 then
            return;
        elseif not v12.CurrentCharacterActive or not v12.CurrentCharacterActive.Character then
            return;
        elseif l_Humanoid_0:GetAttribute("Sliding") then
            v30:SprintAnimation(false, true);
            return;
        else
            if v12.CurrentCharacterActive.MovingSprinting then
                v30:SprintAnimation(true, true);
            end;
            return;
        end;
    end));
    return v30;
end;
v6.EquipAnim = function(v40) --[[ Line: 229 ]] --[[ Name: EquipAnim ]]
    -- upvalues: v8 (copy), l_LocalPlayer_0 (copy), v12 (copy)
    v40.EquipAnimCnt = v40.EquipAnimCnt + 1;
    v40.CurrentSwing = 1;
    local l_EquipAnimCnt_0 = v40.EquipAnimCnt;
    v40:Visible(true);
    v40.Animations.EquipAnim:Play();
    v40:EquipViewmodel();
    v8:Activate("Melee");
    task.delay(v40.Animations.EquipAnim.Length - 0.1, function() --[[ Line: 240 ]]
        -- upvalues: l_EquipAnimCnt_0 (copy), v40 (copy), l_LocalPlayer_0 (ref), v12 (ref)
        if l_EquipAnimCnt_0 ~= v40.EquipAnimCnt or v40.weaponTool.Parent ~= l_LocalPlayer_0.Character then
            return;
        elseif not v12.CurrentCharacterActive or not v12.CurrentCharacterActive.Character or v12.CurrentCharacterActive.Dead then
            return;
        else
            v40.Animations.IdleAnim:Play();
            if v12.CurrentCharacterActive.MovingSprinting then
                v40:SprintAnimation(true, true);
            end;
            return;
        end;
    end);
end;
v6.CheckAndInitiateBufferedInputs = function(v42) --[[ Line: 255 ]] --[[ Name: CheckAndInitiateBufferedInputs ]]
    if #v42.BufferedInputs == 0 then
        return;
    else
        if v42.BufferedInputs[#v42.BufferedInputs] == "Swing" then
            if v42.MB1Swinging then
                return;
            else
                v42:StartSwinging();
            end;
        end;
        return;
    end;
end;
v6.Equip = function(v43) --[[ Line: 269 ]] --[[ Name: Equip ]]
    -- upvalues: v19 (copy), v12 (copy), l_ContextActionService_0 (copy), l_LocalPlayer_0 (copy), v7 (copy), v17 (copy), l_ClEditingMobileHUD_0 (copy), v13 (copy)
    v43.Equipping = true;
    if v19.Settings.AutoSprint and v12.CurrentCharacterActive and not v12.CurrentCharacterActive.Dead and not v12.CurrentCharacterActive.Sprinting then
        v12.CurrentCharacterActive:Sprint(true);
    end;
    l_ContextActionService_0:BindAction("SwingMelee", function(_, v45) --[[ Line: 276 ]]
        -- upvalues: v43 (copy), l_LocalPlayer_0 (ref)
        if v43.weaponTool.Parent ~= l_LocalPlayer_0.Character then
            return;
        elseif v45 == Enum.UserInputState.Begin then
            if v43.MB1Swinging then
                return;
            elseif v43.Equipping or not v43.KnifeInHand or v43.ReadyingThrow or v43.Throwing or v43.CanThrow then
                v43:AddToBufferedInputs("Swing");
                return;
            else
                v43:StartSwinging();
                return;
            end;
        else
            if v45 == Enum.UserInputState.End then
                v43:CheckAndRemoveFromBufferedInputs("Swing");
                v43.MB1Swinging = false;
            end;
            return;
        end;
    end, false, table.unpack(v7.Fire));
    v43.MobileButtonsConnectionsMaid:GiveTask(v17.MobileControls.Knife.Swing.MouseButton1Down:Connect(function() --[[ Line: 300 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v43 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif v43.MB1Swinging then
            return;
        else
            v43:Swing();
            return;
        end;
    end));
    local function _() --[[ Line: 312 ]] --[[ Name: inspect ]]
        -- upvalues: v43 (copy), l_LocalPlayer_0 (ref)
        if not v43.KnifeInHand or v43.ReadyingThrow or v43.Throwing or v43.weaponTool.Parent ~= l_LocalPlayer_0.Character then
            return;
        else
            v43:Inspect();
            return;
        end;
    end;
    l_ContextActionService_0:BindAction("InspectMelee", function(_, v48) --[[ Line: 320 ]]
        -- upvalues: v43 (copy), l_LocalPlayer_0 (ref)
        if v48 == Enum.UserInputState.Begin and v43.KnifeInHand and not v43.ReadyingThrow and not v43.Throwing then
            if v43.weaponTool.Parent ~= l_LocalPlayer_0.Character then
                return;
            else
                v43:Inspect();
            end;
        end;
    end, false, table.unpack(v7.Inspect));
    v43.MobileButtonsConnectionsMaid:GiveTask(v17.MobileControls.Knife.Inspect.MouseButton1Down:Connect(function() --[[ Line: 328 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v43 (copy), l_LocalPlayer_0 (ref)
        if l_ClEditingMobileHUD_0.Value then
            return;
        else
            if v43.KnifeInHand and not v43.ReadyingThrow and not v43.Throwing then
                if v43.weaponTool.Parent ~= l_LocalPlayer_0.Character then
                    return;
                else
                    v43:Inspect();
                end;
            end;
            return;
        end;
    end));
    v13:ChangeWS(v43.Config.WalkspeedModifier);
    if v43.KnifeInHand then
        v43:EquipAnim();
    end;
    if not l_ClEditingMobileHUD_0.Value then
        v17.MobileControls.Knife.Visible = true;
    end;
    local l_EquipAnimCnt_1 = v43.EquipAnimCnt;
    task.wait(v43.Config.EquipTime);
    if l_EquipAnimCnt_1 ~= v43.EquipAnimCnt or v43.weaponTool.Parent ~= l_LocalPlayer_0.Character then
        return;
    else
        v43.Equipping = false;
        v43:CheckAndInitiateBufferedInputs();
        return;
    end;
end;
v6.Visible = function(v50, v51) --[[ Line: 358 ]] --[[ Name: Visible ]]
    for _, v53 in pairs(v50.weaponTool.Knife:GetChildren()) do
        if v53:IsA("BasePart") then
            if not v51 then
                v53:SetAttribute("cl_ogt", v53.Transparency);
                v53.Transparency = 1;
            else
                v53.Transparency = v53:GetAttribute("cl_ogt") or v53.Transparency;
            end;
        end;
    end;
end;
v6.ActualThrow = function(v54) --[[ Line: 371 ]] --[[ Name: ActualThrow ]]
    -- upvalues: l_LocalPlayer_0 (copy), v14 (copy), l_ReplicatedStorage_0 (copy), v9 (copy), v8 (copy), l_Remotes_0 (copy), v16 (copy)
    v54.KnifeInHand = false;
    v54.Throwing = false;
    v54:Visible(false);
    local v55 = RaycastParams.new();
    v55.FilterType = Enum.RaycastFilterType.Exclude;
    v55.CollisionGroup = "BulletsAndProjectiles";
    v55.FilterDescendantsInstances = {
        workspace.Debris, 
        l_LocalPlayer_0.Character.Parent ~= workspace.Characters and l_LocalPlayer_0.Character.Parent or l_LocalPlayer_0.Character
    };
    local v56 = v14.new(l_ReplicatedStorage_0.Assets.Projectiles.MeleeProjectiles[v54.weaponTool:GetAttribute("Projectile")], v55, v54.Config.ProjectileSettings);
    v56.OnHit(function(v57, v58) --[[ Line: 384 ]]
        -- upvalues: v54 (copy), v9 (ref), v8 (ref), l_Remotes_0 (ref)
        local l_Humanoid_1 = v57.Instance.Parent:FindFirstChild("Humanoid");
        if l_Humanoid_1 then
            local l_RootPart_0 = l_Humanoid_1.RootPart;
            if l_RootPart_0 and l_RootPart_0.Parent.Parent ~= workspace.Debris.Ragdolls then
                local l_Throw_0 = v54.Config.Damage.Throw;
                local v62 = l_Humanoid_1.Health - l_Throw_0 <= 0;
                v9:VisualizeCharacterHitEffect(v62, v57.Position, "MeleeThrow");
                v8:Hitmarker(v57.Instance.Name == "Head", v62);
                v9:DmgIndicator(v57.Position, v54.Config.Damage.Throw);
                if not v62 then
                    v9:DamageHighlight(l_Humanoid_1.Parent, false);
                end;
                l_Remotes_0.Weapons.Melee.ThrowHit:FireServer(l_Humanoid_1, l_RootPart_0.CFrame, v57.Instance.Name == "Head");
            end;
        end;
        task.wait(1);
        v58:Destroy();
    end);
    v56.OnGlassBreak(function(v63) --[[ Line: 409 ]]
        -- upvalues: v16 (ref), v56 (copy), l_ReplicatedStorage_0 (ref)
        v16:BreakGlass(v63.Instance, v63.Position, v56.cur_projectile_direction_unit);
        l_ReplicatedStorage_0.Remotes.Weapons.Melee.ThrowHitGlass:FireServer(v63.Instance.Name, v16:GlassReplicate_NewId({
            v63.Instance
        }));
    end);
    local l_Position_0 = workspace.CurrentCamera.CFrame.Position;
    local l_LookVector_0 = workspace.CurrentCamera.CFrame.LookVector;
    l_Remotes_0.Weapons.Melee.Throw:FireServer(workspace:GetServerTimeNow(), l_Position_0, l_LookVector_0);
    task.spawn(v56.Shoot, v56, l_Position_0, l_LookVector_0);
    task.wait(1);
    v54.KnifeInHand = true;
    if v54.weaponTool.Parent == l_LocalPlayer_0.Character then
        v54:EquipAnim();
        v54:CheckAndInitiateBufferedInputs();
    end;
end;
v6.SwingRaycast = function(v66) --[[ Line: 432 ]] --[[ Name: SwingRaycast ]]
    -- upvalues: l_LocalPlayer_0 (copy), v21 (copy)
    local v67 = RaycastParams.new();
    v67.FilterType = Enum.RaycastFilterType.Exclude;
    v67.FilterDescendantsInstances = {
        workspace.Debris, 
        l_LocalPlayer_0.Character.Parent ~= workspace.Characters and l_LocalPlayer_0.Character.Parent or l_LocalPlayer_0.Character
    };
    if v21.Cache.InShootingRange then
        for _, v69 in pairs(workspace.Characters:GetChildren()) do
            if v69:FindFirstChild("Humanoid") and not v69:HasTag("Dummy") and v69 ~= l_LocalPlayer_0.Character then
                v67:AddToFilter(v69);
            end;
        end;
    end;
    local v70 = false;
    local l_CFrame_0 = workspace.CurrentCamera.CFrame;
    local v72 = workspace.CurrentCamera.CFrame.LookVector * v66.Config.Range;
    local v73 = workspace:Raycast(l_CFrame_0.Position, v72, v67);
    if not v73 then
        v70 = true;
        v73 = workspace:Blockcast(l_CFrame_0, Vector3.new(4, 4, 1, 0), v72, v67);
    end;
    return v73, v70;
end;
v6.StartSwinging = function(v74) --[[ Line: 458 ]] --[[ Name: StartSwinging ]]
    v74.MB1SwingRequestCnt = v74.MB1SwingRequestCnt + 1;
    local l_MB1SwingRequestCnt_0 = v74.MB1SwingRequestCnt;
    v74.MB1Swinging = true;
    while v74.MB1Swinging and v74.MB1SwingRequestCnt == l_MB1SwingRequestCnt_0 and not v74.CanThrow and not v74.ReadyingThrow and v74.KnifeInHand and not v74.Throwing and v74:CheckCanFire() do
        task.wait(v74:Swing());
    end;
end;
if l_Experiments_0.ClKnifeLungeRework.Value then
    v6.LungeForward = function(_) --[[ Line: 469 ]] --[[ Name: LungeForward ]]
        -- upvalues: l_LocalPlayer_0 (copy)
        local l_HumanoidRootPart_0 = l_LocalPlayer_0.Character.HumanoidRootPart;
        local l_Attachment_0 = Instance.new("Attachment");
        local l_LinearVelocity_0 = Instance.new("LinearVelocity");
        l_LinearVelocity_0.Attachment0 = l_Attachment_0;
        l_LinearVelocity_0.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector;
        l_LinearVelocity_0.VectorVelocity = workspace.CurrentCamera.CFrame.LookVector * l_HumanoidRootPart_0.AssemblyMass * 9;
        l_LinearVelocity_0.RelativeTo = Enum.ActuatorRelativeTo.World;
        l_LinearVelocity_0.MaxForce = 1e999;
        l_LinearVelocity_0.Parent = l_Attachment_0;
        l_Attachment_0.Parent = l_HumanoidRootPart_0;
        task.delay(0.15, function() --[[ Line: 483 ]]
            -- upvalues: l_Attachment_0 (copy), l_HumanoidRootPart_0 (copy)
            l_Attachment_0:Destroy();
            l_HumanoidRootPart_0.AssemblyLinearVelocity = l_HumanoidRootPart_0.AssemblyLinearVelocity * 0.1111111111111111;
        end);
    end;
end;
v6.Swing = function(v80) --[[ Line: 490 ]] --[[ Name: Swing ]]
    -- upvalues: l_Experiments_0 (copy), v20 (copy), l_SoundService_0 (copy), l_LocalPlayer_0 (copy), v15 (copy), v9 (copy), v8 (copy), l_Remotes_0 (copy), v16 (copy), v10 (copy)
    if os.clock() - v80.TimeSwingCooldownEnded < 0 then
        return v80.TimeSwingCooldownEnded - os.clock();
    elseif v80.ReadyingThrow or v80.Throwing or v80.CanThrow or not v80.KnifeInHand then
        return 0;
    else
        v80.Animations.ReadyThrowAnim:Stop(0);
        v80.Animations.ThrowIdleAnim:Stop(0);
        v80.Animations.ThrowAnim:Stop(0);
        v80.Animations.InspectAnim:Stop(0);
        v80.Animations.SimpleInspectAnim:Stop(0);
        local v81 = v80.SwingAnimations[v80.CurrentSwing];
        local l_CurrentSwing_0 = v80.CurrentSwing;
        local v83 = v80.CurrentSwing == v80.Config.Swings;
        local v84 = v83 and v80.Config.SwingLungeCooldown or v80.Config.SwingCooldown;
        v80.CurrentSwing = v80.CurrentSwing + 1 > v80.Config.Swings and 1 or v80.CurrentSwing + 1;
        v80.TimeSwingCooldownEnded = os.clock() + v84;
        local l_TimeSwingCooldownEnded_0 = v80.TimeSwingCooldownEnded;
        for _, v87 in pairs(v80.SwingAnimations) do
            v87:Stop(0);
        end;
        v81:Play(0);
        if l_Experiments_0.ClKnifeLungeRework.Value and v83 then
            v80:LungeForward();
        end;
        local l_FirstChild_1 = v80.weaponTool.ToolHandle.SoundPoint:FindFirstChild(string.format("Swing%03i", l_CurrentSwing_0));
        if l_FirstChild_1 then
            v20:SetSoundGroup(l_FirstChild_1, l_SoundService_0.Game.World.Weapons.Melee.Swing, v80.weaponTool.ToolHandle.SoundPoint.CFrame.Position);
            l_FirstChild_1:Play();
        end;
        local v89 = buffer.create(1);
        buffer.writeu8(v89, 0, l_CurrentSwing_0);
        local v90 = false;
        local v91, v92 = v80:SwingRaycast();
        if v91 then
            local l_Humanoid_2 = v91.Instance.Parent:FindFirstChild("Humanoid");
            if l_Humanoid_2 then
                if (l_Humanoid_2.Parent.Parent ~= l_LocalPlayer_0.Character.Parent or not v15.CurrentMatch or not v15.CurrentMatch.Arena) and l_Humanoid_2.Parent.Parent ~= workspace.Debris.Ragdolls then
                    local v94 = false;
                    local v95 = if v83 then v80.Config.Damage.Lunge else v80.Config.Damage.Default;
                    v94 = l_Humanoid_2.Health - v95 <= 0;
                    v9:VisualizeCharacterHitEffect(v94, v91.Position, "Melee");
                    v8:Hitmarker(v83, v94, v94 and 0.6 or 1);
                    v9:DmgIndicator(v91.Position, v83 and v80.Config.Damage.Lunge or v80.Config.Damage.Default);
                    if not v94 then
                        v9:DamageHighlight(l_Humanoid_2.Parent, false);
                    end;
                    v90 = true;
                    l_Remotes_0.Weapons.Melee.Swing:FireServer(workspace:GetServerTimeNow(), l_Humanoid_2, v89);
                end;
            elseif not v92 then
                local v96 = nil;
                if v91.Instance:HasTag("Glass") and not v91.Instance:GetAttribute("broken") then
                    v96 = v16:GlassReplicate_NewId({
                        v91.Instance
                    });
                    v16:BreakGlass(v91.Instance, v91.Position, workspace.CurrentCamera.CFrame.LookVector);
                end;
                if not v96 then

                end;
                v90 = true;
                l_Remotes_0.Weapons.Melee.Swing:FireServer(workspace:GetServerTimeNow(), v91.Position, v10.writeSmallUnitVector3(v91.Normal), v89, if v96 then {
                    i = v96, 
                    d = workspace.CurrentCamera.CFrame.LookVector, 
                    n = v91.Instance.Name
                } else nil);
            end;
        end;
        if not v90 then
            l_Remotes_0.Weapons.Melee.Swing:FireServer(workspace:GetServerTimeNow(), v89);
        end;
        task.delay(v84 + v80.Config.TimeBeforeSwingReset, function() --[[ Line: 575 ]]
            -- upvalues: l_TimeSwingCooldownEnded_0 (copy), v80 (copy)
            if l_TimeSwingCooldownEnded_0 == v80.TimeSwingCooldownEnded then
                v80.CurrentSwing = 1;
            end;
        end);
        return v84;
    end;
end;
v6.Inspect = function(v97) --[[ Line: 584 ]] --[[ Name: Inspect ]]
    -- upvalues: v12 (copy), l_Inspect_0 (copy), v8 (copy), v19 (copy)
    if v97.Animations.InspectAnim.IsPlaying or v97.Animations.SimpleInspectAnim.IsPlaying then
        return;
    elseif v97.MB1Swinging then
        return;
    elseif not v12.CurrentCharacterActive or not v12.CurrentCharacterActive.Character or v12.CurrentCharacterActive.Dead then
        return;
    else
        l_Inspect_0:FireServer(true);
        if v97.CurVM then
            task.spawn(v97.CurVM.SetBobbingEnabled, v97.CurVM, true);
        end;
        v12.CurrentCharacterActive.Character.Humanoid:SetAttribute("Inspecting", true);
        v8:Visible(false);
        v97.Animations[v19.Settings.SimpleInspects and "SimpleInspectAnim" or "InspectAnim"]:Play();
        return;
    end;
end;
v6.SprintAnimation = function(v98, v99, v100) --[[ Line: 598 ]] --[[ Name: SprintAnimation ]]
    -- upvalues: v12 (copy)
    if v98.CurVM and not v98.Animations.InspectAnim.IsPlaying and not v98.Animations.SimpleInspectAnim.IsPlaying then
        task.spawn(v98.CurVM.SetBobbingEnabled, v98.CurVM, not v99);
    end;
    if v98.Config.NoSprintTransition then
        v100 = true;
    end;
    if v99 then
        if v98.Animations.SprintingAnim.IsPlaying or not v98.Config.NoSprintTransition and v98.Animations.SprintInAnim.IsPlaying then
            return;
        else
            v98.SprintAnimInitiatedCnt = v98.SprintAnimInitiatedCnt + 1;
            local l_SprintAnimInitiatedCnt_0 = v98.SprintAnimInitiatedCnt;
            if v100 then
                v98.Animations.SprintingAnim:Play(nil, nil, v98.Config.SprintSpeed or 1);
                return;
            else
                v98.Animations.SprintInAnim:Play();
                v98.Animations.SprintInAnim:AdjustSpeed(v98.Config.SprintInTransitionTime ^ (-1));
                task.delay(v98.Animations.SprintInAnim.Length * v98.Config.SprintInTransitionTime - 0.1, function() --[[ Line: 620 ]]
                    -- upvalues: l_SprintAnimInitiatedCnt_0 (copy), v98 (copy), v12 (ref)
                    if l_SprintAnimInitiatedCnt_0 ~= v98.SprintAnimInitiatedCnt or not v12.CurrentCharacterActive or not v12.CurrentCharacterActive.Character or v12.CurrentCharacterActive.Dead or v98.weaponTool.Parent ~= v12.CurrentCharacterActive.Character then
                        return;
                    else
                        v98.Animations.SprintingAnim:Play(nil, nil, v98.Config.SprintSpeed or 1);
                        return;
                    end;
                end);
                return;
            end;
        end;
    elseif not v98.Config.NoSprintTransition and not v98.Animations.SprintingAnim.IsPlaying and not v98.Animations.SprintInAnim.IsPlaying then
        return;
    else
        v98.SprintAnimInitiatedCnt = v98.SprintAnimInitiatedCnt + 1;
        local v102 = not v100 and v98.Animations.SprintingAnim.IsPlaying;
        if v98.Animations.SprintInAnim then
            v98.Animations.SprintInAnim:Stop();
            v98.Animations.SprintingAnim:Stop(v98.Config.SprintOutTransitionTime);
        end;
        if v102 then
            v98.Animations.SprintOutAnim:Play();
            v98.Animations.SprintOutAnim:AdjustSpeed(v98.Config.SprintOutTransitionTime ^ (-1));
        end;
        return;
    end;
end;
v6.Unequip = function(v103) --[[ Line: 653 ]] --[[ Name: Unequip ]]
    -- upvalues: v18 (copy), l_ClEditingMobileHUD_0 (copy), v17 (copy), v13 (copy), v8 (copy), l_ContextActionService_0 (copy)
    v103.Equipping = false;
    v103.MB1Swinging = false;
    v103.ReadyingThrow = false;
    v103.CanThrow = false;
    v103.Throwing = false;
    table.clear(v103.BufferedInputs);
    v18:ToggleAimAssist(false);
    if not l_ClEditingMobileHUD_0.Value then
        v17.MobileControls.Knife.Visible = false;
    end;
    v103.MobileButtonsConnectionsMaid:CleanUp();
    v13:ChangeWS(-v103.Config.WalkspeedModifier);
    v8:Deactivate();
    l_ContextActionService_0:UnbindAction("SwingMelee");
    l_ContextActionService_0:UnbindAction("InspectMelee");
    v103:UnequipViewmodel();
    for _, v105 in pairs(v103.Animations) do
        v105:Stop();
    end;
    for _, v107 in pairs(v103.SwingAnimations) do
        v107:Stop();
    end;
end;
v6.Destroy = function(v108) --[[ Line: 684 ]] --[[ Name: Destroy ]]
    v108.ConnectionsMaid:CleanUp();
    v108:Unequip();
end;
return v6;