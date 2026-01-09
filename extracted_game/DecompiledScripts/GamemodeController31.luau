local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_TextService_0 = game:GetService("TextService");
local l_Players_0 = game:GetService("Players");
local v4 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v5 = require(l_ReplicatedStorage_0.Modules.Configs.Misc.GamemodeConfig);
local v6 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local v7 = require(l_ReplicatedStorage_0.Modules.Misc.UIGradientTransparencyFade);
local v8 = require(l_ReplicatedStorage_0.Modules.Shared.Continents);
local v9 = require(l_ReplicatedStorage_0.Modules.Misc.TeleportAsync);
local v10 = require(l_ReplicatedStorage_0.Modules.Shared.Cache);
local v11 = {
    _filters = {
        regionIdx = 0, 
        hideFull = true
    }, 
    _gamemodePlayerCountCache = v10.new(3, true)
};
local v12 = l_RunService_0:IsStudio();
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = nil;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_Gamemodes_0 = l_ReplicatedStorage_0.Assets.UI._Templates.Gamemodes;
local l_Variables_0 = l_ReplicatedStorage_0.Variables;
local v20 = false;
local function v26(v21) --[[ Line: 83 ]] --[[ Name: comma_value ]]
    local v22 = tostring(v21);
    local _ = nil;
    repeat
        local v24, v25 = string.gsub(v22, "^(-?%d+)(%d%d%d)", "%1,%2");
        v22 = v24;
    until v25 == 0;
    return v22;
end;
local function v33(v27, v28, v29, v30, v31) --[[ Line: 95 ]] --[[ Name: scaleTextLabel ]]
    -- upvalues: l_TextService_0 (copy)
    local l_l_TextService_0_TextSize_0 = l_TextService_0:GetTextSize(v27.Text, v27.TextSize, Enum.Font.GothamBold, Vector2.new(v28 or v27.Size.X.Offset, v29 or v27.Size.Y.Offset));
    v27.Size = UDim2.fromOffset(l_l_TextService_0_TextSize_0.X + (v30 or 0), l_l_TextService_0_TextSize_0.Y + (v31 or 0));
end;
local function _(v34, v35) --[[ Line: 105 ]] --[[ Name: Teleport ]]
    -- upvalues: v20 (ref), v12 (copy), v9 (copy)
    if v20 then
        return;
    elseif v12 then
        print((("[STUDIO] - [%*]:Would teleport to Place ID %*%*."):format(script.Name, tostring(v34), if v35 then (" with Job ID %*"):format(v35) else "")));
        return;
    else
        v20 = true;
        v9(v34, v35);
        v20 = false;
        return;
    end;
end;
local function _(v37) --[[ Line: 121 ]] --[[ Name: CheckSatisfiesRequirementsForGamemode ]]
    -- upvalues: v5 (copy), l_LocalPlayer_0 (copy)
    local v38 = v5[v37];
    if v38.Requirement and v38.Requirement.Type == "lvl" then
        return (l_LocalPlayer_0:GetAttribute("Level") or 0) >= v38.Requirement.Value;
    else
        return true;
    end;
end;
local function _(v40) --[[ Line: 133 ]] --[[ Name: GetRequirementHintForGamemode ]]
    if v40.Type == "lvl" then
        return (("LEVEL %*+ REQUIRED"):format((tostring(v40.Value))));
    else
        return "";
    end;
end;
local function _(v42, v43) --[[ Line: 141 ]] --[[ Name: SetModeImageButtonStyle ]]
    -- upvalues: v6 (copy)
    v43.Image = v42.ImageId;
    v43.LayoutOrder = v42.UILayoutOrder;
    v6(v43.mText, v42.NiceName);
    if v42.Requirement then
        local l_TopText_0 = v43.TopText;
        local l_Requirement_0 = v42.Requirement;
        l_TopText_0.Text = if l_Requirement_0.Type == "lvl" then ("LEVEL %*+ REQUIRED"):format((tostring(l_Requirement_0.Value))) else "";
        return;
    else
        v43.TopText.Visible = false;
        return;
    end;
