local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local l_RunService_0 = game:GetService("RunService");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_Players_0 = game:GetService("Players");
local l_TweenService_0 = game:GetService("TweenService");
local l_TextChatService_0 = game:GetService("TextChatService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v8 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v9 = require(l_ReplicatedStorage_0.Modules.Controllers.SpectateController);
local v10 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v11 = require(l_ReplicatedStorage_0.Modules.Controllers.MapVoteController);
local v12 = require(l_ReplicatedStorage_0.Modules.Shared.Buffer);
local l_PlayerModule_0 = require(l_LocalPlayer_0.PlayerScripts:WaitForChild("PlayerModule"));
local l_LoadLighting_0 = require(l_ReplicatedStorage_0.Modules:WaitForChild("Misc"):WaitForChild("LoadLighting"));
local v15 = require(l_ReplicatedStorage_0.Modules.Misc.GlassBreak);
local v16 = require(l_ReplicatedStorage_0.Modules.Controllers.CharacterController.WalkspeedHandler);
local v17 = require(script.MatchEndScreen);
local _ = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v20 = require(l_ReplicatedStorage_0.Modules.Misc.CheckAndApplyMapSettings);
local v21 = require(l_ReplicatedStorage_0.Modules.Misc.SetupMapForMatch);
local v22 = require(l_ReplicatedStorage_0.Modules.Controllers.CrosshairController);
local v23 = require(l_ReplicatedStorage_0.Modules.Controllers.LobbyController);
local v24 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v25 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v26 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local l_MapEnvironmentScripts_0 = l_ReplicatedStorage_0.Modules.Configs.MapConfig.MapEnvironmentScripts;
local v28 = {};
local _ = l_PlayerModule_0:GetControls();
local function _(v30) --[[ Line: 108 ]] --[[ Name: setCamera ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_RunService_0 (copy)
    if v30 then
        l_LocalPlayer_0.CameraMode = Enum.CameraMode.LockFirstPerson;
        return;
    else
        l_LocalPlayer_0.CameraMode = Enum.CameraMode.Classic;
        l_LocalPlayer_0.CameraMinZoomDistance = 5;
        l_RunService_0.RenderStepped:Wait();
        l_LocalPlayer_0.CameraMinZoomDistance = 0.5;
        return;
    end;
end;
local function _() --[[ Line: 123 ]] --[[ Name: getMapPivot ]]
    -- upvalues: v28 (copy)
    local v32 = nil;
    local l_Folder_0 = v28.CurrentMatch.Arena:FindFirstChildOfClass("Folder");
    if l_Folder_0 then
        local l_Pivots_0 = l_Folder_0.Map:FindFirstChild("Pivots");
        if l_Pivots_0 then
            v32 = l_Pivots_0:FindFirstChild("MAP_PIVOT");
        end;
    end;
    return v32;
end;
local function v39(v36, v37, v38) --[[ Line: 138 ]] --[[ Name: updatePlayerStat ]]
    -- upvalues: v28 (copy), v8 (copy)
    if not v28.CurrentMatch.PlayerStats[tostring(v36.UserId)] then
        v28.CurrentMatch.PlayerStats[tostring(v36.UserId)] = {
            TotalKills = 0, 
            TotalDeaths = 0, 
            TotalAssists = 0
        };
    end;
    v28.CurrentMatch.PlayerStats[tostring(v36.UserId)][v37] = v38;
    if v37 == "TotalKills" or v37 == "TotalDeaths" then
        if v37 == "TotalKills" then
            v8:UpdateMatchPlayerStat(v36, v37, v38);
        end;
        v8:UpdateMatchLeaderboardPlayer(v36, "kd", v28.CurrentMatch.PlayerStats[tostring(v36.UserId)].TotalKills, v28.CurrentMatch.PlayerStats[tostring(v36.UserId)].TotalDeaths);
    end;
end;
l_ReplicatedStorage_0:WaitForChild("Remotes"):WaitForChild("Match");
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("NewMatch").OnClientEvent:Connect(function(v40, v41, v42, v43, v44, v45) --[[ Line: 162 ]]
    -- upvalues: v28 (copy), l_TextChatService_0 (copy), v24 (copy), v8 (copy), v11 (copy), v21 (copy), l_MapEnvironmentScripts_0 (copy), v23 (copy), l_LocalPlayer_0 (copy), l_StarterGui_0 (copy), v26 (copy), l_Players_0 (copy), v39 (copy), v9 (copy), l_RunService_0 (copy), v25 (copy)
    if v28.CurrentMatch and not v28.CurrentMatch.Arena then
        table.clear(v28.CurrentMatch);
    else
        v28.CurrentMatch = {};
    end;
    l_TextChatService_0.BubbleChatConfiguration.Enabled = false;
    v28.CurrentMatch.ActiveMatchMaid = v24.new();
    v28.CurrentMatch.SpectatingMatch = v44;
    v8.MobileControls.Ingame.Visible = true;
    v8:ClearAllMatchNotifs();
    v8.CanShowMatchLeaderboard = true;
    if v44 then
        local function v50(v46) --[[ Line: 180 ]] --[[ Name: purifyTheRotten ]]
            for _, v48 in pairs(v46:GetChildren()) do
                local l_Humanoid_0 = v48:FindFirstChild("Humanoid");
                if l_Humanoid_0 and l_Humanoid_0.Health <= 0 then
                    v48:Destroy();
                end;
            end;
        end;
        local v51 = workspace.Characters[v41];
        v50(v51.A);
        v50(v51.B);
    end;
    if v11.CurMapVote then
        v11.CurMapVote:Destroy(false);
        v11.CurMapVote = nil;
    end;
    local l_Arena_0 = workspace:FindFirstChild("Arena");
    if l_Arena_0 then
        l_Arena_0:Destroy();
    end;
    v28.CurrentMatch.Arena = v21(v41);
    if not v28.CurrentMatch.Arena then
        return;
    else
        l_Arena_0 = v28.CurrentMatch.Arena:FindFirstChildOfClass("Folder");
        if l_Arena_0 then
            local l_l_MapEnvironmentScripts_0_FirstChild_0 = l_MapEnvironmentScripts_0:FindFirstChild(v40);
            if l_l_MapEnvironmentScripts_0_FirstChild_0 then
                l_l_MapEnvironmentScripts_0_FirstChild_0 = require(l_l_MapEnvironmentScripts_0_FirstChild_0);
                v28.CurrentMatch.ActiveMatchMaid:GiveTask((l_l_MapEnvironmentScripts_0_FirstChild_0(l_Arena_0)));
            end;
        end;
        v23.OnLobbyExited();
        v28.CurrentMatch.MapName = v40;
        v28.CurrentMatch.MatchStats = {
            AlphaWins = v45 and v45.Wins_TeamA or 0, 
            BravoWins = v45 and v45.Wins_TeamB or 0, 
            MyTeam = v42[3] == 0 and "Alpha" or "Bravo", 
            TimeLeft = 0
        };
        v28.CurrentMatch.Identifier = v41;
        l_Arena_0 = nil;
        for v54, v55 in pairs(v42[1]) do
            if v55.pl == l_LocalPlayer_0 then
                l_Arena_0 = v55;
                table.remove(v42[1], v54);
            end;
        end;
        table.insert(v42[1], 1, l_Arena_0);
        v8:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
        l_StarterGui_0:SetCore("ResetButtonCallback", false);
        v28.CurrentMatch.PlayerStats = {};
        v28.CurrentMatch.Players = {};
        l_Arena_0 = function(v56) --[[ Line: 259 ]] --[[ Name: collectAndAddToPlayerStats ]]
            -- upvalues: v45 (copy), v28 (ref)
            for _, v58 in pairs(v56) do
                if v58.pl and v58.pl.Parent then
                    if v45 and v45.PlayerStats[v58.pl] then
                        v28.CurrentMatch.PlayerStats[tostring(v58.u)] = v45.PlayerStats[v58.pl];
                    else
                        v28.CurrentMatch.PlayerStats[tostring(v58.u)] = {
                            TotalKills = 0, 
                            TotalDeaths = 0, 
                            TotalAssists = 0
                        };
                    end;
                    table.insert(v28.CurrentMatch.Players, v58.pl);
                end;
            end;
        end;
        l_Arena_0(v42[1]);
        l_Arena_0(v42[2]);
        v28.CurrentMatch.Teams = {
            Team_A = {
                Players = v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and v42[1] or v42[2]
            }, 
            Team_B = {
                Players = v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and v42[2] or v42[1]
            }
        };
        v28.CurrentMatch.CurrentTeamAPlayersAlive = #v28.CurrentMatch.Teams.Team_A.Players;
        v28.CurrentMatch.CurrentTeamBPlayersAlive = #v28.CurrentMatch.Teams.Team_B.Players;
        v8:SetupMatchLeaderboard(v42[1], v42[2], v40, v43);
        v8:ResetIngameUI();
        if not v28.CurrentMatch.SpectatingMatch then
            table.insert(v28.CurrentMatch.Players, l_LocalPlayer_0);
        end;
        v8:SetupMatchPlayers(v42);
        if v45 then
            v26(v8.InGameUI.Top.TopInfo.MyTeam.Wins.mText, v45.Wins_TeamA);
            v26(v8.InGameUI.Top.TopInfo.EnemyTeam.Wins.mText, v45.Wins_TeamB);
            for v59, v60 in pairs(v45.PlayerStats) do
                local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v59);
                if l_l_Players_0_PlayerByUserId_0 then
                    for v62, v63 in pairs(v60) do
                        v39(l_l_Players_0_PlayerByUserId_0, v62, (buffer.readu8(v63, 0)));
                    end;
                end;
            end;
        end;
        if v44 then
            for _, v65 in pairs(v28.CurrentMatch.Players) do
                if not v28:IsPlayerAlive(v65) then
                    v8:UpdatePlayerIngameUI(v65.UserId, "dead/online");
                end;
            end;
            v8:SetExitButtonAction("stop_spectating");
            local l_v9_0 = v9;
            local v67 = table.clone(v28.CurrentMatch.Players);
            local v68 = nil;
            local l_Folder_1 = v28.CurrentMatch.Arena:FindFirstChildOfClass("Folder");
            if l_Folder_1 then
                local l_Pivots_1 = l_Folder_1.Map:FindFirstChild("Pivots");
                if l_Pivots_1 then
                    v68 = l_Pivots_1:FindFirstChild("MAP_PIVOT");
                end;
            end;
            l_v9_0:SetupMatch(v67, v68, true);
            v9:StartSpectating();
        else
            l_LocalPlayer_0.CameraMode = Enum.CameraMode.LockFirstPerson;
        end;
        v25.Cache.InMatch = true;
        local v71 = workspace.Characters:WaitForChild(v41);
        if v28.CurrentMatch.SpectatingMatch then
            local function _(v72, v73) --[[ Line: 338 ]] --[[ Name: addHl ]]
                -- upvalues: v28 (ref)
                local l_Highlight_0 = Instance.new("Highlight");
                l_Highlight_0.FillTransparency = 1;
                l_Highlight_0.OutlineTransparency = 0.2;
                l_Highlight_0.OutlineColor = v72;
                l_Highlight_0.Parent = v73;
                v28.CurrentMatch.ActiveMatchMaid:GiveTask(l_Highlight_0);
            end;
            local v76 = Color3.fromRGB(34, 255, 86);
            local l_A_0 = v71.A;
            local l_Highlight_1 = Instance.new("Highlight");
            l_Highlight_1.FillTransparency = 1;
            l_Highlight_1.OutlineTransparency = 0.2;
            l_Highlight_1.OutlineColor = v76;
            l_Highlight_1.Parent = l_A_0;
            v28.CurrentMatch.ActiveMatchMaid:GiveTask(l_Highlight_1);
            v76 = Color3.fromRGB(214, 71, 55);
            l_A_0 = v71.B;
            l_Highlight_1 = Instance.new("Highlight");
            l_Highlight_1.FillTransparency = 1;
            l_Highlight_1.OutlineTransparency = 0.2;
            l_Highlight_1.OutlineColor = v76;
            l_Highlight_1.Parent = l_A_0;
            v28.CurrentMatch.ActiveMatchMaid:GiveTask(l_Highlight_1);
            return;
        else
            local v79 = v71[v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and "A" or "B"];
            local l_Highlight_2 = Instance.new("Highlight");
            l_Highlight_2.FillTransparency = 0.98;
            l_Highlight_2.OutlineTransparency = 0.2;
            l_Highlight_2.FillColor = Color3.fromRGB(31, 230, 77);
            l_Highlight_2.OutlineColor = Color3.fromRGB(34, 255, 86);
            l_Highlight_2.Parent = v79;
            v28.CurrentMatch.ActiveMatchMaid:GiveTask(l_Highlight_2);
            return;
        end;
    end;
end);
v28.IsPlayerFriendly = function(_, v82) --[[ Line: 365 ]] --[[ Name: IsPlayerFriendly ]]
    -- upvalues: v28 (copy)
    if not v28.CurrentMatch or not v28.CurrentMatch.Arena then
        return false;
    elseif v28.CurrentMatch.SpectatingMatch then
        for _, v84 in pairs(v28.CurrentMatch.Teams.Team_A.Players) do
            if v84.pl == v82 then
                return true;
            end;
        end;
        return false;
    else
        local v85 = v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and v28.CurrentMatch.Teams.Team_A.Players or v28.CurrentMatch.Teams.Team_B.Players;
        for _, v87 in pairs(v85) do
            if v87.pl == v82 then
                return true;
            end;
        end;
        return false;
    end;
end;
v28.IsCharacterFriendly = function(_, v89) --[[ Line: 392 ]] --[[ Name: IsCharacterFriendly ]]
    -- upvalues: v28 (copy)
    if not v28.CurrentMatch or not v28.CurrentMatch.Arena then
        return false;
    else
        local l_FirstChild_0 = workspace.Characters:FindFirstChild(v28.CurrentMatch.Identifier);
        if not l_FirstChild_0 then
            return false;
        else
            return (v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and l_FirstChild_0.A or l_FirstChild_0.B) == v89.Parent;
        end;
    end;
end;
v28.IsPlayerAlive = function(_, v92) --[[ Line: 410 ]] --[[ Name: IsPlayerAlive ]]
    if v92 and v92.Parent then
        local l_Character_0 = v92.Character;
        if l_Character_0 then
            local l_Humanoid_1 = l_Character_0:FindFirstChild("Humanoid");
            if l_Humanoid_1 and l_Humanoid_1.Health > 0 then
                return true;
            end;
        end;
    end;
    return false;
end;
v28.VersusUpdate = function(v95) --[[ Line: 426 ]] --[[ Name: VersusUpdate ]]
    -- upvalues: l_LocalPlayer_0 (copy), v8 (copy)
    local v96 = 0;
    local v97 = 0;
    local v98 = false;
    for _, v100 in pairs(v95.CurrentMatch.Teams.Team_A.Players) do
        if v100.pl and v95:IsPlayerAlive(v100.pl) then
            if v100.pl == l_LocalPlayer_0 then
                v98 = true;
            end;
            v96 = v96 + 1;
        end;
    end;
    for _, v102 in pairs(v95.CurrentMatch.Teams.Team_B.Players) do
        if v102.pl and v95:IsPlayerAlive(v102.pl) then
            if v102.pl == l_LocalPlayer_0 then
                v98 = true;
            end;
            v97 = v97 + 1;
        end;
    end;
    if v96 == 0 or v97 == 0 then
        return;
    else
        local v103 = nil;
        local v104 = nil;
        local v105 = nil;
        local v106 = nil;
        local v107 = false;
        if v95.CurrentMatch.MatchStats.MyTeam == "Alpha" then
            v104 = v96;
            v103 = v95.CurrentMatch.CurrentTeamAPlayersAlive;
            v106 = v97;
            v105 = v95.CurrentMatch.CurrentTeamBPlayersAlive;
            if v98 then
                local v108 = false;
                if v96 == 1 then
                    v108 = #v95.CurrentMatch.Teams.Team_A.Players > 1;
                end;
                v107 = v108;
            end;
        else
            v104 = v97;
            v103 = v95.CurrentMatch.CurrentTeamBPlayersAlive;
            v106 = v96;
            v105 = v95.CurrentMatch.CurrentTeamAPlayersAlive;
            if v98 then
                local v109 = false;
                if v97 == 1 then
                    v109 = #v95.CurrentMatch.Teams.Team_B.Players > 1;
                end;
                v107 = v109;
            end;
        end;
        v8:VersusUpdate(v103, v104, v105, v106, v107);
        v95.CurrentMatch.CurrentTeamAPlayersAlive = v96;
        v95.CurrentMatch.CurrentTeamBPlayersAlive = v97;
        return;
    end;
end;
local function v111(v110) --[[ Line: 486 ]] --[[ Name: GracePeriod_charMovementEnabled ]]
    -- upvalues: l_RunService_0 (copy), v16 (copy)
    if v110 then
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v16.Humanoid and v16.Humanoid.Parent and v16.Humanoid.Health > 0;
        v16:RemoveTag("MatchGracePeriod");
        return;
    else
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v16.Humanoid and v16.Humanoid.Parent and v16.Humanoid.Health > 0;
        v16:ChangeWSWithTag("MatchGracePeriod", -999);
        return;
    end;
end;
local function v119(v112, v113) --[[ Line: 496 ]] --[[ Name: EnemyHighlights ]]
    -- upvalues: v28 (copy), l_TweenService_0 (copy)
    local l_FirstChild_1 = workspace.Characters:FindFirstChild(v28.CurrentMatch.Identifier);
    if not l_FirstChild_1 then
        return;
    else
        local v115 = l_FirstChild_1[v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and "B" or "A"];
        for _, v117 in v115:GetChildren() do
            if v117:IsA("Highlight") and v117.Name == "OpponentHighlight" then
                if v113 then
                    if not v117:GetAttribute("fading") then
                        v117:SetAttribute("fading", true);
                        l_TweenService_0:Create(v117, TweenInfo.new(0.5), {
                            OutlineTransparency = 1, 
                            FillTransparency = 1
                        }):Play();
                    end;
                else
                    v117:Destroy();
                end;
            end;
        end;
        if not v112 then
            return;
        else
            local l_Highlight_3 = Instance.new("Highlight");
            l_Highlight_3.Name = "OpponentHighlight";
            l_Highlight_3.FillTransparency = 0.85;
            l_Highlight_3.OutlineTransparency = 0.2;
            l_Highlight_3.FillColor = Color3.fromRGB(181, 60, 47);
            l_Highlight_3.OutlineColor = Color3.fromRGB(214, 71, 55);
            l_Highlight_3.Adornee = v115;
            l_Highlight_3.Parent = v115;
            return;
        end;
    end;
end;
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("NewRound").OnClientEvent:Connect(function(v120, v121) --[[ Line: 536 ]]
    -- upvalues: v28 (copy), v9 (copy), v12 (copy), l_SoundService_0 (copy), v111 (copy), v15 (copy), v8 (copy), v119 (copy)
    if not v28.CurrentMatch then
        return;
    else
        if not v28.CurrentMatch.SpectatingMatch then
            v9:StopSpectating();
        end;
        v28.CurrentMatch.CurrentTeamAPlayersAlive = #v28.CurrentMatch.Teams.Team_A.Players;
        v28.CurrentMatch.CurrentTeamBPlayersAlive = #v28.CurrentMatch.Teams.Team_B.Players;
        v28.CurrentMatch.CurRoundCnt = v121;
        if v120 then
            local v122 = v12.readSmallUnitVector3(v120);
            workspace.CurrentCamera.CFrame = CFrame.lookAlong(workspace.CurrentCamera.CFrame.Position, v122);
        end;
        local v123 = nil;
        local l_Folder_2 = v28.CurrentMatch.Arena:FindFirstChildOfClass("Folder");
        if l_Folder_2 then
            local l_Pivots_2 = l_Folder_2.Map:FindFirstChild("Pivots");
            if l_Pivots_2 then
                v123 = l_Pivots_2:FindFirstChild("MAP_PIVOT");
            end;
        end;
        local l_v123_0 = v123;
        v123 = nil;
        if v28.CurrentMatch.SpectatingMatch then
            v123 = table.clone(v28.CurrentMatch.Players);
        else
            v123 = {};
            l_Folder_2 = pairs;
            local l_Teams_0 = v28.CurrentMatch.Teams;
            local v128 = v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and "Team_A" or "Team_B";
            for _, v130 in l_Folder_2(l_Teams_0[v128].Players) do
                if v130.pl then
                    table.insert(v123, v130.pl);
                end;
            end;
        end;
        v28.CurrentMatch.MatchStats.Grace = true;
        v9:SetupMatch(v123, l_v123_0, v28.CurrentMatch.SpectatingMatch);
        if v28.CurrentMatch.SpectatingMatch then
            v9:StartSpectating();
        else
            l_SoundService_0.Game.Local.Menu.UI.Spawn:Play();
            v111(false);
        end;
        v15:GlassRespawn_All();
        v8:FadeTransition(0, 1, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut));
        if not v28.CurrentMatch.SpectatingMatch then
            v119(true);
        end;
        for _, v132 in pairs(v28.CurrentMatch.Players) do
            v8:UpdatePlayerIngameUI(v132.UserId, "alive/online");
            v8:UpdateMatchLeaderboardPlayer(v132, "set-alive");
        end;
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("RoundStarted").OnClientEvent:Connect(function() --[[ Line: 597 ]]
    -- upvalues: v28 (copy), v119 (copy), v111 (copy), v8 (copy)
    local l_CurrentMatch_0 = v28.CurrentMatch;
    if not l_CurrentMatch_0 then
        return;
    else
        if not v28.CurrentMatch.SpectatingMatch then
            v119(false);
        end;
        l_CurrentMatch_0.MatchStats.Grace = false;
        if not l_CurrentMatch_0.SpectatingMatch then
            v111(true);
        end;
        if l_CurrentMatch_0.SpectatingMatch then
            return;
        else
            local v134 = l_CurrentMatch_0.MatchStats.MyTeam == "Alpha" and l_CurrentMatch_0.MatchStats.AlphaWins or l_CurrentMatch_0.MatchStats.BravoWins;
            local v135 = l_CurrentMatch_0.MatchStats.MyTeam == "Alpha" and l_CurrentMatch_0.MatchStats.BravoWins or l_CurrentMatch_0.MatchStats.AlphaWins;
            local v136 = "default";
            if v134 == 5 and v135 < 5 then
                v136 = "my_match_point";
            elseif v135 == 5 and v134 < 5 then
                v136 = "enemy_match_point";
            elseif v134 == 5 and v135 == 5 then
                v136 = "lock_in";
            end;
            v8:MatchStatusUpdate(v136);
            return;
        end;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("PlrLeft").OnClientEvent:Connect(function(v137) --[[ Line: 634 ]]
    -- upvalues: v28 (copy), v8 (copy)
    if not v28.CurrentMatch then
        return;
    else
        v8:UpdatePlayerIngameUI(v137, "offline");
        for v138, v139 in pairs(v28.CurrentMatch.Players) do
            if v139.UserId == v137 then
                table.remove(v28.CurrentMatch.Players, v138);
                v8:UpdateMatchLeaderboardPlayer(v139, "set-offline");
                break;
            end;
        end;
        v28.CurrentMatch.PlayerStats[tostring(v137)] = nil;
        local function v143(v140) --[[ Line: 651 ]] --[[ Name: loopThroughTeam ]]
            -- upvalues: v137 (copy)
            for v141 = #v140, 1, -1 do
                local v142 = v140[v141];
                if v142 and (not v142.pl or v142.pl and v142.pl.UserId == v137) then
                    table.remove(v140, v141);
                end;
            end;
        end;
        v143(v28.CurrentMatch.Teams.Team_A.Players);
        v143(v28.CurrentMatch.Teams.Team_B.Players);
        v28:VersusUpdate();
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("PlrDied").OnClientEvent:Connect(function(v144) --[[ Line: 671 ]]
    -- upvalues: v28 (copy), l_Players_0 (copy), v8 (copy)
    if not v28.CurrentMatch then
        return;
    else
        local l_l_Players_0_PlayerByUserId_1 = l_Players_0:GetPlayerByUserId(v144);
        if l_l_Players_0_PlayerByUserId_1 then
            if not v28.CurrentMatch.PlayerStats[tostring(l_l_Players_0_PlayerByUserId_1.UserId)] then
                v28.CurrentMatch.PlayerStats[tostring(l_l_Players_0_PlayerByUserId_1.UserId)] = {
                    TotalKills = 0, 
                    TotalDeaths = 0, 
                    TotalAssists = 0
                };
            end;
            local v146 = v28.CurrentMatch.PlayerStats[tostring(l_l_Players_0_PlayerByUserId_1.UserId)];
            v146.TotalDeaths = v146.TotalDeaths + 1;
            v8:UpdateMatchLeaderboardPlayer(l_l_Players_0_PlayerByUserId_1, "set-dead");
            v8:UpdateMatchLeaderboardPlayer(l_l_Players_0_PlayerByUserId_1, "kd", v28.CurrentMatch.PlayerStats[tostring(l_l_Players_0_PlayerByUserId_1.UserId)].TotalKills, v28.CurrentMatch.PlayerStats[tostring(l_l_Players_0_PlayerByUserId_1.UserId)].TotalDeaths);
        end;
        v8:UpdatePlayerIngameUI(v144, "dead/online");
        v28:VersusUpdate();
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("UpdateMatchStat").OnClientEvent:Connect(function(v147, v148) --[[ Line: 695 ]]
    -- upvalues: v28 (copy), v8 (copy), v119 (copy)
    local l_CurrentMatch_1 = v28.CurrentMatch;
    if not l_CurrentMatch_1 then
        return;
    else
        l_CurrentMatch_1.MatchStats[v147] = v148;
        if v147 == "TimeLeft" then
            v8:UpdateTimerIngameUI(v148);
            if l_CurrentMatch_1.MatchStats.Grace and v148 < 4 then
                if v148 == 1 then
                    task.delay(0.5, v119, false, true);
                end;
                v8:ShowIngameTimerCountdownNumber(v148);
                return;
            end;
        elseif v147 == "AlphaWins" or v147 == "BravoWins" then
            if v147 == "AlphaWins" and l_CurrentMatch_1.MatchStats.MyTeam == "Alpha" or v147 == "BravoWins" and l_CurrentMatch_1.MatchStats.MyTeam == "Bravo" then
                v8:UpdateWinsIngameUIForTeam("MyTeam", v148);
                return;
            else
                v8:UpdateWinsIngameUIForTeam("EnemyTeam", v148);
            end;
        end;
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("PlayerPingUpdate").OnClientEvent:Connect(function(v150) --[[ Line: 723 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v8 (copy)
    v150[l_LocalPlayer_0.UserId] = math.floor(l_LocalPlayer_0:GetNetworkPing() * 1000);
    for v151, v152 in pairs(v150) do
        v8:UpdatePlayerPing(v151, v152);
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("UpdatePlayerStat").OnClientEvent:Connect(function(v153, v154, v155) --[[ Line: 731 ]]
    -- upvalues: v28 (copy), v39 (copy)
    if not v28.CurrentMatch then
        return;
    else
        local v156 = buffer.readu8(v155, 0);
        v39(v153, v154, v156);
        return;
    end;
end);
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("RoundConcluded").OnClientEvent:Connect(function(v157, v158) --[[ Line: 741 ]]
    -- upvalues: v28 (copy), v8 (copy)
    if not v28.CurrentMatch then
        return;
    else
        local l_CurRoundCnt_0 = v28.CurrentMatch.CurRoundCnt;
        local v160 = nil;
        local v161 = v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and v28.CurrentMatch.MatchStats.AlphaWins or v28.CurrentMatch.MatchStats.BravoWins;
        local v162 = v28.CurrentMatch.MatchStats.MyTeam == "Alpha" and v28.CurrentMatch.MatchStats.BravoWins or v28.CurrentMatch.MatchStats.AlphaWins;
        v160 = (not (not (v28.CurrentMatch.MatchStats.MyTeam == "Alpha") or v157 ~= "alphawin" and v157 ~= "alphawin/bravoleft") or v28.CurrentMatch.MatchStats.MyTeam == "Bravo" and (not (v157 ~= "bravowin") or v157 == "bravowin/alphaleft")) and "win" or v157 == "tie" and "tie" or "loss";
        task.wait(1);
        if not v28.CurrentMatch or not v28.CurrentMatch.Arena then
            return;
        else
            task.delay(3, function() --[[ Line: 768 ]]
                -- upvalues: v28 (ref), l_CurRoundCnt_0 (copy), v8 (ref)
                if not v28.CurrentMatch or not v28.CurrentMatch.Arena or v28.CurrentMatch.CurRoundCnt ~= l_CurRoundCnt_0 then
                    v8:FadeTransition(1, 1);
                    return;
                else
                    v8:FadeTransition(1, 0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut));
                    return;
                end;
            end);
            v8:ConcludeRound(v160, v158, v161, v162, v28.CurrentMatch.SpectatingMatch);
            return;
        end;
    end;
end);
local function v166() --[[ Line: 780 ]] --[[ Name: exitMatchEntirely ]]
    -- upvalues: l_TextChatService_0 (copy), v8 (copy), l_StarterGui_0 (copy), l_SoundService_0 (copy), l_TweenService_0 (copy), l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy), v23 (copy), l_LoadLighting_0 (copy), v22 (copy), l_RunService_0 (copy), v20 (copy)
    l_TextChatService_0.BubbleChatConfiguration.Enabled = true;
    v8:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true);
    l_StarterGui_0:SetCore("ResetButtonCallback", v8.ResetButtonCallbackBindable);
    v8.InGameUI.Enabled = false;
    v8.LobbyUI.Enabled = true;
    v8.MenuUI.Enabled = true;
    v8.CanShowMatchLeaderboard = false;
    v8:FadeTransition(1, 1);
    for _, v164 in ipairs(l_SoundService_0.Game.Local.Music.InGame:GetDescendants()) do
        if v164:IsA("Sound") then
            local v165 = l_TweenService_0:Create(v164, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Volume = 0
            });
            v165:Play();
            v165.Completed:Once(function() --[[ Line: 803 ]]
                -- upvalues: v164 (copy)
                v164:Stop();
            end);
        end;
    end;
    if not l_LocalPlayer_0.Character or l_LocalPlayer_0.Character.Parent ~= workspace.Characters then
        l_ReplicatedStorage_0.Remotes.Character.Reset:FireServer();
    end;
    v23.OnLobbyEntered();
    l_LoadLighting_0(workspace.Lobby.LightingConfig);
    v22:Deactivate();
    l_LocalPlayer_0.CameraMode = Enum.CameraMode.Classic;
    l_LocalPlayer_0.CameraMinZoomDistance = 5;
    l_RunService_0.RenderStepped:Wait();
    l_LocalPlayer_0.CameraMinZoomDistance = 0.5;
    v20(workspace.Lobby, true);
end;
v28.EndMatch = function(v167, v168) --[[ Line: 838 ]] --[[ Name: EndMatch ]]
    -- upvalues: v11 (copy), v25 (copy), v8 (copy), v28 (copy), v9 (copy), l_LocalPlayer_0 (copy), l_Players_0 (copy), v17 (copy), l_ReplicatedStorage_0 (copy), v166 (copy)
    if v11.CurMapVote then
        v11.CurMapVote:Destroy(true);
        v11.CurMapVote = nil;
    end;
    v25.Cache.InMatch = false;
    v8.MobileControls.Ingame.Visible = false;
    local v169 = v28.CurrentMatch and v28.CurrentMatch.SpectatingMatch;
    v9:StopSpectating();
    v8:SetExitButtonAction();
    if v28.CurrentMatch then
        v28.CurrentMatch.ActiveMatchMaid:CleanUp();
        if v28.CurrentMatch.Arena and v167 then
            l_LocalPlayer_0.CameraMode = Enum.CameraMode.Classic;
            local v170 = nil;
            local v171 = nil;
            for v172, _ in pairs(v167) do
                local l_l_Players_0_PlayerByUserId_2 = l_Players_0:GetPlayerByUserId((tonumber(v172)));
                if not l_l_Players_0_PlayerByUserId_2 or not v28.CurrentMatch.PlayerStats[v172] then
                    if tonumber(v172) < 0 then
                        v167[v172].kills = math.random(0, 10);
                        v167[v172].deaths = math.random(0, 10);
                    else
                        v167[v172] = nil;
                    end;
                else
                    local l_TotalKills_0 = v28.CurrentMatch.PlayerStats[v172].TotalKills;
                    local l_TotalDeaths_0 = v28.CurrentMatch.PlayerStats[v172].TotalDeaths;
                    v167[v172].kills = l_TotalKills_0;
                    v167[v172].deaths = l_TotalDeaths_0;
                    local v177 = l_TotalKills_0 / math.max(l_TotalKills_0 + l_TotalDeaths_0, 1);
                    if (not v171 or v171 < v177) and l_l_Players_0_PlayerByUserId_2 then
                        v171 = v177;
                        v170 = l_l_Players_0_PlayerByUserId_2;
                    end;
                end;
            end;
            local v178 = 1;
            for v179, _ in pairs(v167) do
                local v181 = tonumber(v179);
                local v182 = false;
                if v181 > 0 then
                    v182 = l_Players_0:GetPlayerByUserId((tonumber(v179)));
                end;
                if v182 == v170 then
                    v167[v179].idx = 1;
                else
                    v178 = v178 + 1;
                    v167[v179].idx = v178;
                end;
            end;
            local v183 = nil;
            local v184 = nil;
            if v28.CurrentMatch.MatchStats.MyTeam == "Alpha" then
                v183 = v28.CurrentMatch.MatchStats.AlphaWins;
                v184 = v28.CurrentMatch.MatchStats.BravoWins;
            else
                v183 = v28.CurrentMatch.MatchStats.BravoWins;
                v184 = v28.CurrentMatch.MatchStats.AlphaWins;
            end;
            local l_Arena_1 = v28.CurrentMatch.Arena;
            local l_Folder_3 = l_Arena_1:FindFirstChildOfClass("Folder");
            v17.Setup(v167, l_Folder_3:FindFirstChild("MatchEndCutscene"), v28.CurrentMatch.MapName, v183, v184, v28.CurrentMatch.SpectatingMatch, v168);
            v17:Trigger();
            l_Arena_1:Destroy();
        else
            v28.CurrentMatch.MatchStats.Grace = false;
            if v28.CurrentMatch.Arena then
                v28.CurrentMatch.Arena:Destroy();
            end;
        end;
        v28.CurrentMatch = nil;
    end;
    if not v169 and v25.Data.CareerWins == 1 and not v25.Data.HadFavoritePopUp then
        l_ReplicatedStorage_0.Remotes.PlayerData.DidFirstWinFavoritePopup:FireServer();
        v25.Data.HadFavoritePopUp = true;
        task.delay(1, function() --[[ Line: 939 ]]
            game:GetService("AvatarEditorService"):PromptSetFavorite(game.PlaceId, 1, true);
        end);
    end;
    v166();
end;
l_ReplicatedStorage_0.Remotes.Match:WaitForChild("EndMatch").OnClientEvent:Connect(v28.EndMatch);
l_ReplicatedStorage_0.Remotes.Other.EnterExitShootingRange.OnClientEvent:Connect(function(v187) --[[ Line: 949 ]]
    -- upvalues: v25 (copy), v8 (copy), l_LoadLighting_0 (copy), v26 (copy), l_LocalPlayer_0 (copy), l_RunService_0 (copy)
    v25.Cache.InShootingRange = v187;
    v8.CanShowMatchLeaderboard = v187;
    v8.MobileControls.Ingame.Visible = v187;
    if v187 then
        l_LoadLighting_0(workspace.ShootingRange.LightingConfig);
    else
        l_LoadLighting_0(workspace.Lobby.LightingConfig);
    end;
    v26(v8.InGameUI.Bottom.Username.mText, table.concat(string.split(string.upper(l_LocalPlayer_0.Name), ""), " "));
    v8.MenuUI.IngameLeaderboard.LeaderboardHolder.Visible = not v187;
    v8:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, not v187);
    v8:UpdateHealthbar(100, true);
    v8:HurtCheck(100);
    if v187 then
        v8:CloseAllTabs();
        v8:ResetIngameUI();
        v8:SetExitButtonAction("exit_shooting_range");
        v8.InGameUI.Top.Visible = false;
        if l_LocalPlayer_0.Character then
            local l_Head_0 = l_LocalPlayer_0.Character:FindFirstChild("Head");
            local v189 = l_Head_0 and l_Head_0:FindFirstChild("Stats");
            if v189 then
                v189.Enabled = false;
            end;
        end;
    else
        v8:SetExitButtonAction();
        v8.InGameUI.Enabled = false;
        v8.LobbyUI.Enabled = true;
        v8.MenuUI.IngameLeaderboard.Visible = false;
        v8:CheckMouseModal();
    end;
    if v187 then
        l_LocalPlayer_0.CameraMode = Enum.CameraMode.LockFirstPerson;
        return;
    else
        l_LocalPlayer_0.CameraMode = Enum.CameraMode.Classic;
        l_LocalPlayer_0.CameraMinZoomDistance = 5;
        l_RunService_0.RenderStepped:Wait();
        l_LocalPlayer_0.CameraMinZoomDistance = 0.5;
        return;
    end;
end);
script.IsPlayerFriendly.OnInvoke = function(v190) --[[ Line: 996 ]]
    -- upvalues: v28 (copy)
    return v28:IsPlayerFriendly(v190);
end;
script.IsPlayerAlive.OnInvoke = function(v191) --[[ Line: 999 ]]
    -- upvalues: v28 (copy)
    return v28:IsPlayerAlive(v191);
end;
script.ExitMatchSpectating.Event:Connect(v28.EndMatch);
v11.OnNewVote(function() --[[ Line: 1004 ]]
    -- upvalues: v28 (copy)
    if not v28.CurrentMatch then
        return;
    else
        v28.EndMatch();
        return;
    end;
end);
v10:OnSettingChanged("HUDDisabled", function(_, v193) --[[ Line: 1012 ]]
    -- upvalues: l_LocalPlayer_0 (copy), v28 (copy), v25 (copy)
    if v193 then
        l_LocalPlayer_0.PlayerGui.InGameUI.Enabled = false;
        return;
    else
        l_LocalPlayer_0.PlayerGui.InGameUI.Enabled = not not v28.CurrentMatch or v25.Cache.InShootingRange and true or false;
        return;
    end;
end);
return v28;