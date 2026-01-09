local v0 = {};
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_SoundService_0 = game:GetService("SoundService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_l_LocalPlayer_0_Mouse_0 = l_LocalPlayer_0:GetMouse();
local v8 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.InputMap);
local v9 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v10 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController);
local l_PingLocation_0 = l_ReplicatedStorage_0.Remotes.Other.PingLocation;
local function _(v13) --[[ Line: 26 ]] --[[ Name: getMetersFromPoint ]]
    return (math.floor((workspace.CurrentCamera.CFrame.Position - v13).Magnitude * 0.28));
end;
v0.PingAt = function(_, v16, v17, v18) --[[ Line: 31 ]] --[[ Name: PingAt ]]
    -- upvalues: l_PingLocation_0 (copy), v9 (copy), l_ReplicatedStorage_0 (copy), l_SoundService_0 (copy), l_LocalPlayer_0 (copy), l_TweenService_0 (copy), l_RunService_0 (copy)
    for _, v20 in pairs(workspace.Terrain:GetChildren()) do
        if v20:IsA("Attachment") and v20.Name == ("ping_%*"):format((tostring(v18.UserId))) then
            v20:Destroy();
        end;
    end;
    if v17 then
        l_PingLocation_0:FireServer(v16);
    end;
    local v21 = v9.new();
    local v22 = l_ReplicatedStorage_0.Assets.UI._Templates.Billboards.PingHolder.Attachment:Clone();
    local v23 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.PingLocationOffscreen:Clone();
    local v24 = l_SoundService_0.Game.Local.Notifications.PingLocation:Clone();
    local l_Size_0 = v22.MetersBillboard.Value.Size;
    local l_Size_1 = v22.PingBillboard.ImageLabel.Size;
    v22.Name = ("ping_%*"):format((tostring(v18.UserId)));
    v22.WorldCFrame = CFrame.new(v16);
    v22.Parent = workspace.Terrain;
    v22.MetersBillboard.Value.Size = UDim2.new(0, 0, 0, 0);
    v22.MetersBillboard.Value.TextTransparency = 1;
    v22.PingBillboard.ImageLabel.Size = UDim2.new(0, 0, 0, 0);
    v22.PingBillboard.ImageLabel.ImageTransparency = 1;
    v24.Parent = v22;
    v24:Play();
    v23.Visible = false;
    v23.Parent = l_LocalPlayer_0.PlayerGui.InGameUI.Overlays;
    local v27 = true;
    local v28 = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local _ = TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
    local v30 = 0;
    local function v32() --[[ Line: 70 ]] --[[ Name: billboardFadeIn ]]
        -- upvalues: v30 (ref), v22 (copy), l_TweenService_0 (ref), v28 (copy), l_Size_0 (copy), l_Size_1 (copy)
        v30 = v30 + 1;
        local _ = v30;
        v22.MetersBillboard.Value.AnchorPoint = Vector2.new(0.5, 0.5);
        v22.MetersBillboard.Value.Size = UDim2.new(0, 0, 0, 0);
        v22.MetersBillboard.Value.TextTransparency = 1;
        v22.PingBillboard.ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        v22.PingBillboard.ImageLabel.Size = UDim2.new(0, 0, 0, 0);
        v22.PingBillboard.ImageLabel.ImageTransparency = 1;
        l_TweenService_0:Create(v22.MetersBillboard.Value, v28, {
            Size = l_Size_0, 
            TextTransparency = 0, 
            AnchorPoint = Vector2.new(0.5, 0.8)
        }):Play();
        l_TweenService_0:Create(v22.PingBillboard.ImageLabel, v28, {
            Size = l_Size_1, 
            ImageTransparency = 0.1, 
            AnchorPoint = Vector2.new(0.5, 0.8)
        }):Play();
        task.delay(0.15, function() --[[ Line: 83 ]]
            -- upvalues: v22 (ref), l_TweenService_0 (ref), v28 (ref)
            if not v22 or not v22.Parent or not v22:FindFirstChild("MetersBillboard") or not v22:FindFirstChild("PingBillboard") then
                return;
            else
                l_TweenService_0:Create(v22.MetersBillboard.Value, v28, {
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }):Play();
                l_TweenService_0:Create(v22.PingBillboard.ImageLabel, v28, {
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }):Play();
                return;
            end;
        end);
    end;
    local function _() --[[ Line: 92 ]] --[[ Name: uiFadeIn ]]
        -- upvalues: v23 (copy), l_TweenService_0 (ref), v28 (copy)
        v23.ImageTransparency = 1;
        l_TweenService_0:Create(v23, v28, {
            ImageTransparency = 0.1
        }):Play();
    end;
    v21:GiveTask(v22);
    v21:GiveTask(v23);
    local v34 = 0;
    local _ = nil;
    v21:GiveTask((l_RunService_0.RenderStepped:Connect(function(v36) --[[ Line: 101 ]]
        -- upvalues: v34 (ref), v22 (copy), v21 (copy), v16 (copy), v23 (copy), v27 (ref), v32 (copy), l_TweenService_0 (ref), v28 (copy)
        if v34 > 5.5 or not v22 or not v22.Parent then
            v21:CleanUp();
            return;
        else
            local l_Value_0 = v22.MetersBillboard.Value;
            local l_v16_0 = v16;
            l_Value_0.Text = math.floor((workspace.CurrentCamera.CFrame.Position - l_v16_0).Magnitude * 0.28) .. "m";
            l_Value_0 = (workspace.CurrentCamera.CFrame.Position - v16).Magnitude;
            local l_ViewportSize_0 = workspace.CurrentCamera.ViewportSize;
            local v40 = l_ViewportSize_0.X - 300;
            local v41 = l_ViewportSize_0.Y - 300;
            l_v16_0 = math.sqrt((v40 / 2) ^ 2 + (v41 / 2) ^ 2);
            local v42, v43 = workspace.CurrentCamera:WorldToViewportPoint(v16);
            local _ = math.clamp(v42.X, 150, l_ViewportSize_0.X - 150);
            local _ = math.clamp(v42.Y, 150, l_ViewportSize_0.Y - 150);
            if v43 then
                v22.MetersBillboard.Enabled = true;
                v22.PingBillboard.Enabled = true;
                v22.WorldCFrame = CFrame.new(v16);
                v23.Visible = false;
                if not v27 then
                    v27 = true;
                    v32();
                end;
            else
                if v27 then
                    v27 = false;
                    v23.ImageTransparency = 1;
                    l_TweenService_0:Create(v23, v28, {
                        ImageTransparency = 0.1
                    }):Play();
                end;
                local v46 = v16 - workspace.CurrentCamera.CFrame.Position;
                local v47 = workspace.CurrentCamera.CFrame:VectorToObjectSpace(v46);
                local l_Unit_0 = Vector2.new(v47.X, v47.Y).Unit;
                local v49 = math.atan2(l_Unit_0.X, l_Unit_0.Y) + 3.141592653589793;
                local v50 = v49 + 1.5707963267948966;
                v23.Position = UDim2.new(0.5, math.cos(v50) * 150, 0.5, math.sin(v50) * 150);
                v23.Rotation = math.deg(v49);
                v23.Visible = true;
            end;
            v34 = v34 + v36;
            return;
        end;
    end)));
    v32();
