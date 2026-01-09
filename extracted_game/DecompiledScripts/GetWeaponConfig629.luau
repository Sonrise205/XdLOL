local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v1 = require(script.Parent.ConfigLinks);
local l_WeaponConfigs_0 = l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs;
local l_Gun_0 = l_WeaponConfigs_0.Gun;
local l_Melee_0 = l_WeaponConfigs_0.Melee;
local function _(v5) --[[ Line: 22 ]] --[[ Name: lookForConfigRegardlessOfWeaponType ]]
    -- upvalues: l_Gun_0 (copy), l_Melee_0 (copy)
    local l_l_Gun_0_FirstChild_0 = l_Gun_0:FindFirstChild(v5);
    if l_l_Gun_0_FirstChild_0 then
        return l_l_Gun_0_FirstChild_0;
    else
        return (l_Melee_0:FindFirstChild(v5));
    end;
end;
local function _(v8) --[[ Line: 32 ]] --[[ Name: getConfigNameFromToolName ]]
    -- upvalues: v1 (copy)
    for v9, v10 in v1 do
        if table.find(v10, v8) then
            return v9;
        end;
    end;
    return v8;
end;
return function(v12, v13) --[[ Line: 46 ]]
    -- upvalues: v1 (copy), l_Melee_0 (copy), l_Gun_0 (copy), l_ReplicatedStorage_0 (copy)
    local v14 = false;
    local v15 = false;
    if v13 == "Knife" then
        v13 = "Melee";
    end;
    local v16 = nil;
    local v17 = nil;
    if typeof(v12) == "Instance" then
        local l_Name_0 = v12.Name;
        for v19, v20 in v1 do
            if table.find(v20, l_Name_0) then
                v16 = v19;
                v14 = true;
            end;
            if v14 then
                break;
            end;
        end;
        if not v14 then
            v16 = l_Name_0;
        end;
        v14 = false;
        l_Name_0 = nil;
        if v12:HasTag("Melee") then
            l_Name_0 = l_Melee_0;
        elseif v12:HasTag("Gun") then
            l_Name_0 = l_Gun_0;
        end;
        if l_Name_0 then
            v17 = l_Name_0:FindFirstChild(v16);
        end;
    else
        for v21, v22 in v1 do
            if table.find(v22, v12) then
                v16 = v21;
                v15 = true;
            end;
            if v15 then
                break;
            end;
        end;
        if not v15 then
            v16 = v12;
        end;
    end;
    v15 = false;
    if not v17 then
        if v13 then
            v17 = l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs[v13]:FindFirstChild(v16);
        else
            local l_v16_0 = v16;
            v17 = l_Gun_0:FindFirstChild(l_v16_0) or l_Melee_0:FindFirstChild(l_v16_0);
        end;
        if not v17 then
            if typeof(v12) == "Tool" then
                warn((("[%*]: Unable to find config for tool %*."):format(script.Name, (v12:GetFullName()))));
            else
                warn((("[%*]: Unable to find config for tool name %*."):format(script.Name, v12)));
            end;
        end;
    end;
    if v17 then
        return (require(v17));
    else
        return nil;
    end;
end;