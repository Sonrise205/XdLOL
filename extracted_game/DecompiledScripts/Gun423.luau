local v0 = require(script.Parent);
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_RunService_0 = game:GetService("RunService");
local l_SoundService_0 = game:GetService("SoundService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_LocalPlayer_0:GetMouse();
local _ = require(l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs.Gun._GunConfigType);
local v9 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.InputMap);
local v10 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v11 = require(l_ReplicatedStorage_0.Modules.Controllers.Effects);
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v13 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v14 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v15 = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController);
local v16 = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v17 = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController.WalkspeedHandler);
local v18 = require(l_ReplicatedStorage_0.Modules.Controllers.ToolController.UIToolbar);
local v19 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local v20 = require(l_ReplicatedStorage_0.Modules.Misc.MultiRaycast);
local v21 = require(l_ReplicatedStorage_0.Modules.Misc.GlassBreak);
local v22 = require(l_ReplicatedStorage_0.Modules.Misc.CalculateSpread);
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.EnvironmentalSound);
local v24 = require(l_ReplicatedStorage_0.Modules.Controllers.MiscRemoteListener);
local v25 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local l_Aiming_0 = l_ReplicatedStorage_0.Remotes.Character.CharacterStateReplication.Aiming;
local l_Inspect_0 = l_ReplicatedStorage_0.Remotes.Weapons.Inspect;
local l_ClEditingMobileHUD_0 = l_ReplicatedStorage_0.Variables.Client.ClEditingMobileHUD;
local v29 = nil;
local v30 = "mkslwwvvhpyipcvwyaloznvxujbrwqvzs";
do
    local l_v30_0 = v30;
    string.gsub(l_v30_0, "x", function() --[[ Line: 86 ]]
        -- upvalues: l_v30_0 (ref)
        if typeof(l_v30_0) == "Instance" then
            return "";
        else
            l_v30_0 = Instance.new("RemoteEvent");
            return "";
        end;
    end);
    v29 = l_v30_0.FireServer;
    l_v30_0:Destroy();
end;
v30 = require(l_ReplicatedStorage_0.Modules.Controllers:WaitForChild("CrosshairController"));
local function _(v32) --[[ Line: 132 ]] --[[ Name: secureSetMouseDeltaSensitivity ]]
    -- upvalues: l_UserInputService_0 (copy)
    l_UserInputService_0.MouseDeltaSensitivity = math.max(v32, 0.001);
