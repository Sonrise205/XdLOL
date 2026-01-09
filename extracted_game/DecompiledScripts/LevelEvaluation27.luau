local v0 = {};
local v1 = {
    [0] = 25, 
    [5] = 50, 
    [10] = 100, 
    [20] = 150, 
    [30] = 200, 
    [50] = 250, 
    [70] = 350, 
    [100] = 1000, 
    [101] = 500, 
    [150] = 625, 
    [1000] = 3000, 
    [1001] = 1000, 
    [10000] = 10009, 
    [10001] = 1500, 
    [100000] = 20000, 
    [100001] = 2000
};
v0.XPToLevel = function(v2) --[[ Line: 44 ]] --[[ Name: XPToLevel ]]
    local v3 = 550;
    local l_v2_0 = v2;
    local v5 = 1;
    while v3 <= l_v2_0 do
        l_v2_0 = l_v2_0 - v3;
        if v5 < 100 then
            v3 = math.floor(v3 ^ 1.003);
        end;
        v5 = v5 + 1;
    end;
    return v5, l_v2_0;
end;
v0.GetXPBetweenLevels = function(v6, v7) --[[ Line: 60 ]] --[[ Name: GetXPBetweenLevels ]]
    local v8 = 1;
    local v9 = 0;
    local v10 = 0;
    local v11 = 550;
    while v8 < v7 do
        v10 = v10 + v11;
        if v8 < v6 then
            v9 = v10;
        end;
        if v8 < 100 then
            v11 = math.floor(v11 ^ 1.003);
        end;
        v8 = v8 + 1;
    end;
    return v10 - v9;
end;
v0.GetMoneyRewardForLevel = function(v12) --[[ Line: 84 ]] --[[ Name: GetMoneyRewardForLevel ]]
    -- upvalues: v1 (copy)
    local v13 = -1;
    for v14, _ in pairs(v1) do
        if v13 < v14 and v14 <= v12 then
            v13 = v14;
        end;
    end;
    return v1[v13];
end;
return v0;