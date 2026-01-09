local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local l_TweenService_0 = game:GetService("TweenService");
local l_RunService_0 = game:GetService("RunService");
local v5 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v6 = require(l_ReplicatedStorage_0.Modules.Configs.DailyRewards);
local v7 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v8 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v9 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local function v16(v10, v11) --[[ Line: 28 ]] --[[ Name: markItemFrameAsCollected ]]
    -- upvalues: l_TweenService_0 (copy)
    local l_uigr_special_0 = v10:FindFirstChild("uigr_special");
    local l_uigr_special_1 = v10.UIStroke:FindFirstChild("uigr_special");
    if l_uigr_special_0 then
        l_uigr_special_0:Destroy();
    end;
    if l_uigr_special_1 then
        l_uigr_special_1:Destroy();
    end;
    if v11 then
        v10.Icon.ImageTransparency = 0.5;
        v10.Value.TextTransparency = 0.5;
        v10.Day.TextTransparency = 0.5;
        v10.BackgroundColor3 = Color3.fromRGB(42, 42, 42);
        v10.UIStroke.Color = Color3.fromRGB(67, 67, 67);
        v10.CheckIcon.Visible = true;
        return;
    else
        local v14 = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local v15 = TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.In);
        l_TweenService_0:Create(v10.Icon, v14, {
            ImageTransparency = 0.5
        }):Play();
        l_TweenService_0:Create(v10.Value, v14, {
            TextTransparency = 0.5
        }):Play();
        l_TweenService_0:Create(v10.Day, v14, {
            TextTransparency = 0.5
        }):Play();
        l_TweenService_0:Create(v10, v14, {
            BackgroundColor3 = Color3.fromRGB(42, 42, 42)
        }):Play();
        l_TweenService_0:Create(v10.UIStroke, v14, {
            Color = Color3.fromRGB(67, 67, 67)
        }):Play();
        v10.CheckIcon.Size = UDim2.fromOffset(84, 84);
        v10.CheckIcon.ImageTransparency = 1;
        l_TweenService_0:Create(v10.CheckIcon, v15, {
            Size = UDim2.fromOffset(42, 42), 
            ImageTransparency = 0
        }):Play();
        v10.CheckIcon.Visible = true;
        return;
    end;
