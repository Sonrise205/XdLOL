local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_SoundService_0 = game:GetService("SoundService");
local l_GuiService_0 = game:GetService("GuiService");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v10 = require(l_ReplicatedStorage_0.Modules.Shared.NetworkShared);
local v11 = require(l_ReplicatedStorage_0.Modules.Controllers.CrosshairController);
local v12 = require(l_ReplicatedStorage_0.Modules.Controllers.Effects);
local v13 = require(l_ReplicatedStorage_0.Modules.Controllers.EnvironmentalSound);
local v14 = require(l_ReplicatedStorage_0.Modules.Shared.IncrementalLoad);
local v15 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v16 = require(l_ReplicatedStorage_0.Modules.Controllers.CharmRuntimeController);
v0.PlaySnd = function(v17) --[[ Line: 32 ]] --[[ Name: PlaySnd ]]
    -- upvalues: v13 (copy), l_RunService_0 (copy)
    if not v17 then
        return;
    else
        if v17.SoundGroup then
            local v18 = if not v17.Parent then nil else if v17.Parent:IsA("BasePart") then v17.Parent.CFrame.Position else if v17.Parent:IsA("Attachment") then v17.Parent.WorldCFrame.Position else nil;
            if v18 then
                local l_og_sg_0 = v17:FindFirstChild("og_sg");
                if not l_og_sg_0 then
                    l_og_sg_0 = v17.SoundGroup;
                    local l_ObjectValue_0 = Instance.new("ObjectValue");
                    l_ObjectValue_0.Name = "og_sg";
                    l_ObjectValue_0.Value = l_og_sg_0;
                    l_ObjectValue_0.Parent = v17;
                else
                    l_og_sg_0 = l_og_sg_0.Value;
                end;
                v13:SetSoundGroup(v17, l_og_sg_0, v18);
            end;
        end;
        v17:Play();
        task.defer(function() --[[ Line: 70 ]]
            -- upvalues: v17 (copy), l_RunService_0 (ref)
            while v17.IsPlaying do
                if not v17 or not v17.Parent or not v17:IsDescendantOf(workspace) then
                    if v17 and v17.Parent then
                        v17:Stop();
                        return;
                    else
                        break;
                    end;
                else
                    l_RunService_0.Heartbeat:Wait();
                end;
            end;
        end);
        return;
    end;
end;
v0.Notification = function(v21, v22) --[[ Line: 85 ]] --[[ Name: Notification ]]
    -- upvalues: l_StarterGui_0 (copy)
    l_StarterGui_0:SetCore("SendNotification", v21);
    if v22 then
        v22:Play();
    end;
end;
v0.GetPlatform = function() --[[ Line: 94 ]] --[[ Name: GetPlatform ]]
    -- upvalues: l_UserInputService_0 (copy), v10 (copy), l_GuiService_0 (copy)
    if not l_UserInputService_0.KeyboardEnabled and l_UserInputService_0.TouchEnabled then
        return v10.Constants.Platforms.Mobile;
    elseif l_GuiService_0:IsTenFootInterface() then
        return v10.Constants.Platforms.Console;
    else
        return v10.Constants.Platforms.Desktop;
    end;
end;
v0.Hitmarker = function(v23, v24, v25, v26, v27) --[[ Line: 105 ]] --[[ Name: Hitmarker ]]
    -- upvalues: v11 (copy), v12 (copy)
    v11:Hitmarker(v23, v24);
    if v26 and v27 then
        v12:DmgIndicator(v27, v26);
    end;
    if v25 then
        v12:DamageHighlight(v25, false);
    end;
