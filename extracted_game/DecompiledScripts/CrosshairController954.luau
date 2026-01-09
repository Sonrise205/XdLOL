--!native
local v0 = {
    Spread = 5, 
    _Setup = false, 
    ReloadInstructionActive = false
};
v0.LerpedSpread = v0.Spread;
local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_TweenService_0 = game:GetService("TweenService");
local l_SoundService_0 = game:GetService("SoundService");
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v7 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v8 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local function _(v11, v12) --[[ Line: 63 ]] --[[ Name: hasSignificantChangeVector2 ]]
    return (v11 - v12).Magnitude > 0.01;
end;
v0.Setup = function(_) --[[ Line: 67 ]] --[[ Name: Setup ]]
    -- upvalues: v0 (copy), l_ReplicatedStorage_0 (copy), l_LocalPlayer_0 (copy)
    if v0._Setup then
        return;
    else
        v0._Setup = true;
        local v15 = l_ReplicatedStorage_0.Assets.UI.Crosshair:Clone();
        v15.Parent = l_LocalPlayer_0.PlayerGui;
        v0.UI = v15;
        return;
    end;
end;
local v16 = nil;
local function v22(v17) --[[ Line: 81 ]] --[[ Name: DoEnemyIndicator ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_l_LocalPlayer_0_Mouse_0 (copy), l_ReplicatedStorage_0 (copy), v16 (ref), l_TweenService_0 (copy)
    if not l_LocalPlayer_0.Character then
        return;
    elseif l_LocalPlayer_0.Character.Parent == workspace.Characters then
        return;
    elseif l_LocalPlayer_0.Character.Parent.Parent.Parent ~= workspace.Characters then
        return;
    else
        local v18 = RaycastParams.new();
        v18.CollisionGroup = "BulletsAndProjectiles";
        v18.FilterType = Enum.RaycastFilterType.Exclude;
        v18.FilterDescendantsInstances = {
            l_LocalPlayer_0.Character.Parent
        };
        local v19 = workspace:Raycast(l_l_LocalPlayer_0_Mouse_0.UnitRay.Origin, l_l_LocalPlayer_0_Mouse_0.UnitRay.Direction.Unit * 85, v18);
        if v19 then
            local l_FirstAncestorOfClass_0 = v19.Instance:FindFirstAncestorOfClass("Model");
            if l_FirstAncestorOfClass_0 and l_FirstAncestorOfClass_0:FindFirstChild("Humanoid") and l_FirstAncestorOfClass_0:FindFirstChild("Head") and l_FirstAncestorOfClass_0.Humanoid.Health > 0 then
                local l_EnemyIndicator_0 = l_FirstAncestorOfClass_0.Head:FindFirstChild("EnemyIndicator");
                if not l_EnemyIndicator_0 then
                    l_EnemyIndicator_0 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.EnemyIndicator:Clone();
                    l_EnemyIndicator_0.Holder.NameHolder.Label.Text = l_FirstAncestorOfClass_0.Name;
                    l_EnemyIndicator_0.Holder.NameHolder.LabelBG.Text = l_FirstAncestorOfClass_0.Name;
                    l_EnemyIndicator_0.Parent = l_FirstAncestorOfClass_0.Head;
                end;
                l_EnemyIndicator_0.Holder.GroupTransparency = math.lerp(l_EnemyIndicator_0.Holder.GroupTransparency, 0, v17 * 9);
                if v16 and v16.Parent and v16 ~= l_EnemyIndicator_0 then
                    l_TweenService_0:Create(v16.Holder, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        GroupTransparency = 1
                    }):Play();
                end;
                v16 = l_EnemyIndicator_0;
                return;
            end;
        end;
        if v16 then
            if v16:FindFirstChild("Holder") then
                l_TweenService_0:Create(v16.Holder, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    GroupTransparency = 1
                }):Play();
            end;
            v16 = nil;
        end;
        return;
    end;
