local v0 = {};
v0.__index = v0;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v4 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v5 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local function v8(v6, v7) --[[ Line: 47 ]] --[[ Name: weakTxtMatch ]]
    if string.sub(string.lower(v6), 1, #v7) == string.lower(v7) or string.match(string.lower(v6), string.lower(v7)) then
        return true;
    else
        return false;
    end;
end;
local function _(v9) --[[ Line: 51 ]] --[[ Name: Item_GetRarity ]]
    -- upvalues: v2 (copy)
    if v9.CATEGORY == "Skin" then
        local v10 = v2.Skins[v9.Skin];
        if v10 then
            return v10.Rarity;
        end;
    elseif v9.CATEGORY == "Case" then
        return -1;
    end;
    return nil;
end;
local function _(v12) --[[ Line: 65 ]] --[[ Name: Item_GetName ]]
    -- upvalues: v2 (copy), v4 (copy)
    if v12.CATEGORY == "Skin" then
        local v13 = v2.Skins[v12.Skin];
        if v13 then
            return v13.NiceName;
        end;
    elseif v12.CATEGORY == "Case" then
        local v14 = v4[v12.CaseType];
        if v14 then
            return v14.NiceName;
        end;
    end;
    return nil;
end;
local v21 = {
    Crates = function(v16) --[[ Line: 84 ]]
        return v16.CATEGORY == "Case";
    end, 
    Knives = function(v17) --[[ Line: 87 ]]
        -- upvalues: v2 (copy)
        if v17.CATEGORY ~= "Skin" then
            return false;
        else
            local v18 = v2.Skins[v17.Skin];
            if not v18 then
                return false;
            else
                return v18.WeaponType == "Knife";
            end;
        end;
    end, 
    Snipers = function(v19) --[[ Line: 96 ]]
        -- upvalues: v2 (copy)
        if v19.CATEGORY ~= "Skin" then
            return false;
        else
            local v20 = v2.Skins[v19.Skin];
            if not v20 then
                return false;
            else
                return v20.WeaponType == "Gun";
            end;
        end;
    end
};
local v52 = {
    ["HIGH RARITY"] = function(v22, v23) --[[ Line: 108 ]]
        -- upvalues: v2 (copy)
        local v24 = false;
        local v25 = false;
        local v26;
        if v22.CATEGORY == "Skin" then
            local v27 = v2.Skins[v22.Skin];
            if v27 then
                v26 = v27.Rarity;
                v24 = true;
            end;
        elseif v22.CATEGORY == "Case" then
            v26 = -1;
            v24 = true;
        end;
        if not v24 then
            if not v24 then
                v26 = nil;
            end;
        end;
        v24 = false;
        local v28;
        if v23.CATEGORY == "Skin" then
            local v29 = v2.Skins[v23.Skin];
            if v29 then
                v28 = v29.Rarity;
                v25 = true;
            end;
        elseif v23.CATEGORY == "Case" then
            v28 = -1;
            v25 = true;
        end;
        if not v25 then
            if not v25 then
                v28 = nil;
            end;
        end;
        v25 = false;
        if v26 and not v28 then
            return true;
        elseif v28 and not v26 then
            return false;
        else
            return v28 < v26;
        end;
    end, 
    ["LOW RARITY"] = function(v30, v31) --[[ Line: 120 ]]
        -- upvalues: v2 (copy)
        local v32 = false;
        local v33 = false;
        local v34;
        if v30.CATEGORY == "Skin" then
            local v35 = v2.Skins[v30.Skin];
            if v35 then
                v34 = v35.Rarity;
                v32 = true;
            end;
        elseif v30.CATEGORY == "Case" then
            v34 = -1;
            v32 = true;
        end;
        if not v32 then
            if not v32 then
                v34 = nil;
            end;
        end;
        v32 = false;
        local v36;
        if v31.CATEGORY == "Skin" then
            local v37 = v2.Skins[v31.Skin];
            if v37 then
                v36 = v37.Rarity;
                v33 = true;
            end;
        elseif v31.CATEGORY == "Case" then
            v36 = -1;
            v33 = true;
        end;
        if not v33 then
            if not v33 then
                v36 = nil;
            end;
        end;
        v33 = false;
        if v34 and not v36 then
            return false;
        elseif v36 and not v34 then
            return true;
        else
            return v34 < v36;
        end;
    end, 
    ["MOST RECENT"] = function(v38, v39) --[[ Line: 132 ]]
        local v40 = v38.LastTradedUNIXTime or v38.ObtainedUNIXTime;
        local v41 = v39.LastTradedUNIXTime or v39.ObtainedUNIXTime;
        if v40 and not v41 then
            return false;
        elseif v41 and not v40 then
            return true;
        elseif not v40 and not v41 then
            return false;
        else
            return v41 < v40;
        end;
    end, 
    ["A-Z"] = function(v42, v43) --[[ Line: 147 ]]
        -- upvalues: v2 (copy), v4 (copy)
        local v44 = false;
        local v45 = false;
        local v46;
        if v42.CATEGORY == "Skin" then
            local v47 = v2.Skins[v42.Skin];
            if v47 then
                v46 = v47.NiceName;
                v44 = true;
            end;
        elseif v42.CATEGORY == "Case" then
            local v48 = v4[v42.CaseType];
            if v48 then
                v46 = v48.NiceName;
                v44 = true;
            end;
        end;
        if not v44 then
            if not v44 then
                v46 = nil;
            end;
        end;
        v44 = false;
        local v49;
        if v43.CATEGORY == "Skin" then
            local v50 = v2.Skins[v43.Skin];
            if v50 then
                v49 = v50.NiceName;
                v45 = true;
            end;
        elseif v43.CATEGORY == "Case" then
            local v51 = v4[v43.CaseType];
            if v51 then
                v49 = v51.NiceName;
                v45 = true;
            end;
        end;
        if not v45 then
            if not v45 then
                v49 = nil;
            end;
        end;
        v45 = false;
        if v46 and not v49 then
            return false;
        elseif v49 and not v46 then
            return true;
        else
            return v46 < v49;
        end;
    end
};
local function v71(v53, v54, v55, v56, v57, v58) --[[ Line: 160 ]] --[[ Name: getSortedAndFiltered ]]
    -- upvalues: v5 (copy), v21 (copy), v2 (copy), v8 (copy), v52 (copy)
    if v56 == "" then
        v56 = nil;
    end;
    local v59 = {};
    local v60 = nil;
    local v61 = nil;
    local l_EquippedGunSkinUID_0 = v5.Data.EquippedGunSkinUID;
    local l_EquippedKnifeSkinUID_0 = v5.Data.EquippedKnifeSkinUID;
    for _, v65 in pairs(v53) do
        if not v55 or v21[v55](v65) then
            if #v57 ~= 0 then
                local v66 = true;
                for _, v68 in pairs(v57) do
                    if not v68(v65) then
                        v66 = false;
                        break;
                    end;
                end;
                if not v66 then
                    continue;
                end;
            end;
            if v56 then
                local v69 = true;
                if v65.CATEGORY == "Skin" then
                    local v70 = v2.Skins[v65.Skin];
                    if v70 and not v8(v70.NiceName, v56) and not v8(v70.OriginalWeaponName or v70.OriginalTool, v56) then
                        v69 = false;
                    end;
                elseif v65.CATEGORY == "Case" and not v8(v65.CaseType, v56) then
                    v69 = false;
                end;
                if not v69 then
                    continue;
                end;
            end;
            if not v58 then
                if l_EquippedGunSkinUID_0 == v65.UID then
                    v60 = v65;
                    continue;
                elseif l_EquippedKnifeSkinUID_0 == v65.UID then
                    v61 = v65;
                    continue;
                end;
            end;
            table.insert(v59, v65);
        end;
    end;
    table.sort(v59, v52[v54]);
    if v61 then
        table.insert(v59, 1, v61);
    end;
    if v60 then
        table.insert(v59, 1, v60);
    end;
    return v59;
end;
v0.new = function(v72, v73, v74) --[[ Line: 236 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    return (setmetatable({
        CurrentPage = 0, 
        LastPageReached = false, 
        Items = v73, 
        ItemsPerPage = v72 or 50, 
        CustomFilters = {}, 
        NoEquippedSkinPriority = v74
    }, v0));
end;
v0.AddCustomFilter = function(v75, v76) --[[ Line: 249 ]] --[[ Name: AddCustomFilter ]]
    table.insert(v75.CustomFilters, v76);
end;
v0.GetSortedAndFilteredItemsInRange = function(v77, v78, v79, v80, v81, v82) --[[ Line: 253 ]] --[[ Name: GetSortedAndFilteredItemsInRange ]]
    -- upvalues: v71 (copy)
    local v83 = v71(v77.Items, v78, v79, v80, v77.CustomFilters, v77.NoEquippedSkinPriority);
    local v84 = {};
    for v85, v86 in pairs(v83) do
        if v85 >= v81 and v82 > v85 then
            table.insert(v84, v86);
        end;
    end;
    return v84;
end;
v0.GetCurrentPage = function(v87, v88, v89, v90) --[[ Line: 268 ]] --[[ Name: GetCurrentPage ]]
    local l_v87_SortedAndFilteredItemsInRange_0 = v87:GetSortedAndFilteredItemsInRange(v88, v89, v90, v87.CurrentPage * v87.ItemsPerPage + 1, (v87.CurrentPage + 1) * v87.ItemsPerPage + 1);
    if #l_v87_SortedAndFilteredItemsInRange_0 == v87.ItemsPerPage then
        v87.CurrentPage = v87.CurrentPage + 1;
        return l_v87_SortedAndFilteredItemsInRange_0;
    else
        v87.LastPageReached = true;
        return l_v87_SortedAndFilteredItemsInRange_0;
    end;
end;
v0.Reset = function(v92) --[[ Line: 281 ]] --[[ Name: Reset ]]
    v92.CurrentPage = 0;
    v92.LastPageReached = false;
end;
return v0;