end;
local function v52(v47) --[[ Line: 155 ]] --[[ Name: GetFriendJobIDsForMode ]]
    -- upvalues: v5 (copy), l_LocalPlayer_0 (copy)
    local v48 = {};
    local v49 = v5[v47];
    for _, v51 in l_LocalPlayer_0:GetFriendsOnline() do
        if v51.PlaceId and v51.GameId and (v49.PID == v51.PlaceId or v49.AssociatedPIDs and table.find(v49.AssociatedPIDs, v51.PlaceId)) then
            table.insert(v48, v51.GameId);
        end;
    end;
    if #v48 == 0 then
        return nil;
    else
        return v48;
    end;
end;
local function v56(v53) --[[ Line: 174 ]] --[[ Name: ServerFrameConformToFilter ]]
    -- upvalues: v11 (copy)
    local v54 = false;
    local v55 = false;
    v54 = v11._filters.regionIdx == 0 or v53:GetAttribute("region") == v11._filters.regionIdx;
    v55 = not v11._filters.hideFull or (v53:GetAttribute("plrcnt") or 0) < 50;
    v53.Visible = v54 and v55;
end;
local function v59() --[[ Line: 195 ]] --[[ Name: FilterServerList ]]
    -- upvalues: v15 (ref), v56 (copy)
    for _, v58 in v15.Contents:GetChildren() do
        if v58.Name ~= "Divider" and v58:IsA("Frame") then
            v56(v58);
        end;
    end;
end;
local function _(v60) --[[ Line: 203 ]] --[[ Name: CheckAreWeInThisGamemode ]]
    local v61 = true;
    if v60.PID ~= game.PlaceId then
        v61 = v60.AssociatedPIDs and table.find(v60.AssociatedPIDs, game.PlaceId);
    end;
    return v61;
