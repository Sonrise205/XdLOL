local v0 = {};
local l_PolicyService_0 = game:GetService("PolicyService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local _ = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
v0.Data = {};
v0.Cache = {
    OtherPlayerInventory = {}
};
local v7 = {};
local v8 = {};
local function v14(v9, v10, v11) --[[ Line: 49 ]] --[[ Name: fireKeyChangeSignal ]]
    -- upvalues: v7 (copy)
    if v7[v9] then
        for _, v13 in pairs(v7[v9]) do
            task.spawn(v13, v10, v11);
        end;
    end;
end;
v0.DataChangedRemote = function(v15) --[[ Line: 57 ]] --[[ Name: DataChangedRemote ]]
    -- upvalues: v0 (copy), v14 (copy)
    for v16, v17 in pairs(v15) do
        local v18 = v0.Data[v16];
        v0.Data[v16] = v17;
        v14(v16, v18, v17);
    end;
end;
v0.OnKeyChangedSignal = function(_, v20, v21) --[[ Line: 67 ]] --[[ Name: OnKeyChangedSignal ]]
    -- upvalues: v7 (copy)
    if not v7[v20] then
        v7[v20] = {
            v21
        };
        return;
    else
        table.insert(v7[v20], v21);
        return;
    end;
end;
v0.OnInventoryUpdatedSignal = function(_, v23) --[[ Line: 76 ]] --[[ Name: OnInventoryUpdatedSignal ]]
    -- upvalues: v8 (copy)
    table.insert(v8, v23);
end;
v0.Init = function() --[[ Line: 80 ]] --[[ Name: Init ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v0 (copy), v8 (copy), v14 (copy), l_PolicyService_0 (copy), l_LocalPlayer_0 (copy), l_RunService_0 (copy)
    l_ReplicatedStorage_0.Remotes.PlayerData.DataChanged.OnClientEvent:Connect(v0.DataChangedRemote);
    l_ReplicatedStorage_0.Remotes.PlayerData.UpdateInventory.OnClientEvent:Connect(function(v24, v25, v26, v27) --[[ Line: 82 ]]
        -- upvalues: v0 (ref), v8 (ref), v14 (ref)
        local v28 = {};
        for v29 = #v0.Data.Inventory, 1, -1 do
            local v30 = v0.Data.Inventory[v29];
            if table.find(v25, v30.UID) then
                table.remove(v0.Data.Inventory, v29);
            else
                table.insert(v28, v30.UID);
            end;
        end;
        for v31 = #v24, 1, -1 do
            local v32 = v24[v31];
            if table.find(v28, v32.UID) then
                table.remove(v24, v31);
            else
                table.insert(v0.Data.Inventory, v32);
            end;
        end;
        for _, v34 in pairs(v8) do
            v34(v24, v25);
        end;
        if v26 then
            local l_EquippedGunSkinUID_0 = v0.Data.EquippedGunSkinUID;
            v0.Data.EquippedGunSkinUID = v26;
            v14("EquippedGunSkinUID", l_EquippedGunSkinUID_0, v26);
        end;
        if v27 then
            local l_EquippedKnifeSkinUID_0 = v0.Data.EquippedKnifeSkinUID;
            v0.Data.EquippedKnifeSkinUID = v27;
            v14("EquippedKnifeSkinUID", l_EquippedKnifeSkinUID_0, v27);
        end;
    end);
    l_ReplicatedStorage_0.Remotes.PlayerData.FragTrakrDataUpdate.OnClientEvent:Connect(function(v37, v38) --[[ Line: 133 ]]
        -- upvalues: v0 (ref)
        local l_v0_ItemByUID_0 = v0:GetItemByUID(v37);
        if l_v0_ItemByUID_0 then
            l_v0_ItemByUID_0.FragTrakrCount = v38;
        end;
    end);
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 141 ]]
        -- upvalues: v0 (ref), l_PolicyService_0 (ref), l_LocalPlayer_0 (ref)
        v0.PolicyInfo = l_PolicyService_0:GetPolicyInfoForPlayerAsync(l_LocalPlayer_0);
    end);
    repeat
        l_RunService_0.Heartbeat:Wait();
    until l_LocalPlayer_0:GetAttribute("ServerDataLoaded");
    local v42 = false;
    local v43 = nil;
    local v44 = nil;
    while not v42 or not l_status_0 do
        task.wait(0.25);
        if not v42 then
            local v45, v46, v47 = l_ReplicatedStorage_0.Remotes.PlayerData.RequestData:InvokeServer(nil);
            v42 = v45;
            v43 = v46;
            v44 = v47;
        end;
        if not l_status_0 then
            local l_status_1, l_result_1 = pcall(function() --[[ Line: 155 ]]
                -- upvalues: v0 (ref), l_PolicyService_0 (ref), l_LocalPlayer_0 (ref)
                v0.PolicyInfo = l_PolicyService_0:GetPolicyInfoForPlayerAsync(l_LocalPlayer_0);
            end);
            l_status_0 = l_status_1;
            l_result_0 = l_result_1;
        end;
    end;
    if v44 then
        for v50, v51 in pairs(v44) do
            v0.Cache[v50] = v51;
        end;
    end;
    v0.Data = v43;
end;
v0.GetItemByUID = function(v52, v53) --[[ Line: 171 ]] --[[ Name: GetItemByUID ]]
    for _, v55 in pairs(v52.Data.Inventory) do
        if v55.UID == v53 then
            return v55;
        end;
    end;
    return nil;
end;
v0.GetInventorySpace = function(v56) --[[ Line: 179 ]] --[[ Name: GetInventorySpace ]]
    local v57 = 0;
    for _, v59 in pairs(v56.Data.Inventory) do
        if not v59.Untradable then
            v57 = v57 + 1;
        end;
    end;
    return v57;
end;
return v0;