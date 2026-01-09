local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local v3 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local v4 = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v5 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v6 = nil;
v6 = if l_RunService_0:IsServer() then require(game:GetService("ServerStorage").Modules.Misc.SecureRandom).GetNumber else math.random;
local function _() --[[ Line: 41 ]] --[[ Name: FestiveTime ]]
    local v7 = DateTime.now():ToUniversalTime();
    if v7.Month == 12 or v7.Month == 1 and v7.Day <= 15 then
        return true;
    else
        return false;
    end;
end;
v0.PickRandomSkinFromAvailableSkins = function(v9, v10) --[[ Line: 51 ]] --[[ Name: PickRandomSkinFromAvailableSkins ]]
    -- upvalues: v6 (ref)
    local v11 = v9[math.ceil(v10 * #v9)];
    local v12 = nil;
    if typeof(v11) == "table" then
        local v13 = 0;
        local v14 = {};
        local v15 = {};
        for v16, v17 in v11 do
            v13 = v13 + v17;
            table.insert(v15, v16);
        end;
        for v18, v19 in v11 do
            v14[v18] = v19 / v13;
        end;
        table.sort(v15, function(v20, v21) --[[ Line: 71 ]]
            -- upvalues: v14 (copy)
            return v14[v20] > v14[v21];
        end);
        local v22 = v6();
        local v23 = 0;
        for _, v25 in v15 do
            local v26 = v14[v25];
            if v26 ~= nil then
                v23 = v23 + v26;
                if v22 <= v23 then
                    return v25;
                end;
            end;
        end;
        return v12;
    else
        return v11;
    end;
end;
local function v36(v27) --[[ Line: 101 ]] --[[ Name: formatCaseContents ]]
    -- upvalues: v3 (copy)
    local v28 = {};
    for _, v30 in pairs(v27.Contents) do
        if typeof(v30) == "string" then
            local l_Rarity_0 = v3.Skins[v30].Rarity;
            if not v28[l_Rarity_0] then
                v28[l_Rarity_0] = {
                    v30
                };
            else
                table.insert(v28[l_Rarity_0], v30);
            end;
        else
            local v32 = nil;
            for v33, _ in pairs(v30) do
                v32 = v33;
                break;
            end;
            local l_Rarity_1 = v3.Skins[v32].Rarity;
            if not v28[l_Rarity_1] then
                v28[l_Rarity_1] = {
                    v30
                };
            else
                table.insert(v28[l_Rarity_1], v30);
            end;
        end;
    end;
    return v28;
end;
local function v46(v37, v38, v39) --[[ Line: 132 ]] --[[ Name: pickRandomSkinOfRarityFromCase ]]
    -- upvalues: v3 (copy), v0 (copy)
    local v40 = {};
    for _, v42 in pairs(v37.Contents) do
        if typeof(v42) == "string" then
            if v3.Skins[v42].Rarity == v38 and not table.find(v40, v42) then
                table.insert(v40, v42);
            end;
        else
            local v43 = nil;
            for v44, _ in pairs(v42) do
                v43 = v44;
                break;
            end;
            if v3.Skins[v43].Rarity == v38 and not table.find(v40, v42) then
                table.insert(v40, v42);
            end;
        end;
    end;
    return v0.PickRandomSkinFromAvailableSkins(v40, v39);
end;
local function v56(v47, v48, v49) --[[ Line: 157 ]] --[[ Name: pickRarity ]]
    local v50 = nil;
    local v51 = 101;
    local v52 = -1;
    local v53 = -1;
    for v54, v55 in pairs(v47.Chance) do
        if v55 then
            if v53 < v55 then
                v53 = v55;
                v52 = v54;
            end;
            if v48 <= v55 / 100 and v55 < v51 and (not v49 or v54 < 6) then
                v51 = v55;
                v50 = v54;
            end;
        end;
    end;
    return v50 or v52;
end;
v0.GetRandomSkinAttributes = function(v57, v58) --[[ Line: 178 ]] --[[ Name: GetRandomSkinAttributes ]]
    -- upvalues: v3 (copy), v6 (ref), v4 (copy), v5 (copy)
    local v59 = v3.Skins[v58];
    local l_WeaponType_0 = v59.WeaponType;
    local v61 = nil;
    local v62 = nil;
    local v63 = nil;
    local v64 = nil;
    if v59.CanHaveFragTrakr and v6() < v4.FragTrakrChancePercentage / 100 then
        local v65 = {};
        local l_pairs_0 = pairs;
        local l_AvailableFragTrakrs_0 = v3.AvailableFragTrakrs;
        local v68 = l_WeaponType_0 == "Gun" and "Sniper" or "Knife";
        for _, v70 in l_pairs_0(l_AvailableFragTrakrs_0[v68]) do
            table.insert(v65, v70);
        end;
        v61 = v65[math.random(1, #v65)];
    end;
    if v59.CanHaveFX and l_WeaponType_0 == "Gun" and v6() < v4.FXChancePercentage / 100 then
        local v71 = v5[v57];
        if v71 then
            if math.random(1, 2) == 1 and #v71.KillEffectsContents ~= 0 then
                v62 = v71.KillEffectsContents[math.random(1, #v71.KillEffectsContents)];
            elseif #v71.FXContents ~= 0 then
                v63 = v71.FXContents[math.random(1, #v71.FXContents)];
            end;
        end;
    end;
    if not v59.CannotHaveFestive and v59.WeaponType == "Gun" then
        local v72 = DateTime.now():ToUniversalTime();
        if (v72.Month == 12 or v72.Month == 1 and v72.Day <= 15) and v6() < v4.FestivePercentage / 100 then
            v64 = true;
        end;
    end;
    return v61, v63, v62, v64;
end;
v0.GetRandomSkinArrayFromCase = function(v73, v74, _) --[[ Line: 219 ]] --[[ Name: GetRandomSkinArrayFromCase ]]
    -- upvalues: v5 (copy), v36 (copy), v56 (copy), v6 (ref), v0 (copy)
    local v76 = {};
    local v77 = v5[v74];
    local v78 = v36(v77);
    for _ = 1, v73 do
        local v80 = v56(v77, v6(), true);
        table.insert(v76, v0.PickRandomSkinFromAvailableSkins(v78[v80], v6()));
    end;
    return v76;
end;
v0.GetRandomSkinFromCase = function(v81) --[[ Line: 232 ]] --[[ Name: GetRandomSkinFromCase ]]
    -- upvalues: v5 (copy), v6 (ref), v56 (copy), v46 (copy)
    local v82 = v5[v81];
    local v83 = v6();
    local v84 = v6();
    local v85 = v56(v82, v83);
    return v46(v82, v85, v84);
end;
return v0;