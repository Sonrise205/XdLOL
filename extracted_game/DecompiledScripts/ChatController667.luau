local v0 = {};
local l_TextChatService_0 = game:GetService("TextChatService");
local l_ChatInputBarConfiguration_0 = l_TextChatService_0:WaitForChild("ChatInputBarConfiguration");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_Players_0 = game:GetService("Players");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v6 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local l_RBXGeneral_0 = l_TextChatService_0:WaitForChild("TextChannels"):WaitForChild("RBXGeneral");
local function _() --[[ Line: 23 ]] --[[ Name: get_greeting ]]
    local v8 = (tonumber(os.date("%H")) or 12) % 24;
    if v8 < 5 then
        return "Good evening";
    elseif v8 < 12 then
        return "Good morning";
    elseif v8 < 18 then
        return "Good afternoon";
    else
        return "Good evening";
    end;
end;
local v10 = Color3.fromRGB(34, 255, 86);
local v11 = Color3.fromRGB(214, 71, 55);
local v12 = Color3.fromRGB(129, 129, 129);
v0.AddToChannelAsync = function(_, v14, v15) --[[ Line: 48 ]] --[[ Name: AddToChannelAsync ]]
    -- upvalues: l_TextChatService_0 (copy), l_ChatInputBarConfiguration_0 (copy)
    local v16 = nil;
    if v14 ~= nil then
        v16 = l_TextChatService_0.MatchChannels:WaitForChild(v14, 3);
        if v16 == nil then
            warn("failed to find channel", v14);
        end;
    end;
    if v16 == nil then
        v16 = l_TextChatService_0.TextChannels.RBXGeneral;
        v15 = "Lobby";
    end;
    l_ChatInputBarConfiguration_0.TargetTextChannel = v16;
    v16:DisplaySystemMessage(string.format("You are now chatting in '%s'.", v15 or v16.Name));
end;
v0.DisplaySystemMessage = function(_, v18, v19) --[[ Line: 69 ]] --[[ Name: DisplaySystemMessage ]]
    -- upvalues: v6 (copy), l_RBXGeneral_0 (copy)
    if v19 and v6.CurrentMatch and v6.CurrentMatch.Arena and not v6.CurrentMatch.SpectatingMatch then
        return;
    else
        l_RBXGeneral_0:DisplaySystemMessage(v18);
        return;
    end;
