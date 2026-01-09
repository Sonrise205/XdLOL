local v0 = {
    CurrentDisabledIcons = {}
};
local l_Players_0 = game:GetService("Players");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_SocialService_0 = game:GetService("SocialService");
local v6 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.InventoryController);
local v8 = require(l_ReplicatedStorage_0.Modules.Shared.NetworkShared);
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.SpectateController);
local v10 = require(l_ReplicatedStorage_0.Modules.Controllers.LobbyController);
local v11 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local v12 = require(l_ReplicatedStorage_0.Modules.Controllers.GlobalMatchmakingController);
local v13 = require(l_ReplicatedStorage_0.Modules.Misc.DotLoading);
local function v18(v14, v15) --[[ Line: 53 ]] --[[ Name: changeBeamChildrenColors ]]
    for _, v17 in pairs(v14:GetChildren()) do
        if v17:IsA("Beam") then
            v17.Color = v15;
        end;
    end;
end;
v0.ShowCurrentTeam = function(v19) --[[ Line: 61 ]] --[[ Name: ShowCurrentTeam ]]
    -- upvalues: l_TweenService_0 (copy), v8 (copy), v6 (copy), v13 (copy), v10 (copy)
    if v19.CurrentTeams and v19.CurrentPads then
        local function v23(v20, v21, v22) --[[ Line: 63 ]] --[[ Name: enableIcon ]]
            -- upvalues: l_TweenService_0 (ref)
            v20.Loading.Visible = not v21;
            v20.Device.Visible = v21;
            l_TweenService_0:Create(v20, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                BackgroundColor3 = v22
            }):Play();
            v20.Size = UDim2.new(0, 72, 0, 72);
            l_TweenService_0:Create(v20, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 68, 0, 68)
            }):Play();
        end;
        local l_Value_0 = v19.CurrentPads.Configuration.MinPlayersEach.Value;
        local function v31(v25, v26, v27) --[[ Line: 73 ]] --[[ Name: loopThroughFrame ]]
            -- upvalues: l_Value_0 (copy), v8 (ref), v23 (copy), v19 (copy)
            for _, v29 in pairs(v25:GetChildren()) do
                if v29:IsA("ImageLabel") then
                    local v30 = tonumber((string.sub(v29.Name, 6, -1)));
                    if l_Value_0 < v30 then
                        v29.Visible = false;
                    else
                        v29.Visible = true;
                        if v27[v30] then
                            v29.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=100&h=100"):format(v27[v30].CharacterAppearanceId);
                            v29.Device.Text = v8.Constants.PlatformEmojis[v27[v30]:GetAttribute("Platform") or 1].emoji;
                            v23(v29, true, v26);
                        else
                            v29.Image = "";
                            v23(v29, false, Color3.fromRGB(21, 21, 21));
                            table.insert(v19.CurrentDisabledIcons, v29);
                        end;
                    end;
                end;
            end;
        end;
        v31(v6.LobbyUI.Matchmaking.MyTeam, Color3.fromRGB(30, 223, 75), v19.CurrentTeams.MyTeam);
        v31(v6.LobbyUI.Matchmaking.EnemyTeam, Color3.fromRGB(214, 71, 55), v19.CurrentTeams.EnemyTeam);
        v6.LobbyUI.Matchmaking.Visible = true;
        v6.LobbyUI.Bottom.Visible = false;
        game:GetService("SoundService").Game.Local.Notifications.Loading.Playing = true;
        if not v19.CurrentDotsThread then
            v19.CurrentDotsThread = v13(v19.CurrentDisabledIcons);
            return;
        end;
    else
        if v19.CurrentDotsThread then
            task.cancel(v19.CurrentDotsThread);
            v19.CurrentDotsThread = nil;
        end;
        table.clear(v19.CurrentDisabledIcons);
        v10.CanUseSpectateBoard = true;
        v6.LobbyUI.Matchmaking.Visible = false;
        v6.LobbyUI.Bottom.Visible = true;
        game:GetService("SoundService").Game.Local.Notifications.Loading.Playing = false;
    end;
