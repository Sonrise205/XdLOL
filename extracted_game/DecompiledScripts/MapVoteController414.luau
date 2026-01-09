local v0 = {};
v0.__index = v0;
local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v5 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v6 = {};
v0.OnNewVote = function(v7) --[[ Line: 37 ]] --[[ Name: OnNewVote ]]
    -- upvalues: v6 (copy)
    table.insert(v6, v7);
end;
v0.DoCamera = function(_, v9) --[[ Line: 41 ]] --[[ Name: DoCamera ]]
    -- upvalues: l_RunService_0 (copy), v5 (copy)
    l_RunService_0:UnbindFromRenderStep("map_voting_cam");
    workspace.CurrentCamera.CameraType = v9 and Enum.CameraType.Scriptable or Enum.CameraType.Custom;
    if v9 then
        v5:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
        local v10 = 0;
        do
            local l_v10_0 = v10;
            l_RunService_0:BindToRenderStep("map_voting_cam", 200, function(v12) --[[ Line: 50 ]]
                -- upvalues: l_v10_0 (ref)
                l_v10_0 = l_v10_0 + v12;
                workspace.CurrentCamera.CFrame = CFrame.new(0, 1000, 0) * CFrame.Angles(0, l_v10_0 * 0.3, 0);
            end);
        end;
    end;
end;
v0.Cancel = function(v13, v14) --[[ Line: 57 ]] --[[ Name: Cancel ]]
    -- upvalues: v5 (copy)
    if v14 then
        v5:ErrorText(v14);
    end;
    v13:Destroy(true);
end;
v0.Destroy = function(v15, v16) --[[ Line: 65 ]] --[[ Name: Destroy ]]
    -- upvalues: v5 (copy)
    v5.MapVoting = false;
    v5:EnableMapVoteUI(false, v16);
    v5:FadeTransition(1, 1);
    v5:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true);
    v15:DoCamera(false);
end;
v0.NewVote = function(v17, v18, v19, v20, v21, v22, v23) --[[ Line: 73 ]] --[[ Name: NewVote ]]
    -- upvalues: v0 (copy), v6 (copy), v5 (copy), l_LocalPlayer_0 (copy)
    if v0.CurMapVote then
        v0.CurMapVote:Destroy(true);
        v0.CurMapVote = nil;
    end;
    for _, v25 in pairs(v6) do
        v25();
    end;
    v5:ClearAllMatchNotifs();
    v5:CloseAllTabs();
    v5.LobbyUI.Enabled = false;
    v5.MapVoting = true;
    local v26 = setmetatable({}, v0);
    v26.maps = {
        [v18[1]] = {}, 
        [v18[2]] = {}, 
        [v18[3]] = {}
    };
    v26.my_team = v19;
    v26.enemy_team = v20;
    v26.id = v23;
    table.insert(v26.my_team, 1, l_LocalPlayer_0);
    v5:EnableMapVoteUI(true, v18, v17, v19, v20, v21, v22, v23);
    v26:DoCamera(true);
    v0.CurMapVote = v26;
    return v26;
end;
l_ReplicatedStorage_0.Remotes.Match.MapVoting.NewMapVote.OnClientEvent:Connect(v0.NewVote);
l_ReplicatedStorage_0.Remotes.Match.MapVoting.MapVoteEnd.OnClientEvent:Connect(function(v27) --[[ Line: 110 ]]
    -- upvalues: v0 (copy), v5 (copy), l_SoundService_0 (copy)
    if not v0.CurMapVote then
        return;
    elseif v27 then
        v5.LobbyUI.Enabled = true;
        v0.CurMapVote:Cancel(v27);
        v5:FadeTransition(1, 1);
        for _, v29 in ipairs(l_SoundService_0.Game.Local.Music.InGame:GetDescendants()) do
            if v29:IsA("Sound") then
                v29:Stop();
            end;
        end;
        return;
    else
        v0.CurMapVote:Destroy(false);
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match.MapVoting.VoteMap.OnClientEvent:Connect(function(v30, v31) --[[ Line: 125 ]]
    -- upvalues: v0 (copy), v5 (copy)
    if not v0.CurMapVote then
        return;
    else
        local v32 = table.find(v0.CurMapVote.enemy_team, v30) and true or false;
        v5:PlayerVotedMap(v30, v31, v32);
        return;
    end;
end);
return v0;