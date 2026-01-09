local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v2 = require(l_ReplicatedStorage_0.Modules.Shared.EliminationRewards);
v0.writeSmallUnitVector3 = function(v3) --[[ Line: 8 ]] --[[ Name: writeSmallUnitVector3 ]]
    local v4 = buffer.create(6);
    buffer.writei16(v4, 0, (math.floor(v3.X * 1000)));
    buffer.writei16(v4, 2, (math.floor(v3.Y * 1000)));
    buffer.writei16(v4, 4, (math.floor(v3.Z * 1000)));
    return v4;
end;
v0.readSmallUnitVector3 = function(v5) --[[ Line: 18 ]] --[[ Name: readSmallUnitVector3 ]]
    return (Vector3.new(buffer.readi16(v5, 0) / 1000, buffer.readi16(v5, 2) / 1000, buffer.readi16(v5, 4) / 1000));
end;
v0.writeUnsignedVerySmallVector2 = function(v6) --[[ Line: 26 ]] --[[ Name: writeUnsignedVerySmallVector2 ]]
    local v7 = buffer.create(2);
    buffer.writeu8(v7, 0, v6.X * 100);
    buffer.writeu8(v7, 1, v6.Y * 100);
    return v7;
end;
v0.readUnsignedVerySmallVector2 = function(v8) --[[ Line: 35 ]] --[[ Name: readUnsignedVerySmallVector2 ]]
    return Vector2.new(buffer.readu8(v8, 0) / 100, buffer.readu8(v8, 1) / 100);
end;
v0.eliminationRewardDataToBuffer = function(...) --[[ Line: 42 ]] --[[ Name: eliminationRewardDataToBuffer ]]
    -- upvalues: v2 (copy)
    local v9 = {
        ...
    };
    local v10 = buffer.create(1);
    local v11 = "";
    for v12 = 1, 8 do
        if v2[v12] and v9[v12] then
            v11 = v11 .. "1";
        else
            v11 = v11 .. "0";
        end;
    end;
    buffer.writeu8(v10, 0, (tonumber(v11, 2)));
    return v10;
end;
local function v17(v13) --[[ Line: 61 ]] --[[ Name: u8BufferToBinary ]]
    local v14 = buffer.readu8(v13, 0);
    local v15 = table.create(8, false);
    for v16 = 8, 1, -1 do
        v15[v16] = v14 % 2 == 1;
        v14 = v14 // 2;
    end;
    return v15;
end;
v0.eliminationRewardBufferToKillNotifs = function(v18, v19) --[[ Line: 74 ]] --[[ Name: eliminationRewardBufferToKillNotifs ]]
    -- upvalues: v17 (copy), v2 (copy)
    local v20 = {};
    local v21 = v17(v18);
    for v22 = 1, 8 do
        if v21[v22] and v2[v22] then
            table.insert(v20, {
                "[ +" .. tostring(v19 and 0 or v2[v22].XPReward) .. " XP ] " .. v2[v22].Label, 
                v22
            });
        end;
    end;
    return v20;
end;
return v0;