end;
v0.Bind = function(_) --[[ Line: 156 ]] --[[ Name: Bind ]]
    -- upvalues: l_ContextActionService_0 (copy), v10 (copy), l_l_LocalPlayer_0_Mouse_0 (copy), v0 (copy), l_LocalPlayer_0 (copy), v8 (copy), l_PingLocation_0 (copy)
    local v52 = RaycastParams.new();
    v52.FilterDescendantsInstances = {
        workspace.Characters, 
        workspace.Debris
    };
    v52.FilterType = Enum.RaycastFilterType.Exclude;
    v52.CollisionGroup = "Players";
    local v53 = 0;
    local v54 = 0;
    local v55 = false;
    l_ContextActionService_0:BindAction("PingLocation", function(_, v57) --[[ Line: 166 ]]
        -- upvalues: v10 (ref), v55 (ref), v53 (ref), v54 (ref), l_l_LocalPlayer_0_Mouse_0 (ref), v52 (copy), v0 (ref), l_LocalPlayer_0 (ref)
        if v57 ~= Enum.UserInputState.Begin then
            return;
        elseif not v10.CurrentMatch or not v10.CurrentMatch.Arena then
            return;
        elseif v10.CurrentMatch.SpectatingMatch then
            return;
        elseif v55 and os.clock() - v53 < 3 then
            return;
        elseif os.clock() - v53 < 0.5 then
            return;
        else
            if os.clock() - v53 < 1 then
                v54 = v54 + 1;
                task.delay(2.2, function() --[[ Line: 181 ]]
                    -- upvalues: v54 (ref)
                    v54 = math.max(v54 - 1, 0);
                end);
            end;
            if v54 >= 3 then
                v54 = 0;
                v55 = true;
                v53 = os.clock();
                return;
            else
                v55 = false;
                v53 = os.clock();
                local v58 = workspace:Raycast(l_l_LocalPlayer_0_Mouse_0.UnitRay.Origin, l_l_LocalPlayer_0_Mouse_0.UnitRay.Direction * 1000, v52);
                if not v58 then
                    return;
                else
                    v0:PingAt(v58.Position, true, l_LocalPlayer_0);
                    return;
                end;
            end;
        end;
    end, false, table.unpack(v8.Ping));
    l_PingLocation_0.OnClientEvent:Connect(function(v59, v60) --[[ Line: 205 ]]
        -- upvalues: v0 (ref)
        v0:PingAt(v59, false, v60);
    end);
end;
return v0;