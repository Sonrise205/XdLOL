local v0 = {};
v0.__index = v0;
v0.new = function(v1, v2) --[[ Line: 45 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    return (setmetatable({
        cacheTime = v1, 
        items = {}, 
        resetCacheTimeOnIndex = v2
    }, v0));
end;
v0._Check = function(v3) --[[ Line: 55 ]] --[[ Name: _Check ]]
    local v4 = os.clock();
    for v5 = #v3.items, 1, -1 do
        local v6 = v3.items[v5];
        if v4 - v6.cpu_time > v3.cacheTime then
            if v6.cleanup_func then
                v6.cleanup_func(v6.id, v6.item);
            end;
            table.remove(v3.items, v5);
        elseif v3.resetCacheTimeOnIndex then
            v6.cpu_time = v4;
        end;
    end;
end;
v0.CheckIdentifierExists = function(v7, v8) --[[ Line: 73 ]] --[[ Name: CheckIdentifierExists ]]
    v7:_Check();
    for _, v10 in pairs(v7.items) do
        if v10.id == v8 then
            return true;
        end;
    end;
    return false;
end;
v0.AddItem = function(v11, v12, v13, v14) --[[ Line: 85 ]] --[[ Name: AddItem ]]
    v11:_Check();
    table.insert(v11.items, {
        item = v12, 
        cpu_time = os.clock(), 
        id = v13, 
        cleanup_func = v14
    });
end;
v0.OverrideItem = function(v15, v16, v17) --[[ Line: 96 ]] --[[ Name: OverrideItem ]]
    local v18 = false;
    for _, v20 in v15.items do
        if v20.id == v16 then
            v20.cpu_time = os.clock();
            v20.item = v17;
            v18 = true;
            break;
        end;
    end;
    if v18 then
        v15:_Check();
        return;
    else
        v15:AddItem(v17, v16);
        return;
    end;
end;
v0.GetItemByIdentifier = function(v21, v22) --[[ Line: 118 ]] --[[ Name: GetItemByIdentifier ]]
    v21:_Check();
    for _, v24 in pairs(v21.items) do
        if v24.id == v22 then
            return v24.item;
        end;
    end;
    return nil;
end;
return v0;