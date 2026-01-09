local v0 = nil;
local function v3(v1, ...) --[[ Line: 34 ]] --[[ Name: acquireRunnerThreadAndCallEventHandler ]]
    -- upvalues: v0 (ref)
    local l_v0_0 = v0;
    v0 = nil;
    v1(...);
    v0 = l_v0_0;
end;
local function v4() --[[ Line: 45 ]] --[[ Name: runEventHandlerInFreeThread ]]
    -- upvalues: v3 (copy)
    while true do
        v3(coroutine.yield());
    end;
end;
local v5 = {};
v5.__index = v5;
v5.new = function(v6, v7) --[[ Line: 60 ]] --[[ Name: new ]]
    -- upvalues: v5 (copy)
    return (setmetatable({
        _connected = true, 
        _signal = v6, 
        _fn = v7, 
        _next = false
    }, v5));
end;
v5.Disconnect = function(v8) --[[ Line: 69 ]] --[[ Name: Disconnect ]]
    v8._connected = false;
    if v8._signal._handlerListHead == v8 then
        v8._signal._handlerListHead = v8._next;
        return;
    else
        local l__handlerListHead_0 = v8._signal._handlerListHead;
        while l__handlerListHead_0 and l__handlerListHead_0._next ~= v8 do
            l__handlerListHead_0 = l__handlerListHead_0._next;
        end;
        if l__handlerListHead_0 then
            l__handlerListHead_0._next = v8._next;
        end;
        return;
    end;
end;
v5.Destroy = v5.Disconnect;
local v10 = {};
v10.__index = v10;
v10.new = function() --[[ Line: 104 ]] --[[ Name: new ]]
    -- upvalues: v10 (copy)
    return (setmetatable({
        _handlerListHead = false
    }, v10));
end;
v10.Connect = function(v11, v12) --[[ Line: 110 ]] --[[ Name: Connect ]]
    -- upvalues: v5 (copy)
    local v13 = v5.new(v11, v12);
    if v11._handlerListHead then
        v13._next = v11._handlerListHead;
        v11._handlerListHead = v13;
        return v13;
    else
        v11._handlerListHead = v13;
        return v13;
    end;
end;
v10.DisconnectAll = function(v14) --[[ Line: 123 ]] --[[ Name: DisconnectAll ]]
    v14._handlerListHead = false;
end;
v10.Destroy = v10.DisconnectAll;
v10.Fire = function(v15, ...) --[[ Line: 132 ]] --[[ Name: Fire ]]
    -- upvalues: v0 (ref), v4 (copy)
    local l__handlerListHead_1 = v15._handlerListHead;
    while l__handlerListHead_1 do
        if l__handlerListHead_1._connected then
            if not v0 then
                v0 = coroutine.create(v4);
                coroutine.resume(v0);
            end;
            task.spawn(v0, l__handlerListHead_1._fn, ...);
        end;
        l__handlerListHead_1 = l__handlerListHead_1._next;
    end;
end;
v10.Wait = function(v17) --[[ Line: 149 ]] --[[ Name: Wait ]]
    local v18 = coroutine.running();
    local v19 = nil;
    v19 = v17:Connect(function(...) --[[ Line: 152 ]]
        -- upvalues: v19 (ref), v18 (copy)
        v19:Disconnect();
        task.spawn(v18, ...);
    end);
    return coroutine.yield();
end;
v10.Once = function(v20, v21) --[[ Line: 161 ]] --[[ Name: Once ]]
    local v22 = nil;
    v22 = v20:Connect(function(...) --[[ Line: 163 ]]
        -- upvalues: v22 (ref), v21 (copy)
        if v22._connected then
            v22:Disconnect();
        end;
        v21(...);
    end);
    return v22;
end;
setmetatable(v10, {
    __index = function(_, v24) --[[ Line: 174 ]] --[[ Name: __index ]]
        error(("Attempt to get Signal::%s (not a valid member)"):format((tostring(v24))), 2);
    end, 
    __newindex = function(_, v26, _) --[[ Line: 177 ]] --[[ Name: __newindex ]]
        error(("Attempt to set Signal::%s (not a valid member)"):format((tostring(v26))), 2);
    end
});
return v10;