end;
local v35 = {
    Default = function() --[[ Line: 133 ]]
        -- upvalues: v0 (copy), l_RunService_0 (copy), v22 (copy), v7 (copy)
        local l_v0_0 = v0;
        local l_Hairs_0 = l_v0_0.UI.Main.Hairs;
        local l_Default_0 = l_Hairs_0.Default;
        local l_Character_0 = l_v0_0.Character;
        local l_Torso_0 = l_Character_0.Torso;
        local l_FakeHead_0 = l_Character_0.FakeHead;
        l_RunService_0:BindToRenderStep("Crosshair", Enum.RenderPriority.Character.Value + 1, function(v29) --[[ Line: 142 ]]
            -- upvalues: v0 (ref), l_v0_0 (copy), v22 (ref), v7 (ref), l_FakeHead_0 (copy), l_Torso_0 (copy), l_Hairs_0 (copy), l_Default_0 (copy)
            v0.LerpedSpread = math.lerp(v0.LerpedSpread, l_v0_0.Spread, v29 * 7.5);
            v22(v29);
            local v30 = nil;
            local v31 = workspace.CurrentCamera.ViewportSize / 2;
            local v32 = Vector2.new(v31.X, v31.Y);
            if not v7.Settings.CameraAnimationDisabled then
                local v33 = workspace.CurrentCamera:WorldToViewportPoint((workspace.CurrentCamera.CFrame * l_FakeHead_0.CFrame:ToObjectSpace(l_Torso_0.CFrame).Rotation * CFrame.new(0, 0, -1000)).Position);
                v33 = Vector2.new(v33.X, v33.Y);
                v30 = (v32 - v33).Magnitude > 0.01 and v33 or v32;
            else
                v30 = v32;
            end;
            l_Hairs_0.Position = UDim2.fromOffset(v30.X, v30.Y);
            if v0.ReloadInstructionActive then
                v0.UI.ReloadNotice.Position = UDim2.fromOffset(v30.X, v30.Y + 75);
            end;
            l_Default_0.Middle.Position = UDim2.fromOffset(v31.X - v30.X, v31.Y - v30.Y) + UDim2.fromScale(0.5, 0.5);
            l_Default_0.Up.Position = UDim2.new(0.5, 0, 0, -v0.LerpedSpread);
            l_Default_0.Down.Position = UDim2.new(0.5, 0, 1, v0.LerpedSpread);
            l_Default_0.Left.Position = UDim2.new(0, -v0.LerpedSpread, 0.5, 0);
            l_Default_0.Right.Position = UDim2.new(1, v0.LerpedSpread, 0.5, 0);
        end);
    end, 
    Circle = function() --[[ Line: 174 ]]

    end, 
    Melee = function() --[[ Line: 177 ]]
        -- upvalues: v0 (copy), l_RunService_0 (copy), v22 (copy)
        v0.UI.Main.Hairs.Position = UDim2.fromScale(0.5, 0.5);
        l_RunService_0:BindToRenderStep("Crosshair", Enum.RenderPriority.Character.Value + 1, function(v34) --[[ Line: 183 ]]
            -- upvalues: v22 (ref)
            v22(v34);
        end);
    end
};
v0.SetSpread = function(v36, v37, v38) --[[ Line: 189 ]] --[[ Name: SetSpread ]]
    -- upvalues: v0 (copy)
    if v36.Mode == "Melee" then
        return;
    else
        v36.Spread = v37;
        if v38 then
            v0.LerpedSpread = v37;
        end;
        return;
    end;