end;
v0.Init = function(v20) --[[ Line: 77 ]] --[[ Name: Init ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_TextChatService_0 (copy), l_Players_0 (copy), v6 (copy), l_LocalPlayer_0 (copy), v10 (copy), v11 (copy), v12 (copy)
    l_ReplicatedStorage_0.Remotes.Chat.NewChannel.OnClientEvent:Connect(function(v21, v22) --[[ Line: 78 ]]
        -- upvalues: v20 (copy)
        v20:AddToChannelAsync(v21, v22);
    end);
    l_TextChatService_0.OnIncomingMessage = function(v23) --[[ Line: 82 ]]
        -- upvalues: l_Players_0 (ref), l_TextChatService_0 (ref), v6 (ref), l_LocalPlayer_0 (ref), v10 (ref), v11 (ref), v12 (ref)
        if v23.TextSource == nil then
            return;
        else
            local l_TextChatMessageProperties_0 = Instance.new("TextChatMessageProperties");
            l_TextChatMessageProperties_0.PrefixText = v23.PrefixText;
            local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId(v23.TextSource.UserId);
            if not l_l_Players_0_PlayerByUserId_0 then
                return l_TextChatMessageProperties_0;
            else
                local l_l_l_Players_0_PlayerByUserId_0_Attribute_0 = l_l_Players_0_PlayerByUserId_0:GetAttribute("RCT");
                if l_l_l_Players_0_PlayerByUserId_0_Attribute_0 and not l_l_Players_0_PlayerByUserId_0:GetAttribute("RCTD") then
                    l_TextChatMessageProperties_0.PrefixText = string.format("<font color=\"rgb(255, 0, 0)\">[%s]</font> ", l_l_l_Players_0_PlayerByUserId_0_Attribute_0) .. l_TextChatMessageProperties_0.PrefixText;
                end;
                if not v23.TextChannel or v23.TextChannel.Parent ~= l_TextChatService_0.MatchChannels or not v6.CurrentMatch then
                    return l_TextChatMessageProperties_0;
                elseif v23.TextSource.UserId == l_LocalPlayer_0.UserId and not v23.TextSource.CanSend and v23.Status == Enum.TextChatMessageStatus.Sending then
                    v23.TextChannel:DisplaySystemMessage("<font color=\"rgb(255, 0, 0)\">As a spectator, you can only talk during intermissions!</font>");
                    v23.Text = "";
                    return l_TextChatMessageProperties_0;
                else
                    local v27 = nil;
                    local v28 = nil;
                    if v6.CurrentMatch.SpectatingMatch then
                        local v29 = nil;
                        for _, v31 in pairs(v6.CurrentMatch.Teams.Team_A.Players) do
                            if v31.pl == l_l_Players_0_PlayerByUserId_0 then
                                v29 = "alpha";
                                break;
                            end;
                        end;
                        if not v29 then
                            for _, v33 in pairs(v6.CurrentMatch.Teams.Team_B.Players) do
                                if v33.pl == l_l_Players_0_PlayerByUserId_0 then
                                    v29 = "bravo";
                                    break;
                                end;
                            end;
                        end;
                        local v34 = false;
                        if v29 == "alpha" then
                            v34 = true;
                            v28 = "[Team Alpha]";
                            v27 = v10;
                        elseif v29 == "bravo" then
                            v34 = true;
                            v28 = "[Team Bravo]";
                            v27 = v11;
                        else
                            v28 = "[Spectator]";
                            v27 = v12;
                        end;
                        if v34 and not v6:IsPlayerAlive(l_l_Players_0_PlayerByUserId_0) then
                            v28 = "<font color=\"rgb(90, 90, 90)\">*DEAD*</font> " .. v28;
                        end;
                    else
                        if l_l_Players_0_PlayerByUserId_0 == l_LocalPlayer_0 then
                            v28 = "[You]";
                            v27 = v10;
                        elseif v6:IsPlayerFriendly(l_l_Players_0_PlayerByUserId_0) then
                            v28 = "[Friend]";
                            v27 = v10;
                        elseif table.find(v6.CurrentMatch.Players, l_l_Players_0_PlayerByUserId_0) then
                            v28 = "[Enemy]";
                            v27 = v11;
                        else
                            v28 = "[Spectator]";
                            v27 = v12;
                        end;
                        if not v6:IsPlayerAlive(l_l_Players_0_PlayerByUserId_0) then
                            v28 = "<font color=\"rgb(90, 90, 90)\">*DEAD*</font> " .. v28;
                        end;
                    end;
                    l_TextChatMessageProperties_0.PrefixText = string.format("<font color=\"rgb(%s, %s, %s)\">%s %s</font>", tostring((math.floor(v27.R * 255))), tostring((math.floor(v27.G * 255))), tostring((math.floor(v27.B * 255))), v28, l_TextChatMessageProperties_0.PrefixText);
                    return l_TextChatMessageProperties_0;
                end;
            end;
        end;
    end;
    local v35 = "<b>%s, %s. Welcome to SNIPER DUELS.</b>";
    local v36 = (tonumber(os.date("%H")) or 12) % 24;
    v20:DisplaySystemMessage(v35:format(v36 < 5 and "Good evening" or v36 < 12 and "Good morning" or v36 < 18 and "Good afternoon" or "Good evening", l_LocalPlayer_0.DisplayName));
    v20:DisplaySystemMessage("<font color=\"rgb(245,183,39)\">This game is currently a work in progress. Expect unfinished content and bugs.</font>");
    l_ReplicatedStorage_0.Remotes.Chat.SystemMessage.OnClientEvent:Connect(function(v37, v38) --[[ Line: 183 ]]
        -- upvalues: v20 (copy)
        v20:DisplaySystemMessage(v37, v38);
    end);
end;
return v0;