end;
v11.Init = function() --[[ Line: 207 ]] --[[ Name: Init ]]
    -- upvalues: l_Variables_0 (copy), v4 (copy), v13 (ref), v14 (ref), v15 (ref), v5 (copy), l_Gamemodes_0 (copy), v6 (copy), v11 (copy), v20 (ref), v12 (copy), v9 (copy)
    if l_Variables_0.SvIsPrivateServer.Value then
        v4.LobbyUI.Bottom.Buttons.Gamemodes.Visible = false;
        return;
    else
        v13 = v4.MenuUI.GamemodeSelector;
        v14 = v13.ModesHolder;
        v15 = v13.ServerBrowserHolder;
        for v63, v64 in v5 do
            local v65 = l_Gamemodes_0.Mode:Clone();
            v65.Name = v63;
            v65.Image = v64.ImageId;
            v65.LayoutOrder = v64.UILayoutOrder;
            v6(v65.mText, v64.NiceName);
            if v64.Requirement then
                local l_TopText_1 = v65.TopText;
                local l_Requirement_1 = v64.Requirement;
                l_TopText_1.Text = if l_Requirement_1.Type == "lvl" then ("LEVEL %*+ REQUIRED"):format((tostring(l_Requirement_1.Value))) else "";
            else
                v65.TopText.Visible = false;
            end;
            v4:InitializeButton(v65, function() --[[ Line: 223 ]]
                -- upvalues: v11 (ref), v63 (copy)
                if v11._modeSelected == v63 then
                    return;
                else
                    v11:_selectMode(v63);
                    return;
                end;
            end, false, 0);
            v65.Parent = v14.Contents;
            local v68 = true;
            if v64.PID ~= game.PlaceId then
                v68 = v64.AssociatedPIDs and table.find(v64.AssociatedPIDs, game.PlaceId);
            end;
            if v68 then
                v11._modeSelected = v63;
            end;
        end;
        v4:InitializeButton(v14.ButtonHolder.Servers, function() --[[ Line: 239 ]]
            -- upvalues: v11 (ref)
            v11:_gotoServerBrowser();
        end, false, 5);
        v4:InitializeButton(v14.ButtonHolder.Play, function() --[[ Line: 242 ]]
            -- upvalues: v5 (ref), v11 (ref), v20 (ref), v12 (ref), v9 (ref)
            local l_PID_0 = v5[v11._modeSelected].PID;
            if v20 then
                return;
            elseif v12 then
                print((("[STUDIO] - [%*]:Would teleport to Place ID %*."):format(script.Name, (tostring(l_PID_0)))));
                return;
            else
                v20 = true;
                v9(l_PID_0, nil);
                v20 = false;
                return;
            end;
        end, false, 5);
        v4:InitializeButton(v15.NoServersFoundHolder.Play, function() --[[ Line: 245 ]]
            -- upvalues: v5 (ref), v11 (ref), v20 (ref), v12 (ref), v9 (ref)
            local l_PID_1 = v5[v11._modeSelected].PID;
            if v20 then
                return;
            elseif v12 then
                print((("[STUDIO] - [%*]:Would teleport to Place ID %*."):format(script.Name, (tostring(l_PID_1)))));
                return;
            else
                v20 = true;
                v9(l_PID_1, nil);
                v20 = false;
                return;
            end;
        end, false, 5);
        v4:InitializeButton(v15.ServerBrowserCloseBtn, function() --[[ Line: 249 ]]
            -- upvalues: v11 (ref)
            v11:_gotoModeSelection();
        end, false, 5);
        v4:InitializeButton(v15.Filters.Mode, function() --[[ Line: 254 ]]
            -- upvalues: v11 (ref)
            v11:_gotoModeSelection();
        end, false, 5);
        v4:InitializeButton(v15.Filters.HideFull, function() --[[ Line: 257 ]]
            -- upvalues: v11 (ref)
            v11:_setHideFullServersFilter(not v11._filters.hideFull);
        end, false, 5);
        v4:InitializeButton(v15.Filters.Region, function() --[[ Line: 260 ]]
            -- upvalues: v11 (ref)
            v11:_setRegionFilter(true);
        end, false, 5);
        v4:InitializeButton(v15.Filters.Refresh, function() --[[ Line: 263 ]]
            -- upvalues: v11 (ref)
            v11:_fetchServerListForCurrentMode();
        end, false, 5);
        v4:OnTabClosed("Gamemodes", function() --[[ Line: 267 ]]
            -- upvalues: v11 (ref)
            v11:_gotoModeSelection();
        end);
        v4:OnTabOpened("Gamemodes", function() --[[ Line: 270 ]]
            -- upvalues: v11 (ref)
            v11:_gotoModeSelection();
        end);
        v11:_selectMode(v11._modeSelected);
        return;
    end;
end;
v11._setRegionFilter = function(v71, v72) --[[ Line: 277 ]] --[[ Name: _setRegionFilter ]]
    -- upvalues: v8 (copy), v6 (copy), v15 (ref), v59 (copy)
    if v72 then
        v71._filters.regionIdx = v71._filters.regionIdx + 1;
        if not v8.ContinentNames[v71._filters.regionIdx] then
            v71._filters.regionIdx = 0;
        end;
    end;
    v6(v15.Filters.Region.mText, v71._filters.regionIdx == 0 and "ALL REGIONS" or string.upper(v8.ContinentNames[v71._filters.regionIdx]));
    v59();
end;
v11._setHideFullServersFilter = function(v73, v74) --[[ Line: 292 ]] --[[ Name: _setHideFullServersFilter ]]
    -- upvalues: v6 (copy), v15 (ref), v59 (copy)
    if v74 ~= nil then
        v73._filters.hideFull = v74;
    end;
    v6(v15.Filters.HideFull.mText, v73._filters.hideFull and "YES" or "NO");
    v59();