end;
v0.InstructReload = function(_, v40, v41, v42) --[[ Line: 200 ]] --[[ Name: InstructReload ]]
    -- upvalues: l_UserInputService_0 (copy), v0 (copy), l_SoundService_0 (copy)
    if v40 then
        local v43 = l_UserInputService_0:GetLastInputType() == Enum.UserInputType.Gamepad1;
        local v44 = not v43 and l_UserInputService_0:GetLastInputType() == Enum.UserInputType.Touch and not l_UserInputService_0.KeyboardEnabled;
        v0.UI.ReloadNotice.ControllerButton.Icon.ImageColor3 = (not not v41 or v42) and Color3.fromRGB(218, 80, 80) or Color3.fromRGB(235, 237, 244);
        v0.UI.ReloadNotice.PCButton.BackgroundColor3 = (not not v41 or v42) and Color3.fromRGB(218, 80, 80) or Color3.fromRGB(235, 237, 244);
        v0.UI.ReloadNotice.Reload.TextColor3 = v41 and Color3.fromRGB(218, 80, 80) or Color3.fromRGB(235, 237, 244);
        if not v44 then
            v0.UI.ReloadNotice.PCButton.Visible = not v43;
            v0.UI.ReloadNotice.ControllerButton.Visible = v43;
        else
            v0.UI.ReloadNotice.PCButton.Visible = false;
            v0.UI.ReloadNotice.ControllerButton.Visible = false;
        end;
        v0.UI.ReloadNotice.OutOfAmmo.Visible = v42;
        v0.UI.ReloadNotice.Reload.Visible = not v42;
        if v42 then
            l_SoundService_0.Game.Local.Notifications.OutOfAmmo:Play();
        end;
    end;
    v0.ReloadInstructionActive = v40;
    v0.UI.ReloadNotice.Visible = v40;
end;
v0.Bind = function(v45) --[[ Line: 229 ]] --[[ Name: Bind ]]
    -- upvalues: v35 (copy)
    v35[v45.Mode]();
end;
v0.Activate = function(v46, v47, v48, _) --[[ Line: 233 ]] --[[ Name: Activate ]]
    -- upvalues: v8 (copy), l_LocalPlayer_0 (copy)
    if not v46._Setup then
        v46:Setup();
    end;
    v8:CheckMouseModal();
    v46.Character = v48 or l_LocalPlayer_0.Character;
    v46.Mode = v47 or "Default";
    v46:Visible(true);
    v46:Bind();
    v46.UI.Enabled = true;
end;
v0.Visible = function(v50, v51, v52) --[[ Line: 251 ]] --[[ Name: Visible ]]
    -- upvalues: l_TweenService_0 (copy)
    for _, v54 in pairs(v50.UI.Main.Hairs:GetChildren()) do
        v54.Visible = v54.Name == v50.Mode;
    end;
    l_TweenService_0:Create(v50.UI.Main, TweenInfo.new(v52 or 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        GroupTransparency = v51 and 0 or 1
    }):Play();
end;
v0.MakeTransparent = function(v55, v56) --[[ Line: 259 ]] --[[ Name: MakeTransparent ]]
    -- upvalues: l_TweenService_0 (copy)
    l_TweenService_0:Create(v55.UI.Main, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        GroupTransparency = v56 and 0.5 or 0
    }):Play();
end;
v0.Deactivate = function(v57) --[[ Line: 263 ]] --[[ Name: Deactivate ]]
    -- upvalues: l_UserInputService_0 (copy), l_RunService_0 (copy), v16 (ref)
    v57.UI.Enabled = false;
    v57:InstructReload(false, false, false);
    v57:FirerateBar(false);
    v57:ReloadBar(false);
    l_UserInputService_0.MouseIconEnabled = true;
    l_RunService_0:UnbindFromRenderStep("Crosshair");
    if v16 and v16.Parent then
        local l_Holder_0 = v16:FindFirstChild("Holder");
        if l_Holder_0 then
            l_Holder_0.GroupTransparency = 1;
        end;
    end;
end;
local v59 = 0;
local v60 = 0;
local v61 = nil;
local v62 = nil;
v0.FirerateBar = function(v63, v64, v65) --[[ Line: 287 ]] --[[ Name: FirerateBar ]]
    -- upvalues: v7 (copy), v59 (ref), v61 (ref), l_TweenService_0 (copy)
    if v7.Settings.ActionProgressBarsDisabled then
        v64 = false;
    end;
    v59 = v59 + 1;
    local l_v59_0 = v59;
    v63.UI.Extras.Main.Firerate.Visible = v64;
    if v61 then
        v61:Cancel();
        v61 = nil;
    end;
    if not v64 then
        return;
    else
        v63.UI.Extras.Main.Firerate.Progress.Bar.Size = UDim2.fromScale(0, 1);
        v61 = l_TweenService_0:Create(v63.UI.Extras.Main.Firerate.Progress.Bar, TweenInfo.new(v65, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(1, 1)
        });
        v61:Play();
        task.delay(v65, function() --[[ Line: 309 ]]
            -- upvalues: l_v59_0 (copy), v59 (ref), v63 (copy)
            if l_v59_0 == v59 then
                v63.UI.Extras.Main.Firerate.Visible = false;
            end;
        end);
        return;
    end;