end;
local v35 = {
    Map = function(v28, v29) --[[ Line: 116 ]] --[[ Name: Map ]]
        -- upvalues: v14 (copy), l_ReplicatedStorage_0 (copy), v10 (copy)
        for _, v31 in pairs(workspace:GetChildren()) do
            if v31.Name == "Arena" then
                v31:Destroy();
            end;
        end;
        local v32 = Instance.fromExisting(v29);
        local l_Name_0 = v29.Name;
        v32.Name = "map_loading";
        v32:AddTag("StreamedMap");
        v32.Parent = workspace;
        local v34 = pcall(v14, v29, v32);
        if v29.Parent then
            v29:Destroy();
        end;
        if not v34 then
            if v32.Parent then
                v32:Destroy();
            end;
            l_ReplicatedStorage_0.Remotes.Other.ContentStream:FireServer(v10.Constants.ContentStreamEnum.ResponseIDs.Retry, v28);
            return;
        else
            v32.Name = l_Name_0;
            return;
        end;
    end
};
v0.ContentStreamReceive = function(v36, v37, v38, v39, ...) --[[ Line: 149 ]] --[[ Name: ContentStreamReceive ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_ReplicatedStorage_0 (copy), v10 (copy), l_RunService_0 (copy), v35 (copy)
    local v40 = l_LocalPlayer_0.PlayerGui:WaitForChild(tostring(v36), 20);
    if not v40 then
        l_ReplicatedStorage_0.Remotes.Other.ContentStream:FireServer(v10.Constants.ContentStreamEnum.ResponseIDs.Retry, v36);
        return;
    else
        if v38 ~= -1 then
            local v41 = 0;
            local v42 = false;
            while not v42 and v41 < 20 do
                v41 = v41 + l_RunService_0.Heartbeat:Wait();
                if #v40:GetDescendants() ~= v38 then
                    v42 = false;
                else
                    v42 = true;
                end;
            end;
            if not v42 then
                l_ReplicatedStorage_0.Remotes.Other.ContentStream:FireServer(v10.Constants.ContentStreamEnum.ResponseIDs.Retry, v36);
                return;
            else
                v40.Name = v37;
                v35[v10.GetKeyFromBuffer(v10.Constants.ContentStreamEnum.ContextIDs, v39)](v36, v40, ...);
                l_ReplicatedStorage_0.Remotes.Other.ContentStream:FireServer(v10.Constants.ContentStreamEnum.ResponseIDs.Success, v36);
            end;
        end;
        return;
    end;
end;
local v43 = 0;
v0.Announcement = function(v44, v45) --[[ Line: 181 ]] --[[ Name: Announcement ]]
    -- upvalues: l_Players_0 (copy), v43 (ref), v15 (copy), l_TweenService_0 (copy), l_SoundService_0 (copy)
    local v46 = v44.custom_name or l_Players_0:GetNameFromUserIdAsync(v44.from);
    local v47 = v44.custom_icon or ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v44.from);
    v43 = v43 + 1;
    local l_v43_0 = v43;
    local l_Announcement_0 = v15.MainUI.AnnouncementHolder.Announcement;
    l_Announcement_0.Icon.Image = v47;
    l_Announcement_0.From.Text = v46;
    l_Announcement_0.Title.Text = "! " .. (v45 and "GLOBAL" or "SERVER") .. " ANNOUNCEMENT";
    l_Announcement_0.Announcement.Text = v44.announcement;
    l_Announcement_0.Size = UDim2.fromOffset(0, l_Announcement_0.Size.Y.Offset);
    l_Announcement_0.GroupTransparency = 1;
    l_Announcement_0.Visible = true;
    l_TweenService_0:Create(l_Announcement_0, TweenInfo.new(0.225, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        GroupTransparency = 0, 
        Size = UDim2.fromOffset(l_Announcement_0:GetAttribute("OriginalX"), l_Announcement_0.Size.Y.Offset)
    }):Play();
    l_SoundService_0.Game.Local.Notifications.GlobalAnnouncement:Play();
    task.wait(8);
    if l_v43_0 ~= v43 then
        return;
    else
        l_TweenService_0:Create(l_Announcement_0, TweenInfo.new(0.225, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            GroupTransparency = 1, 
            Size = UDim2.fromOffset(0, l_Announcement_0.Size.Y.Offset)
        }):Play();
        task.wait(0.3);
        if l_v43_0 ~= v43 then
            return;
        else
            l_Announcement_0.Visible = false;
            return;
        end;
    end;
end;
v0.CharmApplied = function(v50) --[[ Line: 228 ]] --[[ Name: CharmApplied ]]
    -- upvalues: v16 (copy)
    v16:CheckWeaponCharm(v50);
end;
v0.Init = function(_) --[[ Line: 232 ]] --[[ Name: Init ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v0 (copy)
    l_ReplicatedStorage_0:WaitForChild("Remotes");
    l_ReplicatedStorage_0.Remotes:WaitForChild("Effects");
    l_ReplicatedStorage_0.Remotes.Effects:WaitForChild("Lobby");
    l_ReplicatedStorage_0.Remotes.Effects:WaitForChild("Gun");
    l_ReplicatedStorage_0.Remotes.Effects.Gun:WaitForChild("CharmApplied").OnClientEvent:Connect(v0.CharmApplied);
    l_ReplicatedStorage_0.Remotes:WaitForChild("Other");
    l_ReplicatedStorage_0.Remotes.Other:WaitForChild("GetPlatform").OnClientInvoke = v0.GetPlatform;
    l_ReplicatedStorage_0.Remotes.Other:WaitForChild("PlaySound").OnClientEvent:Connect(v0.PlaySnd);
    l_ReplicatedStorage_0.Remotes.Other:WaitForChild("Notification").OnClientEvent:Connect(v0.Notification);
    l_ReplicatedStorage_0.Remotes.Other:WaitForChild("ContentStream").OnClientEvent:Connect(v0.ContentStreamReceive);
    l_ReplicatedStorage_0.Remotes.Other:WaitForChild("Announcement").OnClientEvent:Connect(v0.Announcement);
    l_ReplicatedStorage_0.Remotes.Other:WaitForChild("Print").OnClientEvent:Connect(print);
    l_ReplicatedStorage_0.Remotes:WaitForChild("Weapons");
    l_ReplicatedStorage_0.Remotes.Weapons:WaitForChild("Hitmarker").OnClientEvent:Connect(v0.Hitmarker);
end;
return v0;