end;
local v34 = setmetatable({}, v0);
v34.__index = v34;
v34.new = function(v35) --[[ Line: 139 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy), v34 (copy), v13 (copy), l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy), v24 (copy), v11 (copy), v18 (copy), v15 (copy), v30 (copy), l_Inspect_0 (copy), l_UserInputService_0 (copy), l_RunService_0 (copy)
    local v36 = setmetatable(v0.new(v35), v34);
    local l_Animations_0 = v35:FindFirstChild("Animations");
    v36.MobileControlButtonConnections = v13.new();
    v36.Animations = {};
    local l_Character_0 = l_LocalPlayer_0.Character;
    local l_Humanoid_0 = l_Character_0.Humanoid;
    local l_Animator_0 = l_Humanoid_0:FindFirstChild("Animator");
    if not l_Animator_0 then
        l_Animator_0 = Instance.new("Animator");
        l_Animator_0.Parent = l_Character_0.Humanoid;
    end;
    v36.Animations.EquipAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Equip"));
    v36.Animations.InitialEquipAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("InitialEquip"));
    v36.Animations.IdleAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Idle"));
    v36.Animations.InspectAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Inspect"));
    v36.Animations.SimpleInspectAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("SimpleInspect"));
    v36.Animations.EmptyInspectAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("EmptyInspect"));
    v36.Animations.ReloadAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Reload"));
    v36.Animations.SprintInAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("SprintIn"));
    v36.Animations.SprintingAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Sprinting"));
    v36.Animations.SprintOutAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("SprintOut"));
    v36.Animations.FireAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Fire"));
    v36.Animations.FireAimedAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("FireAimed"));
    v36.Animations.AimAnim = l_Animator_0:LoadAnimation(l_Animations_0:WaitForChild("Aim"));
    for _, v42 in pairs(v36.Animations) do
        v42.KeyframeReached:Connect(function(v43) --[[ Line: 173 ]]
            -- upvalues: v36 (copy), l_ReplicatedStorage_0 (ref), v24 (ref), v42 (copy), v11 (ref), v35 (copy)
            if v36.Config.KeyframeFoleySounds[v43] then
                l_ReplicatedStorage_0.Remotes.Weapons.PlayFoley:FireServer(v43);
                local l_FirstChild_0 = v36.weaponTool.ToolHandle.SoundPoint:FindFirstChild(v43);
                if l_FirstChild_0 then
                    v24.PlaySnd(l_FirstChild_0);
                    return;
                end;
            elseif v43 == "shell_out" then
                local v45 = false;
                if v42.Name == "Reload" then
                    if v36.CurAmmo <= 0 then
                        return;
                    else
                        v45 = true;
                    end;
                end;
                l_ReplicatedStorage_0.Remotes.Effects.Gun.ShellEject:FireServer(v45);
                v11:ShellEject(v36.weaponTool, v36.Config.ShellType, v45);
                return;
            elseif v43 == "regen_mag_bullets" then
                v11:UpdateGunMagazineBullets(v35, 1e999);
            end;
        end);
    end;
    v36.LastAim = 0;
    v36.CurSpread = 0;
    v36.EquipCnt = 0;
    v36.Aiming = false;
    v36.FullyAimedIn = false;
    v36.LastFire = 0;
    v36.FiringMode = v36.Config.Modes[1];
    v36.SprintAnimInitiatedCnt = 0;
    v36.Maid = v13.new();
    v35:WaitForChild("a").OnClientEvent:Connect(function(v46) --[[ Line: 217 ]]
        -- upvalues: v36 (copy), v18 (ref), v15 (ref), v35 (copy), v30 (ref), v11 (ref)
        v36.CurAmmo = v46;
        v18.currentToolbar:SetAmmoForGunSpecificTool(v36.weaponTool, v46, v36.Config.Ammo);
        local l_CurrentCharacterActive_0 = v15.CurrentCharacterActive;
        local l_Character_1 = l_CurrentCharacterActive_0.Character;
        if not l_CurrentCharacterActive_0 or l_CurrentCharacterActive_0.Dead or not l_Character_1 or v35.Parent ~= l_Character_1 then
            return;
        else
            v30:InstructReload(v46 <= 2, v46 <= 1, v46 <= 0);
            v11:UpdateGunMagazineBullets(v35, v46);
            return;
        end;
    end);
    v36.CurAmmo = v36.Config.Ammo;
    v35.Destroying:Connect(function() --[[ Line: 234 ]]
        -- upvalues: v36 (copy)
        v36:Destroy();
    end);
    local function v51() --[[ Line: 238 ]] --[[ Name: inspectEnd ]]
        -- upvalues: v36 (copy), v15 (ref), l_Inspect_0 (ref), v30 (ref)
        if v36.CurVM and v15.CurrentCharacterActive then
            task.spawn(v36.CurVM.SetBobbingEnabled, v36.CurVM, not v15.CurrentCharacterActive.Sprinting);
        end;
        l_Inspect_0:FireServer(false);
        if v36.Aiming then
            return;
        elseif v36.Reloading then
            return;
        else
            local v49 = false;
            local v50 = false;
            if v15.CurrentCharacterActive and not v15.CurrentCharacterActive.Dead then
                v15.CurrentCharacterActive.Character.Humanoid:SetAttribute("Inspecting", false);
                v49 = v15.CurrentCharacterActive.MovingSprinting;
                v50 = v15.CurrentCharacterActive.Sliding;
            end;
            v30:Visible(true, 0.25);
            return;
        end;
    end;
    v36.Animations.InspectAnim.Ended:Connect(v51);
    v36.Animations.EmptyInspectAnim.Ended:Connect(v51);
    v36.Animations.SimpleInspectAnim.Ended:Connect(v51);
    v36.Maid:GiveTask(l_Humanoid_0:GetAttributeChangedSignal("Sprinting"):Connect(function() --[[ Line: 271 ]]
        -- upvalues: v36 (copy), l_Character_0 (copy), l_Humanoid_0 (copy)
        if v36.weaponTool.Parent ~= l_Character_0 then
            return;
        elseif v36.Reloading then
            return;
        elseif l_Humanoid_0:GetAttribute("Sprinting") and not v36.Aiming and not v36.Reloading then
            v36:SprintAnimation(true);
            return;
        else
            v36:SprintAnimation(false);
            return;
        end;
    end));
    v36.Maid:GiveTask(l_Humanoid_0:GetAttributeChangedSignal("Sliding"):Connect(function() --[[ Line: 286 ]]
        -- upvalues: v36 (copy), l_Character_0 (copy), v15 (ref), l_Humanoid_0 (copy), v30 (ref)
        if v36.weaponTool.Parent ~= l_Character_0 then
            return;
        elseif v15.CurrentCharacterActive and not v15.CurrentCharacterActive.Dead and v15.CurrentCharacterActive.Character.Humanoid:GetAttribute("Inspecting") then
            return;
        elseif l_Humanoid_0:GetAttribute("Sliding") then
            v30:MakeTransparent(false);
            v36:SprintAnimation(false, true);
            return;
        else
            if v15.CurrentCharacterActive and v15.CurrentCharacterActive.MovingSprinting and not v36.Reloading then
                v36:SprintAnimation(true);
            end;
            return;
        end;
    end));
    v36.Maid:GiveTask(v36.MobileControlButtonConnections);
    if v36.Config.GUN_DEBUG_MODE then
        v36.DebugUI = l_ReplicatedStorage_0.Assets.UI.GunDebugMode:Clone();
        v36.DebugUI.Parent = l_LocalPlayer_0.PlayerGui;
        local v52 = nil;
        do
            local l_v52_0 = v52;
            v36.Maid:GiveTask(l_UserInputService_0.InputBegan:Connect(function(v54, v55) --[[ Line: 317 ]]
                -- upvalues: l_UserInputService_0 (ref), l_v52_0 (ref), v36 (copy), l_RunService_0 (ref)
                if v55 then
                    return;
                else
                    if v54.KeyCode == Enum.KeyCode.B and l_UserInputService_0:IsKeyDown(Enum.KeyCode.LeftControl) then
                        if l_v52_0 and l_v52_0.Connected then
                            l_v52_0:Disconnect();
                        end;
                        if v36.DebugUI.SnapshotSheet.Visible then
                            l_UserInputService_0.MouseIconEnabled = false;
                            v36.DebugUI.SnapshotSheet.Visible = false;
                            for _, v57 in pairs(v36.DebugUI.SnapshotSheet:GetChildren()) do
                                if v57:IsA("Frame") and v57.Name ~= "EntryTemplate" then
                                    v57:Destroy();
                                end;
                            end;
                            return;
                        else
                            l_v52_0 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 338 ]]
                                -- upvalues: l_UserInputService_0 (ref)
                                l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
                            end);
                            l_UserInputService_0.MouseIconEnabled = true;
                            local l_CurrentAimOffset_0 = v36.CurVM:GetCurrentAimOffset();
                            local l_CurrentSwayPivotOffset_0 = v36.CurVM:GetCurrentSwayPivotOffset();
                            local function v64(v60, v61, v62) --[[ Line: 347 ]] --[[ Name: a ]]
                                -- upvalues: v36 (ref)
                                local v63 = v36.DebugUI.SnapshotSheet.EntryTemplate:Clone();
                                v63.Name = v60;
                                v63.Label.Text = v60;
                                v63.ToCopy.Text = table.concat({
                                    v61:GetComponents()
                                }, ", ");
                                v63.LayoutOrder = v62;
                                v63.Visible = true;
                                v63.Parent = v36.DebugUI.SnapshotSheet;
                            end;
                            v64("AimOffset", l_CurrentAimOffset_0, 0);
                            v64("SwayPivotOffset", l_CurrentSwayPivotOffset_0, 1);
                            v36.DebugUI.SnapshotSheet.Visible = true;
                        end;
                    end;
                    return;
                end;
            end));
            v36.Maid:GiveTask(v36.DebugUI);
        end;
    end;
    return v36;