end;
v0.ReloadBar = function(v67, v68, v69) --[[ Line: 316 ]] --[[ Name: ReloadBar ]]
    -- upvalues: v7 (copy), v60 (ref), v62 (ref), l_TweenService_0 (copy)
    if v7.Settings.ActionProgressBarsDisabled then
        v68 = false;
    end;
    v60 = v60 + 1;
    local l_v60_0 = v60;
    v67.UI.Extras.Main.Reload.Visible = v68;
    if v62 then
        v62:Cancel();
        v62 = nil;
    end;
    if not v68 then
        return;
    else
        v67.UI.Extras.Main.Reload.Progress.Bar.Size = UDim2.fromScale(0, 1);
        v62 = l_TweenService_0:Create(v67.UI.Extras.Main.Reload.Progress.Bar, TweenInfo.new(v69, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(1, 1)
        });
        v62:Play();
        task.delay(v69, function() --[[ Line: 338 ]]
            -- upvalues: l_v60_0 (copy), v60 (ref), v67 (copy)
            if l_v60_0 == v60 then
                v67.UI.Extras.Main.Reload.Visible = false;
            end;
        end);
        return;
    end;
end;
v0.Hitmarker = function(v71, v72, v73, v74) --[[ Line: 345 ]] --[[ Name: Hitmarker ]]
    -- upvalues: l_SoundService_0 (copy), l_TweenService_0 (copy)
    if not v71._Setup then
        v71:Setup();
    end;
    if not v71.UI.Enabled then
        return;
    else
        task.defer(function() --[[ Line: 353 ]]
            -- upvalues: v71 (copy), v72 (copy), v73 (copy), l_SoundService_0 (ref), v74 (copy), l_TweenService_0 (ref)
            local l_Hitmarker_0 = v71.UI.Hitmarker;
            local v76 = l_Hitmarker_0:Clone();
            v76.Name = "hitmarkerClone";
            v76.Size = UDim2.fromOffset(l_Hitmarker_0.Size.X.Offset * 2.1, l_Hitmarker_0.Size.Y.Offset * 2.1);
            v76.Rotation = math.random(-45, 45);
            v76.ImageTransparency = 1;
            if v72 then
                v76.ImageColor3 = Color3.fromRGB(248, 15, 15);
            end;
            local v77 = v73 and l_SoundService_0.Game.Local.Hitmarker[v72 and "HeadshotKill" or "Kill"] or l_SoundService_0.Game.Local.Hitmarker.Hitmarker;
            if v73 then
                v76.ImageColor3 = v72 and v76.ImageColor3 or Color3.fromRGB(248, 248, 15);
            end;
            if not v77:GetAttribute("og_vol") then
                v77:SetAttribute("og_vol", v77.Volume);
            end;
            v77.Volume = v77:GetAttribute("og_vol") * (v74 or 1);
            v77:Play();
            v76.Parent = v71.UI;
            l_TweenService_0:Create(v76, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
                Size = l_Hitmarker_0.Size, 
                Rotation = 0
            }):Play();
            l_TweenService_0:Create(v76, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                ImageTransparency = 0
            }):Play();
            task.wait(0.25);
            l_TweenService_0:Create(v76, TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                ImageTransparency = 1, 
                Size = UDim2.fromOffset(l_Hitmarker_0.Size.X.Offset * 2.5, l_Hitmarker_0.Size.Y.Offset * 2.5), 
                Rotation = math.random(-45, 45)
            }):Play();
            task.wait(0.1);
            v76:Destroy();
        end);
        return;
    end;
end;
return v0;