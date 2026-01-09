local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_HttpService_0 = game:GetService("HttpService");
local _ = game:GetService("CollectionService");
local l_RunService_0 = game:GetService("RunService");
local v4 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v5 = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v6 = nil;
local v7 = nil;
local v8 = nil;
if l_RunService_0:IsServer() then
    local l_ServerStorage_0 = game:GetService("ServerStorage");
    v6 = require(l_ServerStorage_0.Modules.Misc.SecureRandom);
    v7 = v6.GetNumber;
    v8 = require(l_ServerStorage_0.Modules.Services.GlobalSkinIndexService);
else
    v7 = math.random;
end;
local v10 = {};
for v11, v12 in v5 do
    v10[v11] = v12;
end;
local v13 = {};
for v14 in v10.SkinConditionValues do
    table.insert(v13, v14);
end;
table.sort(v13, function(v15, v16) --[[ Line: 97 ]]
    -- upvalues: v10 (copy)
    return v10.SkinConditionValues[v15] < v10.SkinConditionValues[v16];
end);
v10.GetSkinCondition = function(_, v18) --[[ Line: 102 ]] --[[ Name: GetSkinCondition ]]
    -- upvalues: v10 (copy), v13 (copy), v6 (ref)
    local v19 = v10.Skins[v18.Skin];
    local l_Float_0 = v18.Float;
    local v21 = nil;
    for _, v23 in v13 do
        if (not v19.DisallowedConditions or not table.find(v19.DisallowedConditions, v23)) and l_Float_0 <= v10.SkinConditionValues[v23] then
            v21 = v23;
            break;
        end;
    end;
    if not v21 then
        if v6 ~= nil then
            local l_FloatRange_0 = v19.FloatRange;
            local v25 = if l_FloatRange_0 ~= nil then l_FloatRange_0[1] else 0;
            local v26 = 1;
            for _, v28 in v13 do
                local v29 = v10.SkinConditionValues[v28];
                if v25 < v29 then
                    v26 = v29;
                    v21 = v28;
                    break;
                end;
            end;
            v18.Float = v6.GetRNG():NextNumber(v25, v26);
            return v21;
        else
            v21 = "MintCondition";
        end;
    end;
    return v21;
end;
v10.FindFirstCaseIncludesSkin = function(_, v31) --[[ Line: 150 ]] --[[ Name: FindFirstCaseIncludesSkin ]]
    -- upvalues: v4 (copy)
    for v32, v33 in pairs(v4) do
        for _, v35 in pairs(v33.Contents) do
            if v35 == v31 then
                return v32;
            elseif typeof(v35) == "table" then
                for v36, _ in pairs(v35) do
                    if v36 == v31 then
                        return v32;
                    end;
                end;
            end;
        end;
    end;
    return nil;
end;
v10.ApplySkin = function(_, v39, v40, v41) --[[ Line: 168 ]] --[[ Name: ApplySkin ]]
    -- upvalues: v10 (copy)
    local v42 = v40 and v10.Skins[v40];
    if not v42 then
        error("Skins::ApplySkin skin not found");
    end;
    if not v39:HasTag(v42.WeaponType) then
        error("Invalid weapon for skin");
    end;
    if v42.ApplyFunc then
        v42.ApplyFunc(v39, v41);
    end;
end;
v10.CreateSkin = function(v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54) --[[ Line: 184 ]] --[[ Name: CreateSkin ]]
    -- upvalues: l_RunService_0 (copy), v8 (ref), l_HttpService_0 (copy), v6 (ref)
    if l_RunService_0:IsClient() then
        error("Skins::CreateSkin mustn't be called from the client.");
    end;
    local v55 = v43.Skins[v44];
    if not v55 then
        error("Skins::CreateSkin failed because skin " .. v44 .. " does not exist.");
    end;
    local v56 = 0;
    local v57 = 1;
    if v55.FloatRange then
        v56 = v55.FloatRange[1] or 0;
        v57 = v55.FloatRange[2] or 1;
    end;
    if v45 ~= "[other]" and not v50 then
        v8:UpdateCount(v44, 1);
    end;
    return {
        CATEGORY = "Skin", 
        ObtainedUNIXTime = os.time(), 
        Skin = v44, 
        UID = v51 or l_HttpService_0:GenerateGUID(true), 
        Float = v46 or v6.GetRNG():NextNumber(v56, v57), 
        FragTrakr = v47 or nil, 
        FragTrakrCount = 0, 
        UnusualTracer = v48, 
        KillEffect = v49, 
        Untradable = v50 and true or false, 
        Undeletable = v52 and true or nil, 
        UpgradingProhibited = v53 and true or nil, 
        Festive = v54, 
        Origin = v45
    };
end;
v10.GetFullSkinName = function(_, v59, v60) --[[ Line: 231 ]] --[[ Name: GetFullSkinName ]]
    -- upvalues: v10 (copy)
    local v61 = v10.Skins[v59.Skin];
    return (v61.Rarity >= 6 and utf8.char(9733) .. " " or "") .. (v59.FragTrakr ~= nil and "fragtrakr " or "") .. string.upper(v61.OriginalWeaponName or v61.OriginalTool) .. (v60 and "" or " | " .. string.upper(v61.NiceName));
end;
local v62 = {
    "ObtainedUNIXTime", 
    "Untradable", 
    "Undeletable", 
    "Origin"
};
v10.RemoveUnnecessaryDataForReplication = function(_, v64) --[[ Line: 238 ]] --[[ Name: RemoveUnnecessaryDataForReplication ]]
    -- upvalues: v62 (copy)
    local v65 = nil;
    v65 = function(v66) --[[ Line: 240 ]]
        -- upvalues: v62 (ref), v65 (ref)
        local v67 = {};
        for v68, v69 in pairs(v66) do
            if not table.find(v62, v68) then
                if typeof(v69) == "table" then
                    v67[v68] = v65(v69);
                else
                    v67[v68] = v69;
                end;
            end;
        end;
        return v67;
    end;
    return v65(v64);
end;
return v10;