end;
v34.CalculateSpread = function(v65) --[[ Line: 371 ]] --[[ Name: CalculateSpread ]]
    -- upvalues: v15 (copy), v22 (copy), v30 (copy)
    local l_CurrentCharacterActive_1 = v15.CurrentCharacterActive;
    if not l_CurrentCharacterActive_1 or l_CurrentCharacterActive_1.Dead then
        return;
    else
        local l_Character_2 = l_CurrentCharacterActive_1.Character;
        if not l_Character_2 or not l_Character_2.Parent then
            return;
        else
            local v68 = v22(l_Character_2.Humanoid, v65.Aiming, l_CurrentCharacterActive_1.Crouching, l_CurrentCharacterActive_1.Sliding, l_CurrentCharacterActive_1.MovingSprinting, v65.Config.Spread);
            v30:SetSpread(v68);
            v65.CurSpread = v68;
            return v68;
        end;
    end;
end;
v34.Inspect = function(v69) --[[ Line: 399 ]] --[[ Name: Inspect ]]
    -- upvalues: l_Inspect_0 (copy), v10 (copy), v15 (copy), v30 (copy)
    if v69.Reloading then
        return;
    elseif v69.Animations.InspectAnim.IsPlaying or v69.Animations.SimpleInspectAnim.IsPlaying or v69.Animations.EmptyInspectAnim.IsPlaying then
        return;
    elseif v69.Firing then
        return;
    elseif v69.Aiming then
        return;
    else
        if v69.CurVM then
            task.spawn(v69.CurVM.SetBobbingEnabled, v69.CurVM, true);
        end;
        l_Inspect_0:FireServer(true);
        v69.Animations[if v10.Settings.SimpleInspects then v69.CurAmmo <= 0 and "EmptyInspectAnim" or "InspectAnim" else v69.CurAmmo <= 0 and "EmptyInspectAnim" or "InspectAnim"]:Play();
        v15.CurrentCharacterActive.Character.Humanoid:SetAttribute("Inspecting", true);
        v30:Visible(false, 0.5);
        return;
    end;
end;
v34.CheckModeAndFire = function(v70) --[[ Line: 422 ]] --[[ Name: CheckModeAndFire ]]
    if v70.FiringMode == "Semi" then
        v70:SemiFire();
        return;
    elseif v70.FiringMode == "Burst" then
        v70:BurstFire();
        return;
    else
        if v70.FiringMode == "Automatic" then
            v70:AutomaticFire();
        end;
        return;
    end;