end;
v0.TimerUpdate = function(v32) --[[ Line: 123 ]] --[[ Name: TimerUpdate ]]
    -- upvalues: v10 (copy), v6 (copy), v11 (copy)
    if not v32 or v32 == -1 or v32 > 5 then
        v10.CanUseSpectateBoard = true;
        v6.LobbyUI.Matchmaking.VsText.Visible = true;
        v6.LobbyUI.Matchmaking.Countdown.Visible = false;
        return;
    else
        v10.CanUseSpectateBoard = false;
        local l_CurrentMatch_0 = v11.CurrentMatch;
        if l_CurrentMatch_0 and l_CurrentMatch_0.SpectatingMatch then
            v11.EndMatch();
        end;
        v6.LobbyUI.Matchmaking.VsText.Visible = false;
        v6:TimerCountdown(v6.LobbyUI.Matchmaking.Countdown, v32);
        return;
    end;
end;
v0.MatchNotification = function(v34, v35, v36) --[[ Line: 147 ]] --[[ Name: MatchNotification ]]
    -- upvalues: v6 (copy), v0 (copy)
    v6:MatchNotif(v34, v35, v36, v0.CurrentPads == v34);
end;
v0.LightUpCharacter = function(_, v38, v39, v40) --[[ Line: 151 ]] --[[ Name: LightUpCharacter ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    if not v38 or not v38:FindFirstChild("HumanoidRootPart") then
        return;
    else
        local l_Attachment_0 = Instance.new("Attachment");
        local v42 = l_ReplicatedStorage_0.Assets.GeneralParticles.PlayerPadEffect:Clone();
        if v40 then
            v42.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v39), 
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
            });
        else
            v42.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), 
                ColorSequenceKeypoint.new(1, v39)
            });
        end;
        v42.Parent = l_Attachment_0;
        l_Attachment_0.Parent = v38.HumanoidRootPart;
        v42:Emit(v42.Rate);
        task.delay(3, function() --[[ Line: 176 ]]
            -- upvalues: l_Attachment_0 (copy)
            if l_Attachment_0 and l_Attachment_0.Parent then
                l_Attachment_0:Destroy();
            end;
        end);
        return;
    end;
end;
v0.PadTouchedEffect = function(v43, v44, v45) --[[ Line: 183 ]] --[[ Name: PadTouchedEffect ]]
    -- upvalues: v0 (copy)
    if not v45 then
        v0:LightUpPad(v43);
    end;
    v0:LightUpCharacter(v44, v43.Part:GetAttribute("Col") or v43.Part.Color, v45);
end;
v0.Update = function(v46) --[[ Line: 190 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy), v6 (copy), l_Players_0 (copy)
    if v46.MyCurrentPad then
        v0.MyCurrentPad = v46.MyCurrentPad;
    end;
    if v0.CurrentPads and v46.CurrentPads ~= v0.CurrentPads then
        v0:ResetPadColorsForPads(v0.CurrentPads);
        local l_FirstChild_0 = v6.LobbyUI.RightSideInfo.ScrollingFrame:FindFirstChild(v0.CurrentPads.Name);
        if l_FirstChild_0 and not l_FirstChild_0:GetAttribute("Destroying") then
            l_FirstChild_0.Join.Visible = true;
        end;
    end;
    v0.CurrentPads = v46.CurrentPads;
    if v46.MyCurrentPad then
        if v0.CurrentPads then
            for _, v49 in pairs(v0.CurrentPads.Scriptables:GetChildren()) do
                if v49.Name == "PadAlpha" or v49.Name == "PadBravo" then
                    v0:ChangePadColor(v49, v49 == v0.MyCurrentPad and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0), true);
                end;
            end;
        end;
        local l_FirstChild_1 = v6.LobbyUI.RightSideInfo.ScrollingFrame:FindFirstChild(v46.CurrentPads.Name);
        if l_FirstChild_1 then
            l_FirstChild_1.Join.Visible = false;
        end;
    end;
    if v46.CurrentTeams then
        if not v0.CurrentTeams and v0.MyCurrentPad then
            v0.PadTouchedEffect(v0.MyCurrentPad, l_Players_0.LocalPlayer.Character, false);
        end;
        v6.CanInspect = false;
        if v6.SkinInspecting then
            v6:ExitInspectingSkin(true);
        end;
    else
        if v0.CurrentTeams and v0.MyCurrentPad then
            v0.PadTouchedEffect(v0.MyCurrentPad, l_Players_0.LocalPlayer.Character, true);
        end;
        v6.CanInspect = true;
    end;
    v0.CurrentTeams = v46.CurrentTeams;
    v0:ShowCurrentTeam();