end;
v0.Check = function(v17, v18) --[[ Line: 62 ]] --[[ Name: Check ]]
    -- upvalues: v7 (copy), l_ReplicatedStorage_0 (copy), v5 (copy), v6 (copy), v16 (copy), v8 (copy), l_RunService_0 (copy), l_SoundService_0 (copy), v9 (copy), l_TweenService_0 (copy)
    local v19 = v7.new();
    local v20 = false;
    local v21, v22, v23 = l_ReplicatedStorage_0.Remotes.PlayerData.DailyRewards.GetRewardInfo:InvokeServer();
    local l_v5_0 = v5;
    l_v5_0.ModalsOpenCnt = l_v5_0.ModalsOpenCnt + 1;
    l_v5_0 = l_ReplicatedStorage_0.Assets.UI._Templates.DailyRewards.DailyRewards:Clone();
    v19:GiveTask(l_v5_0);
    v19:GiveTask(function() --[[ Line: 72 ]]
        -- upvalues: v5 (ref)
        local l_v5_1 = v5;
        l_v5_1.ModalsOpenCnt = l_v5_1.ModalsOpenCnt - 1;
        v5:CheckMobileControlsShouldBeVisible();
    end);
    for v26, v27 in pairs(v6) do
        local v28 = l_ReplicatedStorage_0.Assets.UI._Templates.DailyRewards.DailyItem:Clone();
        if v27.Special then
            v28.UIStroke.Color = Color3.fromRGB(241, 196, 96);
            v28.BackgroundColor3 = Color3.fromRGB(175, 130, 13);
        end;
        if v26 < v21 or not v22 and v26 == v21 then
            v16(v28, true);
        elseif v27.Special then
            local l_UIGradient_0 = Instance.new("UIGradient");
            l_UIGradient_0.Name = "uigr_special";
            l_UIGradient_0.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 150, 150)), 
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 237, 148)), 
                ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 150, 150))
            });
            local v30 = Instance.fromExisting(l_UIGradient_0);
            v30.Rotation = 45;
            l_UIGradient_0.Parent = v28.UIStroke;
            v30.Parent = v28;
        end;
        if v27.Type == "Currency" then
            v28.Value.Text = tostring(v27.Value);
            v28.Icon.Image = "rbxassetid://86934089295465";
        elseif v27.Type == "Case" then
            v28.Value.Text = "CASE";
            if v27.Case then
                v28.Icon.Image = v8[v27.Case].ImageID;
            else
                v28.Icon.Image = "rbxassetid://91615758212632";
            end;
        end;
        v28.Day.Text = "DAY " .. tostring(v26);
        v28.Name = tostring(v26);
        v28.LayoutOrder = v26;
        v28.Parent = l_v5_0.Holder.Rewards;
    end;
    local function v38(v31) --[[ Line: 124 ]] --[[ Name: do_timer ]]
        -- upvalues: l_v5_0 (copy), l_RunService_0 (ref), v20 (ref), v18 (copy), v19 (copy), v17 (copy)
        local l_Timer_0 = l_v5_0.Holder.Timer;
        l_Timer_0.Visible = true;
        local v33 = v31 - os.time();
        local v34 = 0;
        while v33 > 0 and l_v5_0 and l_v5_0.Parent do
            v33 = v33 - 1;
            local v35 = math.floor(math.fmod(v33, 86400) / 3600);
            local v36 = math.floor(math.fmod(v33, 3600) / 60);
            local v37 = math.floor((math.fmod(v33, 60)));
            l_Timer_0.Text = string.format("%02d:%02d:%02d", v35, v36, v37);
            repeat
                v34 = v34 + l_RunService_0.Heartbeat:Wait();
            until v34 >= 1;
            v34 = v34 - 1;
        end;
        if v20 or v18 then
            return;
        else
            v19:CleanUp();
            v17:Check(true);
            return;
        end;
    end;
    if v22 then
        l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.Visible = true;
        l_v5_0.Holder.BottomHolder.ButtonHolder.Close.Visible = false;
        l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.MouseButton1Down:Connect(function() --[[ Line: 159 ]]
            -- upvalues: l_SoundService_0 (ref), v20 (ref), l_ReplicatedStorage_0 (ref), v9 (ref), l_v5_0 (copy), v16 (ref), v21 (copy), v38 (copy), v19 (copy)
            l_SoundService_0.Game.Local.Menu.UI.ButtonClickIn:Play();
            if v20 then
                return;
            else
                v20 = true;
                l_ReplicatedStorage_0.Remotes.PlayerData.DailyRewards.ClaimReward:FireServer();
                v9(l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.mText, "CLAIMED");
                l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.BackgroundColor3 = Color3.fromRGB(123, 123, 123);
                l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.UIGradient.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), 
                    ColorSequenceKeypoint.new(0.374, Color3.fromRGB(224, 224, 224)), 
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200))
                });
                v16(l_v5_0.Holder.Rewards[tostring(v21)], false);
                task.defer(v38, os.time() + 86400);
                task.wait(1);
                v19:CleanUp();
                return;
            end;
        end);
        l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.MouseButton1Up:Connect(function() --[[ Line: 184 ]]
            -- upvalues: l_SoundService_0 (ref)
            l_SoundService_0.Game.Local.Menu.UI.ButtonClickOut:Play();
        end);
        l_v5_0.Holder.BottomHolder.ButtonHolder.Claim.MouseEnter:Connect(function() --[[ Line: 188 ]]
            -- upvalues: l_SoundService_0 (ref)
            l_SoundService_0.Game.Local.Menu.UI.ButtonHover:Play();
        end);
    else
        if v23 then
            task.defer(v38, v23);
        end;
        l_v5_0.Holder.BottomHolder.ButtonHolder.Close.MouseButton1Down:Connect(function() --[[ Line: 196 ]]
            -- upvalues: v20 (ref), l_SoundService_0 (ref), v19 (copy)
            v20 = true;
            l_SoundService_0.Game.Local.Menu.UI.ButtonClickIn:Play();
            v19:CleanUp();
        end);
        l_v5_0.Holder.BottomHolder.ButtonHolder.Close.MouseEnter:Connect(function() --[[ Line: 202 ]]
            -- upvalues: l_SoundService_0 (ref)
            l_SoundService_0.Game.Local.Menu.UI.ButtonHover:Play();
        end);
    end;
    l_v5_0.Holder.AnchorPoint = Vector2.new(0.5, 0.6);
    l_v5_0.Parent = v5.MenuUI;
    l_TweenService_0:Create(l_v5_0.Holder, TweenInfo.new(0.35, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        AnchorPoint = Vector2.new(0.5, 0.5)
    }):Play();
    l_SoundService_0.Game.Local.Menu.UI.Popup:Play();
    v5:CheckMobileControlsShouldBeVisible();
end;
return v0;