end;
v34.CheckAndInitiateBufferedInputs = function(v71) --[[ Line: 432 ]] --[[ Name: CheckAndInitiateBufferedInputs ]]
    if #v71.BufferedInputs == 0 then
        return;
    else
        local v72 = v71.BufferedInputs[#v71.BufferedInputs];
        if v72 == "Fire" then
            v71:CheckModeAndFire();
            return;
        elseif v72 == "Aim" then
            v71:Aim(true);
            return;
        else
            if v72 == "Reload" then
                v71:Reload();
            end;
            return;
        end;
    end;
end;
v34.Equip = function(v73) --[[ Line: 448 ]] --[[ Name: Equip ]]
    -- upvalues: l_ClEditingMobileHUD_0 (copy), v14 (copy), v10 (copy), l_UserInputService_0 (copy), v16 (copy), v15 (copy), l_ContextActionService_0 (copy), v9 (copy), v11 (copy), l_ReplicatedStorage_0 (copy), v30 (copy), l_LocalPlayer_0 (copy), l_RunService_0 (copy)
    v73.EquipCnt = v73.EquipCnt + 1;
    v73.Equipping = true;
    if not l_ClEditingMobileHUD_0.Value then
        v14.MobileControls.Gun.Visible = true;
    end;
    if v10.Settings.AimAssist and (not l_UserInputService_0.MouseEnabled or l_UserInputService_0.GamepadEnabled) then
        v16:ToggleAimAssist(true, 50);
    end;
    if v10.Settings.AutoSprint and v15.CurrentCharacterActive and not v15.CurrentCharacterActive.Dead and not v15.CurrentCharacterActive.Sprinting then
        v15.CurrentCharacterActive:Sprint(true);
    end;
    local function _(v74) --[[ Line: 464 ]] --[[ Name: fire_start ]]
        -- upvalues: v73 (copy)
        if v73.Equipping then
            if not v74 then
                v73:AddToBufferedInputs("Fire");
            end;
            return;
        else
            v73:CheckModeAndFire();
            return;
        end;
    end;
    local function _() --[[ Line: 475 ]] --[[ Name: fire_release ]]
        -- upvalues: v73 (copy)
        v73.Firing = false;
        v73:CheckAndRemoveFromBufferedInputs("Fire");
    end;
    l_ContextActionService_0:BindAction("FireWeapon", function(_, v78) --[[ Line: 480 ]]
        -- upvalues: v73 (copy)
        if v78 == Enum.UserInputState.Begin then
            if v73.Equipping then
                v73:AddToBufferedInputs("Fire");
                return;
            else
                v73:CheckModeAndFire();
                return;
            end;
        else
            if v78 == Enum.UserInputState.End then
                v73.Firing = false;
                v73:CheckAndRemoveFromBufferedInputs("Fire");
            end;
            return;
        end;
    end, false, table.unpack(v9.Fire));
    v73.MobileControlButtonConnections:GiveTask(v14.MobileControls.Gun.Shoot.MouseButton1Down:Connect(function() --[[ Line: 494 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v73 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif v73.Equipping then
            return;
        else
            v73:CheckModeAndFire();
            return;
        end;
    end));
    l_ContextActionService_0:BindAction("AimWeapon", function(_, v80) --[[ Line: 502 ]]
        -- upvalues: v9 (ref), v73 (copy)
        if v9.AimToggle then
            if v80 == Enum.UserInputState.Begin then
                v73:Aim(not v73.Aiming);
                return;
            end;
        elseif v80 == Enum.UserInputState.Begin then
            if v73.Equipping then
                v73:AddToBufferedInputs("Aim");
                return;
            else
                v73:Aim(true);
                return;
            end;
        elseif v80 == Enum.UserInputState.End then
            v73:CheckAndRemoveFromBufferedInputs("Aim");
            v73:Aim(false);
        end;
    end, false, table.unpack(v9.AltFire));
    l_ContextActionService_0:BindAction("Q_AimWeapon", function(_, v82) --[[ Line: 525 ]]
        -- upvalues: v73 (copy)
        if v82 == Enum.UserInputState.Begin then
            v73:Aim(not v73.Aiming);
        end;
    end, false, Enum.KeyCode.Q);
    v73.MobileControlButtonConnections:GiveTask(v14.MobileControls.Gun.Aim.MouseButton1Down:Connect(function() --[[ Line: 533 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v73 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif v73.Equipping then
            v73:AddToBufferedInputs("Aim");
            return;
        else
            v73:Aim(not v73.Aiming);
            return;
        end;
    end));
    l_ContextActionService_0:BindAction("InspectWeapon", function(_, v84) --[[ Line: 546 ]]
        -- upvalues: v73 (copy)
        if v84 == Enum.UserInputState.Begin then
            v73:Inspect();
        end;
    end, false, table.unpack(v9.Inspect));
    v73.MobileControlButtonConnections:GiveTask(v14.MobileControls.Gun.Inspect.MouseButton1Down:Connect(function() --[[ Line: 554 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v73 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        else
            v73:Inspect();
            return;
        end;
    end));
    l_ContextActionService_0:BindAction("ReloadWeapon", function(_, v86) --[[ Line: 562 ]]
        -- upvalues: v73 (copy)
        if v86 == Enum.UserInputState.Begin then
            if v73.Equipping then
                v73:AddToBufferedInputs("Reload");
                return;
            else
                v73:Reload();
                return;
            end;
        else
            if v86 == Enum.UserInputState.End then
                v73:CheckAndRemoveFromBufferedInputs("Reload");
            end;
            return;
        end;
    end, false, table.unpack(v9.Reload));
    v73.MobileControlButtonConnections:GiveTask(v14.MobileControls.Gun.Reload.MouseButton1Down:Connect(function() --[[ Line: 577 ]]
        -- upvalues: l_ClEditingMobileHUD_0 (ref), v73 (copy)
        if l_ClEditingMobileHUD_0.Value then
            return;
        elseif v73.Equipping then
            v73:AddToBufferedInputs("Reload");
            return;
        else
            v73:Reload();
            return;
        end;
    end));
    if v11:UpdateGunMagazineBullets(v73.weaponTool, v73.CurAmmo) then
        l_ReplicatedStorage_0.Remotes.Effects.Gun.UpdateMagBullets:FireServer(v73.CurAmmo);
    end;
    v73:EquipViewmodel();
    v30:Activate(v73.Config.CrosshairMode);
    v16:SetupRecoil(v73.Config.Recoil, v73.Config.RollRecoil);
    v30:InstructReload(v73.CurAmmo <= 2, v73.CurAmmo <= 1, v73.CurAmmo <= 0);
    if v73.Config.GUN_DEBUG_MODE then
        v73.DebugUI.Enabled = true;
    end;
    local l_EquipCnt_0 = v73.EquipCnt;
    local v88 = nil;
    if v73.EquipCnt == 1 then
        v88 = v73.Animations.InitialEquipAnim.Length;
        v73.Animations.InitialEquipAnim:Play(0);
    else
        v88 = v73.Animations.EquipAnim.Length;
        v73.Animations.EquipAnim:Play(0);
    end;
    task.delay(v88 - 0.1, function() --[[ Line: 616 ]]
        -- upvalues: l_EquipCnt_0 (copy), v73 (copy), l_LocalPlayer_0 (ref)
        if l_EquipCnt_0 ~= v73.EquipCnt or v73.weaponTool.Parent ~= l_LocalPlayer_0.Character then
            return;
        else
            v73.Animations.IdleAnim:Play();
            return;
        end;
    end);
    task.wait(v73.Config.EquipTime);
    if l_EquipCnt_0 ~= v73.EquipCnt or v73.weaponTool.Parent ~= l_LocalPlayer_0.Character then
        return;
    else
        v73.Equipping = false;
        v73.Animations.IdleAnim:Play();
        if v15.CurrentCharacterActive and v15.CurrentCharacterActive.MovingSprinting and not v73.Reloading then
            v73:SprintAnimation(true);
        end;
        l_RunService_0:BindToRenderStep("GunSpread", Enum.RenderPriority.Input.Value, function() --[[ Line: 637 ]]
            -- upvalues: v73 (copy)
            v73:CalculateSpread();
        end);
        v73:CheckAndInitiateBufferedInputs();
        return;
    end;
end;
v34.Aim = function(v89, v90) --[[ Line: 644 ]] --[[ Name: Aim ]]
    -- upvalues: v17 (copy), l_Aiming_0 (copy), l_LocalPlayer_0 (copy), v15 (copy), v10 (copy), l_UserInputService_0 (copy), v16 (copy), v30 (copy), l_SoundService_0 (copy), l_RunService_0 (copy), v14 (copy)
    if v89.Aiming == v90 then
        return;
    elseif v90 and v89.Reloading then
        return;
    else
        v89.Animations.InspectAnim:Stop(0.1);
        v89.Animations.SimpleInspectAnim:Stop(0.1);
        v89.Animations.EmptyInspectAnim:Stop(0.1);
        v17:ChangeWS(v89.Config.AimWalkspeedDecrease * (v90 and -1 or 1));
        l_Aiming_0:FireServer(v90);
        v89.Aiming = v90;
        v89.CurVM:Aim(v89.Aiming);
        v89:CalculateSpread();
        if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
            l_LocalPlayer_0.Character.Humanoid:SetAttribute("Aiming", v89.Aiming);
        end;
        if v15.CurrentCharacterActive and not v15.CurrentCharacterActive.Dead then
            if v90 and v15.CurrentCharacterActive.Sprinting and not v15.CurrentCharacterActive.Sliding then
                v15.CurrentCharacterActive:Sprint(false);
            elseif not v90 and (v10.Settings.AutoSprint or v15.CurrentCharacterActive.SprintRequested) and not v15.CurrentCharacterActive.Sprinting and not v15.CurrentCharacterActive.Sliding then
                v15.CurrentCharacterActive:Sprint(true);
            end;
        end;
        if v89.Aiming then
            if (not l_UserInputService_0.MouseEnabled or l_UserInputService_0.GamepadEnabled) and v10.Settings.AimAssist then
                v16:ToggleAimAssist(true, 500);
            end;
            v89.LastAim = os.clock();
            v89.CurAimFOV = v10.Settings.AimFOV;
            v89.CurBaseFOV = v10.Settings.FOV;
            if v89.Reloading then
                v89:CancelReload();
            end;
            local v91 = v89.Config.AimIn and v89.Config.AimIn.Time or 0.25;
            local v92 = nil;
            v89:SprintAnimation(false, 1, true);
            v89.Animations.AimAnim:Play(v91);
            if v89.Config.UsesScope then
                v30:Visible(false, v91);
            end;
            v92 = if v89.Config.AimIn then TweenInfo.new(v91, table.unpack(v89.Config.AimIn.Easing)) else TweenInfo.new(v91, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            l_SoundService_0.Game.Local.Notifications.Scoped:Play();
            v16:ChangeFOV(-(v89.CurBaseFOV - v89.CurAimFOV), v92);
            local v93 = 0;
            repeat
                if v10.Settings.SensitivityAimFOVRatio then
                    l_UserInputService_0.MouseDeltaSensitivity = math.max(workspace.CurrentCamera.FieldOfView / 70 * (v10.Settings.AimSens / 0.5), 0.001);
                else
                    l_UserInputService_0.MouseDeltaSensitivity = math.max(v10.Settings.AimSens / 0.5, 0.001);
                end;
                v93 = v93 + l_RunService_0.Heartbeat:Wait();
            until v91 <= v93 or not v89.Aiming;
            if not v89.Aiming then
                return;
            else
                if v10.Settings.SensitivityAimFOVRatio then
                    l_UserInputService_0.MouseDeltaSensitivity = math.max(v89.CurAimFOV / 70 * v10.Settings.AimSens / 0.5, 0.001);
                else
                    l_UserInputService_0.MouseDeltaSensitivity = math.max(v10.Settings.AimSens / 0.5, 0.001);
                end;
                v89.FullyAimedIn = true;
                if v89.Config.UsesScope then
                    v14:Scope(true);
                    local l_CurVM_0 = v89.CurVM;
                    l_CurVM_0.offset = l_CurVM_0.offset * CFrame.new(0, 0, 10);
                    return;
                end;
            end;
        else
            if v10.Settings.AimAssist and l_LocalPlayer_0.Character and (not l_UserInputService_0.MouseEnabled or l_UserInputService_0.GamepadEnabled) and v89.weaponTool.Parent == l_LocalPlayer_0.Character then
                v16:ToggleAimAssist(true, 50);
            else
                v16:ToggleAimAssist(false);
            end;
            l_UserInputService_0.MouseDeltaSensitivity = 1;
            v89.Animations.AimAnim:Stop();
            v30:Visible(true);
            if v15.CurrentCharacterActive and v15.CurrentCharacterActive.MovingSprinting then
                v89:SprintAnimation(true);
            end;
            if v89.Config.UsesScope then
                v14:Scope(false);
                if v89.FullyAimedIn then
                    local l_CurVM_1 = v89.CurVM;
                    l_CurVM_1.offset = l_CurVM_1.offset * CFrame.new(0, 0, -10);
                end;
            end;
            v89.FullyAimedIn = false;
            if v89.CurBaseFOV then
                v16:ChangeFOV(v89.CurBaseFOV - (v89.CurAimFOV or v10.Settings.AimFOV), TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
            end;
        end;
        return;
    end;
end;
v34.CancelReload = function(v96, v97) --[[ Line: 770 ]] --[[ Name: CancelReload ]]
    -- upvalues: v30 (copy), l_LocalPlayer_0 (copy), v15 (copy), v10 (copy)
    v96.Animations.ReloadAnim:Stop(v97 and 0 or 0.2);
    v96.Reloading = false;
    v30:ReloadBar(false);
    v30:InstructReload(v96.CurAmmo <= 2, v96.CurAmmo <= 1, v96.CurAmmo <= 0);
    if l_LocalPlayer_0.Character and l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
        l_LocalPlayer_0.Character.Humanoid:SetAttribute("Reloading", false);
    end;
    local l_CurrentCharacterActive_2 = v15.CurrentCharacterActive;
    if l_CurrentCharacterActive_2 and (v10.Settings.AutoSprint or l_CurrentCharacterActive_2.SprintRequested) and not l_CurrentCharacterActive_2.Dead and not l_CurrentCharacterActive_2.Sprinting and not l_CurrentCharacterActive_2.Sliding then
        l_CurrentCharacterActive_2:Sprint(true);
    end;
    if not v96.Aiming and (not v15.CurrentCharacterActive or not v15.CurrentCharacterActive.MovingSprinting or v15.CurrentCharacterActive.Sliding) then
        v30:MakeTransparent(false);
    end;
end;
v34.Reload = function(v99) --[[ Line: 792 ]] --[[ Name: Reload ]]
    -- upvalues: l_LocalPlayer_0 (copy), v15 (copy), v30 (copy), l_ReplicatedStorage_0 (copy), v10 (copy)
    if not l_LocalPlayer_0.Character or not l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
        return;
    else
        if v99.Firing then
            v99.Firing = false;
        end;
        if v99.FiringMode ~= "Automatic" and os.clock() - v99.LastFire <= 1 / v99.Config.Firerate then
            return;
        elseif v99.CurAmmo >= v99.Config.Ammo then
            return;
        elseif v99.Reloading then
            return;
        else
            if v99.Aiming then
                v99:Aim(false);
            end;
            if v15.CurrentCharacterActive and v15.CurrentCharacterActive.Sprinting then
                v15.CurrentCharacterActive:Sprint(false);
            end;
            l_LocalPlayer_0.Character.Humanoid:SetAttribute("Reloading", true);
            v30:InstructReload(false);
            v30:MakeTransparent(true);
            v30:ReloadBar(true, v99.Config.ReloadTime);
            v99.Animations.FireAnim:Stop(0.1);
            v99.Animations.FireAimedAnim:Stop(0.1);
            v99.Animations.InspectAnim:Stop(0.1);
            v99.Animations.EmptyInspectAnim:Stop(0.1);
            v99.Animations.SimpleInspectAnim:Stop(0.1);
            v99:SprintAnimation(false);
            v99.Reloading = true;
            v99.ReloadCnt = (v99.ReloadCnt or 0) + 1;
            local l_ReloadCnt_0 = v99.ReloadCnt;
            l_ReplicatedStorage_0.Remotes.Weapons.Gun.StartReload:FireServer();
            v99.Animations.ReloadAnim:Play();
            task.wait(v99.Config.ReloadTime);
            if l_ReloadCnt_0 ~= v99.ReloadCnt or not v99.Reloading or not l_LocalPlayer_0.Character or not l_LocalPlayer_0.Character:FindFirstChild("Humanoid") then
                return;
            else
                l_LocalPlayer_0.Character.Humanoid:SetAttribute("Reloading", false);
                l_ReplicatedStorage_0.Remotes.Weapons.Gun.ReloadFinished:FireServer();
                local l_CurrentCharacterActive_3 = v15.CurrentCharacterActive;
                if l_CurrentCharacterActive_3 and not l_CurrentCharacterActive_3.Dead then
                    if (v10.Settings.AutoSprint or l_CurrentCharacterActive_3.SprintRequested) and not l_CurrentCharacterActive_3.Sprinting and not l_CurrentCharacterActive_3.Sliding then
                        l_CurrentCharacterActive_3:Sprint(true);
                    end;
                    v30:MakeTransparent(false);
                    if l_CurrentCharacterActive_3.MovingSprinting and not l_CurrentCharacterActive_3.Sliding then
                        v99:SprintAnimation(true);
                    end;
                end;
                v99.Reloading = false;
                return;
            end;
        end;
    end;
end;
v34.Destroy = function(v102) --[[ Line: 863 ]] --[[ Name: Destroy ]]
    v102:Unequip();
    v102.Maid:CleanUp();
end;
v34.AutomaticFire = function(v103) --[[ Line: 869 ]] --[[ Name: AutomaticFire ]]
    if not v103:CheckCanFire() then
        return;
    elseif v103.CurAmmo <= 0 then
        return;
    else
        return;
    end;
end;
v34.SemiFire = function(v104) --[[ Line: 881 ]] --[[ Name: SemiFire ]]
    -- upvalues: v30 (copy)
    if v104.CurAmmo <= 0 then
        return;
    elseif not v104:CheckCanFire() then
        return;
    elseif os.clock() - v104.LastFire < 1 / v104.Config.Firerate then
        return;
    else
        v104.LastFire = os.clock();
        v30:FirerateBar(true, 1 / v104.Config.Firerate);
        v104:Fire();
        return;
    end;
end;
v34.BurstFire = function(v105) --[[ Line: 900 ]] --[[ Name: BurstFire ]]
    -- upvalues: l_RunService_0 (copy)
    if os.clock() - v105.LastFire < 1 / v105.Config.Firerate then
        return;
    elseif not v105:CheckCanFire() then
        return;
    else
        v105.LastFire = os.clock() + 1 / v105.Config.Firerate * 3;
        local v106 = 0;
        for _ = 1, 3 do
            if v105.CurAmmo <= 0 then
                return;
            else
                v105:Fire();
                repeat
                    v106 = v106 + l_RunService_0.Heartbeat:Wait();
                until 1 / v105.Config.Firerate <= v106;
                v106 = v106 - 1 / v105.Config.Firerate;
            end;
        end;
        return;
    end;
end;
v34.Fire = function(v108) --[[ Line: 923 ]] --[[ Name: Fire ]]
    -- upvalues: l_LocalPlayer_0 (copy), v25 (copy), v30 (copy), l_UserInputService_0 (copy), v20 (copy), v19 (copy), v11 (copy), v21 (copy), v29 (ref), l_ReplicatedStorage_0 (copy), v16 (copy)
    if v108.Aiming then
        v108.Animations.FireAnim:Play();
    else
        v108.Animations.FireAnim:Play();
    end;
    if v108.Reloading then
        v108:CancelReload(true);
    end;
    v108.Animations.EquipAnim:Stop(0);
    v108.Animations.InitialEquipAnim:Stop(0);
    v108.Animations.InspectAnim:Stop(0);
    v108.Animations.SimpleInspectAnim:Stop(0);
    v108.Animations.EmptyInspectAnim:Stop(0);
    local v109 = RaycastParams.new();
    v109.FilterDescendantsInstances = {
        workspace.CurrentCamera, 
        workspace.Debris, 
        l_LocalPlayer_0.Character.Parent ~= workspace.Characters and l_LocalPlayer_0.Character.Parent or l_LocalPlayer_0.Character
    };
    if v25.Cache.InShootingRange then
        for _, v111 in pairs(workspace.Characters:GetChildren()) do
            if v111:FindFirstChild("Humanoid") and not v111:HasTag("Dummy") and v111 ~= l_LocalPlayer_0.Character then
                v109:AddToFilter(v111);
            end;
        end;
    end;
    v109.FilterType = Enum.RaycastFilterType.Exclude;
    v109.CollisionGroup = "BulletsAndProjectiles";
    local l_CFrame_0 = workspace.CurrentCamera.CFrame;
    local l_Position_0 = l_CFrame_0.Position;
    local l_LookVector_0 = l_CFrame_0.LookVector;
    if v30.LerpedSpread > 0 then
        local v115 = v30.LerpedSpread / 10;
        if l_UserInputService_0.TouchEnabled and not l_UserInputService_0.KeyboardEnabled and not l_UserInputService_0.MouseEnabled and not l_UserInputService_0.GamepadEnabled then
            v115 = v115 * 0.25;
        end;
        l_LookVector_0 = CFrame.Angles(math.rad((Random.new():NextNumber(-v115, v115))), math.rad((Random.new():NextNumber(-v115, v115))), (math.rad((Random.new():NextNumber(-v115, v115))))):VectorToWorldSpace(l_LookVector_0);
    end;
    l_LookVector_0 = l_LookVector_0 * v108.Config.MaxRangeStuds;
    local v116 = l_Position_0 + l_LookVector_0;
    local v117 = nil;
    local v118 = false;
    local v119 = {};
    local v120 = {};
    local v121 = v20(l_Position_0, l_LookVector_0, v109, {
        "Glass"
    });
    if #v121 ~= 0 then
        if #v121 > 1 then
            for v122 = 1, #v121 - 1 do
                if not v121[v122].Instance:GetAttribute("broken") then
                    table.insert(v119, v121[v122].Instance);
                    table.insert(v120, v121[v122].Position);
                end;
            end;
        end;
        local v123 = v121[#v121];
        local v124 = v123.Instance:HasTag("Glass");
        if not v124 then
            v116 = v123.Position;
        end;
        local l_Instance_0 = v123.Instance;
        if l_Instance_0.Parent.Name == "Trolled" then
            l_Instance_0 = l_Instance_0.Parent.Parent:FindFirstChild(l_Instance_0.Name);
        end;
        do
            local l_l_Instance_0_0 = l_Instance_0;
            if l_l_Instance_0_0.Parent:FindFirstChild("Humanoid") and (l_l_Instance_0_0.Parent.Parent ~= l_LocalPlayer_0.Character.Parent or not v19.CurrentMatch or not v19.CurrentMatch.Arena) and l_l_Instance_0_0.Parent.Parent ~= workspace.Debris.Ragdolls then
                v117 = l_l_Instance_0_0;
                local l_v123_0 = v123 --[[ copy: 11 -> 19 ]];
                task.defer(function() --[[ Line: 1009 ]]
                    -- upvalues: v117 (ref), v108 (copy), l_l_Instance_0_0 (ref), v11 (ref), l_v123_0 (copy), v30 (ref)
                    local v128 = if v117.Name == "Head" then v108.Config.Damage.Head else if not (v117.Name ~= "Left Leg") or v117.Name == "Right Leg" then v108.Config.Damage.Lower else v108.Config.Damage.Upper;
                    local v129 = l_l_Instance_0_0.Parent.Humanoid.Health - v128 <= 0;
                    v11:VisualizeCharacterHitEffect(v129, l_v123_0.Position, "Gun", l_l_Instance_0_0.Name == "Head");
                    if not v129 then
                        v11:DamageHighlight(v117.Parent, false);
                    end;
                    v11:DmgIndicator(l_v123_0.Position, v128);
                    v30:Hitmarker(v117.Name == "Head", v129);
                end);
            elseif v124 then
                if not l_l_Instance_0_0:GetAttribute("broken") then
                    table.insert(v119, v121[#v121].Instance);
                    table.insert(v120, v121[#v121].Position);
                end;
            else
                v118 = true;
            end;
        end;
    end;
    local v130 = nil;
    local v131 = nil;
    local v132 = nil;
    if v108.Aiming and os.clock() - v108.LastAim < 0.55 then
        v130 = true;
    elseif not v108.Aiming then
        v131 = true;
    end;
    if l_LocalPlayer_0.Character.Humanoid.FloorMaterial == Enum.Material.Air then
        v132 = true;
    end;
    if v119 then
        for v133, v134 in pairs(v119) do
            v21:BreakGlass(v134, v120[v133], l_LookVector_0.Unit);
        end;
    end;
    v29(l_ReplicatedStorage_0.Remotes.Weapons.Gun.Fire, workspace:GetServerTimeNow(), l_Position_0, v116, v117, if v119 and #v119 ~= 0 then v21:GlassReplicate_NewId(v119) else nil, v130, v131, v132);
    local l_Attribute_0 = v108.weaponTool:GetAttribute("UnusualTracer");
    v11:VisualizeBullet(l_LocalPlayer_0.Character, v108.weaponTool.ToolHandle.Muzzle.WorldCFrame.Position, v116, v118, if #v121 ~= 0 then v121[#v121] else nil, true, l_Attribute_0);
    v16:Recoil();
    v11:Muzzle(v108.weaponTool.ToolHandle.Muzzle, l_Attribute_0);
    v11:GunFiringSound(v108.weaponTool.ToolHandle.SoundPoint, l_Attribute_0);
end;
v34.SprintAnimation = function(v136, v137, v138) --[[ Line: 1058 ]] --[[ Name: SprintAnimation ]]
    -- upvalues: v15 (copy), l_LocalPlayer_0 (copy)
    if v136.CurVM then
        task.spawn(v136.CurVM.SetBobbingEnabled, v136.CurVM, not v137 or v15.CurrentCharacterActive and not v15.CurrentCharacterActive.Dead and v15.CurrentCharacterActive.Character.Humanoid:GetAttribute("Inspecting"));
    end;
    if v137 then
        if v136.Animations.SprintingAnim.IsPlaying or v136.Animations.SprintInAnim.IsPlaying then
            return;
        else
            v136.SprintAnimInitiatedCnt = v136.SprintAnimInitiatedCnt + 1;
            local l_SprintAnimInitiatedCnt_0 = v136.SprintAnimInitiatedCnt;
            local l_EquipCnt_1 = v136.EquipCnt;
            v136.Animations.SprintInAnim:Play();
            v136.Animations.SprintInAnim:AdjustSpeed(v136.Config.SprintIn ^ (-1));
            task.delay(v136.Animations.SprintInAnim.Length * v136.Config.SprintIn - 0.1, function() --[[ Line: 1079 ]]
                -- upvalues: l_SprintAnimInitiatedCnt_0 (copy), v136 (copy), l_LocalPlayer_0 (ref), l_EquipCnt_1 (copy)
                if l_SprintAnimInitiatedCnt_0 ~= v136.SprintAnimInitiatedCnt then
                    return;
                elseif not v136.weaponTool or not l_LocalPlayer_0.Character or v136.weaponTool.Parent ~= l_LocalPlayer_0.Character or l_EquipCnt_1 ~= v136.EquipCnt then
                    return;
                else
                    v136.Animations.SprintingAnim:Play();
                    return;
                end;
            end);
            return;
        end;
    elseif not v136.Animations.SprintingAnim.IsPlaying and not v136.Animations.SprintInAnim.IsPlaying then
        return;
    else
        v136.SprintAnimInitiatedCnt = v136.SprintAnimInitiatedCnt + 1;
        local v141 = not v138 and v136.Animations.SprintingAnim.IsPlaying;
        v136.Animations.SprintInAnim:Stop();
        v136.Animations.SprintingAnim:Stop();
        if v141 then
            v136.Animations.SprintOutAnim:Play();
            v136.Animations.SprintOutAnim:AdjustSpeed(v136.Config.SprintOut ^ (-1));
        end;
        return;
    end;
end;
v34.Unequip = function(v142) --[[ Line: 1107 ]] --[[ Name: Unequip ]]
    -- upvalues: l_ClEditingMobileHUD_0 (copy), v14 (copy), v16 (copy), l_ContextActionService_0 (copy), l_RunService_0 (copy), l_UserInputService_0 (copy), v30 (copy)
    v142.Equipping = false;
    table.clear(v142.BufferedInputs);
    if not l_ClEditingMobileHUD_0.Value then
        v14.MobileControls.Gun.Visible = false;
    end;
    v142.MobileControlButtonConnections:CleanUp();
    v16:ToggleAimAssist(false);
    l_ContextActionService_0:UnbindAction("FireWeapon");
    l_ContextActionService_0:UnbindAction("AimWeapon");
    l_ContextActionService_0:UnbindAction("Q_AimWeapon");
    l_ContextActionService_0:UnbindAction("InspectWeapon");
    l_ContextActionService_0:UnbindAction("ReloadWeapon");
    l_RunService_0:UnbindFromRenderStep("GunSpread");
    if v142.Aiming then
        v142:Aim(false);
    end;
    l_UserInputService_0.MouseDeltaSensitivity = 1;
    if v142.Reloading then
        v142:CancelReload();
    end;
    if v142.Config.GUN_DEBUG_MODE then
        v142.DebugUI.Enabled = false;
    end;
    v30:Deactivate();
    for _, v144 in pairs(v142.Animations) do
        v144:Stop(0);
    end;
    v142:UnequipViewmodel();
end;
return v34;