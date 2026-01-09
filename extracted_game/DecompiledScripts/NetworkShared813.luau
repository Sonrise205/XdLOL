local v0 = {};
local function v3(v1) --[[ Line: 60 ]] --[[ Name: char ]]
    if v1 < 0 or v1 > 255 then
        error("NetworkShared::char Buffer overflow");
    end;
    local v2 = buffer.create(1);
    buffer.writeu8(v2, 0, v1);
    return v2;
end;
local v4 = {};
local v5 = {};
local v6 = buffer.create(1);
buffer.writeu8(v6, 0, 1);
v5.Desktop = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 2);
v5.Mobile = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 3);
v5.Console = v6;
v4.Platforms = v5;
v4.PlatformEmojis = {
    [1] = {
        name = "Desktop", 
        emoji = utf8.char(128421)
    }, 
    [2] = {
        name = "Mobile", 
        emoji = utf8.char(128241)
    }, 
    [3] = {
        name = "Console", 
        emoji = utf8.char(127918)
    }
};
v5 = {};
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 0);
v5.Gun = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 1);
v5.Melee = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 2);
v5.MeleeThrow = v6;
v4.HitEffectWeaponTypes = v5;
v5 = {};
local v7 = {};
local v8 = buffer.create(1);
buffer.writeu8(v8, 0, 0);
v7.Retry = v8;
v8 = buffer.create(1);
buffer.writeu8(v8, 0, 1);
v7.Success = v8;
v8 = buffer.create(1);
buffer.writeu8(v8, 0, 2);
v7.Failed = v8;
v5.ResponseIDs = v7;
v7 = {};
v8 = buffer.create(1);
buffer.writeu8(v8, 0, 0);
v7.Map = v8;
v5.ContextIDs = v7;
v4.ContentStreamEnum = v5;
v5 = {};
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 0);
v5.Victory = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 1);
v5.Defeat = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 2);
v5.Tie = v6;
v6 = buffer.create(1);
buffer.writeu8(v6, 0, 3);
v5.Canceled = v6;
v4.MatchEndResultEnum = v5;
v0.Constants = v4;
v0.Char = v3;
v0.GetKeyFromBuffer = function(v9, v10) --[[ Line: 121 ]] --[[ Name: GetKeyFromBuffer ]]
    -- upvalues: v0 (copy)
    local l_CompBuffers_0 = v0.CompBuffers;
    for v12, v13 in pairs(v9) do
        if l_CompBuffers_0(v13, v10) then
            return v12;
        end;
    end;
end;
v0.CompBuffers = function(v14, v15) --[[ Line: 133 ]] --[[ Name: CompBuffers ]]
    local v16 = buffer.len(v14);
    if v16 ~= buffer.len(v15) then
        return false;
    else
        for v17 = 1, v16 do
            if buffer.readu8(v14, v17 - 1) ~= buffer.readu8(v15, v17 - 1) then
                return false;
            end;
        end;
        return true;
    end;
end;
return v0;