end;
v11._selectMode = function(v75, v76) --[[ Line: 303 ]] --[[ Name: _selectMode ]]
    -- upvalues: v16 (ref), v5 (copy), v14 (ref), v6 (copy), v7 (copy), l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy), v26 (copy), v33 (copy)
    if v16 then
        task.cancel(v16);
        v16 = nil;
    end;
    v75._modeSelected = v76;
    local v77 = v5[v76];
    v14.SelectedModeDescription.Text = v77.Description;
    local l_SelectedMode_0 = v14.SelectedMode;
    l_SelectedMode_0.Image = v77.ImageId;
    l_SelectedMode_0.LayoutOrder = v77.UILayoutOrder;
    v6(l_SelectedMode_0.mText, v77.NiceName);
    if v77.Requirement then
        local l_TopText_2 = l_SelectedMode_0.TopText;
        local l_Requirement_2 = v77.Requirement;
        l_TopText_2.Text = if l_Requirement_2.Type == "lvl" then ("LEVEL %*+ REQUIRED"):format((tostring(l_Requirement_2.Value))) else "";
    else
        l_SelectedMode_0.TopText.Visible = false;
    end;
    v16 = task.spawn(v7, v14.SelectedModeDescription.UIGradient, 0.2, 0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local v81 = v5[v76];
    if not v81.Requirement or not (v81.Requirement.Type == "lvl") or (l_LocalPlayer_0:GetAttribute("Level") or 0) >= v81.Requirement.Value then
        l_SelectedMode_0 = v14.ButtonHolder.Play;
        local v82 = true;
        if v77.PID ~= game.PlaceId then
            v82 = v77.AssociatedPIDs and table.find(v77.AssociatedPIDs, game.PlaceId);
        end;
        l_SelectedMode_0.Visible = not v82;
        v14.ButtonHolder.PlayRestricted.Visible = false;
    else
        v14.ButtonHolder.Play.Visible = false;
        l_SelectedMode_0 = v14.ButtonHolder.PlayRestricted.RequirementTxt;
        local l_Requirement_3 = v77.Requirement;
        l_SelectedMode_0.Text = if l_Requirement_3.Type == "lvl" then ("LEVEL %*+ REQUIRED"):format((tostring(l_Requirement_3.Value))) else "";
        v14.ButtonHolder.PlayRestricted.Visible = true;
    end;
    task.spawn(function() --[[ Line: 325 ]]
        -- upvalues: v75 (copy), v76 (copy), l_ReplicatedStorage_0 (ref), v14 (ref), v26 (ref), v33 (ref)
        local l_ItemByIdentifier_0 = v75._gamemodePlayerCountCache:GetItemByIdentifier(v76);
        if not l_ItemByIdentifier_0 then
            l_ItemByIdentifier_0 = l_ReplicatedStorage_0.Remotes.Other.GetGamemodePlayercount:InvokeServer(v76);
            if v75._modeSelected ~= v76 then
                v75._gamemodePlayerCountCache:AddItem(l_ItemByIdentifier_0, v76);
                return;
            end;
        end;
        if l_ItemByIdentifier_0 then
            v14.SelectedMode.OnlineText.Text = ("%* ONLINE"):format((v26(l_ItemByIdentifier_0)));
            v33(v14.SelectedMode.OnlineText, 128, 128, 5, 5);
            v14.SelectedMode.OnlineText.Visible = true;
            v75._gamemodePlayerCountCache:AddItem(l_ItemByIdentifier_0, v76);
            return;
        else
            v14.SelectedMode.OnlineText.Visible = false;
            return;
        end;
    end);
end;
v11._gotoServerBrowser = function(v85) --[[ Line: 350 ]] --[[ Name: _gotoServerBrowser ]]
    -- upvalues: v14 (ref), v15 (ref), v6 (copy), v5 (copy)
    v14.Visible = false;
    v15.Visible = true;
    v85:_setRegionFilter(false);
    v85:_setHideFullServersFilter(nil);
    v6(v15.Filters.Mode.mText, v5[v85._modeSelected].NiceName);
    v85:_fetchServerListForCurrentMode();
end;
v11._gotoModeSelection = function(_) --[[ Line: 361 ]] --[[ Name: _gotoModeSelection ]]
    -- upvalues: v14 (ref), v15 (ref)
    v14.Visible = true;
    v15.Visible = false;
end;
v11._fetchServerListForCurrentMode = function(v87) --[[ Line: 366 ]] --[[ Name: _fetchServerListForCurrentMode ]]
    -- upvalues: v15 (ref), l_ReplicatedStorage_0 (copy), v52 (copy), v4 (copy)
    if v87._fetchingServerList then
        return;
    else
        v87._fetchingServerList = true;
        v87:_clearServerList();
        v87:_loadingCircle(true);
        v15.NoServersFoundHolder.Visible = false;
        v15.Contents.Visible = false;
        local v88 = nil;
        local l_status_0, l_result_0 = pcall(function() --[[ Line: 382 ]]
            -- upvalues: v88 (ref), l_ReplicatedStorage_0 (ref), v87 (copy), v52 (ref)
            v88 = l_ReplicatedStorage_0.Remotes.Other.GetServersForGamemode:InvokeServer(v87._modeSelected, (v52(v87._modeSelected)));
        end);
        v87:_loadingCircle(false);
        if v88 then
            v87:_implementServerList(v88.ReadableServers, v87._modeSelected);
        else
            if not l_status_0 then
                warn("Failed to load servers, error message: " .. (l_result_0 or "Unknown error."));
            end;
            v4:ErrorText("Failed to load servers.");
        end;
        v87._fetchingServerList = false;
        return;
    end;
end;
v11._clearServerList = function(_) --[[ Line: 401 ]] --[[ Name: _clearServerList ]]
    -- upvalues: v15 (ref)
    for _, v93 in v15.Contents:GetChildren() do
        if v93.Name ~= "Divider" and v93:IsA("Frame") then
            v93:Destroy();
        end;
    end;
end;
v11._loadingCircle = function(_, v95) --[[ Line: 409 ]] --[[ Name: _loadingCircle ]]
    -- upvalues: v15 (ref), l_RunService_0 (copy)
    local l_Loading_0 = v15.Loading;
    l_Loading_0.Rotation = 0;
    l_Loading_0.Visible = v95;
    task.spawn(function() --[[ Line: 415 ]]
        -- upvalues: l_Loading_0 (copy), l_RunService_0 (ref)
        while l_Loading_0.Visible do
            l_Loading_0.Rotation = l_Loading_0.Rotation + l_RunService_0.RenderStepped:Wait() * 180;
        end;
    end);
end;
v11._implementServerList = function(_, v98, v99) --[[ Line: 422 ]] --[[ Name: _implementServerList ]]
    -- upvalues: v5 (copy), l_LocalPlayer_0 (copy), v15 (ref), v8 (copy), l_Gamemodes_0 (copy), v6 (copy), v4 (copy), v20 (ref), v12 (copy), v9 (copy), v56 (copy)
    if #v98 == 0 then
        local v100 = v5[v99];
        if not v100.Requirement or not (v100.Requirement.Type == "lvl") or (l_LocalPlayer_0:GetAttribute("Level") or 0) >= v100.Requirement.Value then
            v100 = v5[v99];
            local v101 = true;
            if v100.PID ~= game.PlaceId then
                v101 = v100.AssociatedPIDs and table.find(v100.AssociatedPIDs, game.PlaceId);
            end;
            if v101 then
                v15.NoServersFoundHolder.Play.Visible = false;
                v15.NoServersFoundHolder.PlayRestricted.Visible = false;
                v15.NoServersFoundHolder.Notice.Text = "No servers found or failed to find servers.\n\nPlease try again later.";
            else
                v15.NoServersFoundHolder.Play.Visible = true;
                v15.NoServersFoundHolder.PlayRestricted.Visible = false;
                v15.NoServersFoundHolder.Notice.Text = "No servers found or failed to find servers.\n\nClick the button below to quick join.";
            end;
        else
            v15.NoServersFoundHolder.Play.Visible = false;
            v15.NoServersFoundHolder.PlayRestricted.Visible = true;
        end;
        v15.NoServersFoundHolder.Visible = true;
        v15.Contents.Visible = false;
        return;
    else
        v15.NoServersFoundHolder.Visible = false;
        v15.Contents.Visible = true;
        local v102 = v5[v99];
        local l_l_LocalPlayer_0_FriendsOnline_0 = l_LocalPlayer_0:GetFriendsOnline();
        local function v109(v104, v105) --[[ Line: 465 ]] --[[ Name: getFriendsInServer ]]
            -- upvalues: l_l_LocalPlayer_0_FriendsOnline_0 (copy)
            local v106 = {};
            for _, v108 in l_l_LocalPlayer_0_FriendsOnline_0 do
                if v108.GameId == v104.JobID and v108.PlaceId == v104.PlaceID then
                    if v105 then
                        return true;
                    else
                        table.insert(v106, v108.VisitorId);
                    end;
                end;
            end;
            if v105 then
                return false;
            else
                return v106;
            end;
        end;
        table.sort(v98, function(v110, v111) --[[ Line: 486 ]]
            -- upvalues: v109 (copy)
            local v112 = v109(v110, true);
            local v113 = v109(v111, true);
            if v112 and not v113 then
                return true;
            elseif v113 and not v112 then
                return false;
            else
                return v110.PlayerCnt > v111.PlayerCnt;
            end;
        end);
        for v114, v115 in v98 do
            local v116 = v109(v115);
            if (os.time() - v115.CreatedOn <= 604800 or #v116 ~= 0) and v115.PlayerCnt ~= 0 then
                local v117 = "N/A";
                if v115.Region then
                    v117 = v8.ContinentNames[v115.Region] or "N/A";
                end;
                local v118 = l_Gamemodes_0.Server:Clone();
                v6(v118.ID.mText, v115.JobID);
                v6(v118.mName.mText, (("%* (%*)"):format(string.format(v102.ServerName, v114), (string.upper(v117)))));
                local v119 = ("Players %*/50"):format((tostring(v115.PlayerCnt)));
                local v120 = #v116;
                if v120 > 0 then
                    for v121, v122 in v116 do
                        if v121 <= 4 then
                            local v123 = v118.Players[string.format("Friend_%d", v121)];
                            if v122 < 0 then
                                v123.Image = "rbxthumb://type=AvatarHeadShot&id=516805490&w=100&h=100";
                            else
                                v123.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=100&h=100"):format(v122);
                            end;
                            v123.Visible = true;
                        else
                            break;
                        end;
                    end;
                    if v120 > 4 then
                        v118.Players.Friend_Plus.Visible = true;
                        v118.Players.Friend_Plus.mText.Text = ("+%*"):format((tostring(v120 - 4)));
                    end;
                    v119 = v119 .. (" <font color=\"rgb(222, 188, 64)\"><font size=\"10\">(%* Friend%* Playing)</font></font>"):format(tostring(v120), v120 > 1 and "s" or "");
                end;
                v4:InitializeButton(v118.Join, function() --[[ Line: 548 ]]
                    -- upvalues: v115 (copy), v20 (ref), v12 (ref), v9 (ref)
                    local l_PlaceID_0 = v115.PlaceID;
                    local l_JobID_0 = v115.JobID;
                    if v20 then
                        return;
                    elseif v12 then
                        print((("[STUDIO] - [%*]:Would teleport to Place ID %*%*."):format(script.Name, tostring(l_PlaceID_0), if l_JobID_0 then (" with Job ID %*"):format(l_JobID_0) else "")));
                        return;
                    else
                        v20 = true;
                        v9(l_PlaceID_0, l_JobID_0);
                        v20 = false;
                        return;
                    end;
                end, false, 5);
                v118:SetAttribute("plrcnt", v115.PlayerCnt);
                v118:SetAttribute("region", v115.Region);
                v118.Players.Count.Text = v119;
                v118.LayoutOrder = v114;
                v56(v118);
                v118.Parent = v15.Contents;
            end;
        end;
        return;
    end;
end;
return v11;