end;
v0.LightUpPad = function(_, v52) --[[ Line: 245 ]] --[[ Name: LightUpPad ]]
    -- upvalues: l_TweenService_0 (copy)
    for _, v54 in pairs(v52.BeamPart:GetChildren()) do
        if v54:IsA("Beam") then
            v54.TextureSpeed = -15;
            v54.LightInfluence = 0.35;
            l_TweenService_0:Create(v54, TweenInfo.new(2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                TextureSpeed = -1.5, 
                LightInfluence = 1
            }):Play();
        end;
    end;
end;
v0.ChangePadColor = function(_, v56, v57, v58) --[[ Line: 256 ]] --[[ Name: ChangePadColor ]]
    -- upvalues: l_TweenService_0 (copy), l_RunService_0 (copy), v18 (copy)
    v56.Part:SetAttribute("Col", v57);
    if v58 then
        local v59 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        l_TweenService_0:Create(v56.Part, v59, {
            Color = v57
        }):Play();
        for _, v61 in pairs(v56.BeamPart:GetChildren()) do
            if v61:IsA("Beam") then
                task.spawn(function() --[[ Line: 267 ]]
                    -- upvalues: v59 (copy), v56 (copy), v57 (copy), l_RunService_0 (ref), l_TweenService_0 (ref), v61 (copy)
                    local v62 = 0;
                    local l_Time_0 = v59.Time;
                    while v62 < l_Time_0 and v56.Part:GetAttribute("Col") == v57 do
                        v62 = v62 + l_RunService_0.RenderStepped:Wait();
                        local l_l_TweenService_0_Value_0 = l_TweenService_0:GetValue(v62 / l_Time_0, v59.EasingStyle, v59.EasingDirection);
                        v61.Color = ColorSequence.new(v61.Color.Keypoints[1].Value:Lerp(v57, l_l_TweenService_0_Value_0));
                    end;
                end);
            end;
        end;
        return;
    else
        v56.Part.Color = ColorSequence.new(v57);
        v18(v56.BeamPart, ColorSequence.new(v57));
        return;
    end;
end;
v0.ResetPadColorsForPads = function(v65, v66) --[[ Line: 290 ]] --[[ Name: ResetPadColorsForPads ]]
    v65:ChangePadColor(v66.Scriptables.PadAlpha, Color3.fromRGB(255, 255, 255), true);
    v65:ChangePadColor(v66.Scriptables.PadBravo, Color3.fromRGB(255, 255, 255), true);
end;
v0.Init = function() --[[ Line: 295 ]] --[[ Name: Init ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v0 (copy), v12 (copy), v6 (copy), l_SocialService_0 (copy), l_Players_0 (copy)
    l_ReplicatedStorage_0.Remotes.Effects.Lobby.PadTouchedEffect.OnClientEvent:Connect(v0.PadTouchedEffect);
    l_ReplicatedStorage_0.Remotes.Match.Matchmaking.PadMatchmakingUpdate.OnClientEvent:Connect(v0.Update);
    l_ReplicatedStorage_0.Remotes.Match.Matchmaking.TimerUpdate.OnClientEvent:Connect(v0.TimerUpdate);
    l_ReplicatedStorage_0.Remotes.Match.Matchmaking.MatchNotify.OnClientEvent:Connect(v0.MatchNotification);
    v12.Init();
    v6.LobbyUI.Matchmaking.Invite.MouseButton1Down:Connect(function() --[[ Line: 303 ]]
        -- upvalues: l_SocialService_0 (ref), l_Players_0 (ref)
        l_SocialService_0:PromptGameInvite(l_Players_0.LocalPlayer);
    end);
end;
return v0;