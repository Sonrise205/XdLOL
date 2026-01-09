local v0 = {};
v0.__index = v0;
v0.new = function() --[[ Line: 41 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    local v1 = setmetatable({}, v0);
    v1.Tasks = {};
    return v1;
end;
v0.GiveTask = function(v2, v3) --[[ Line: 50 ]] --[[ Name: GiveTask ]]
    if typeof(v3) == "table" and not v3.Destroy and not v3.CleanUp and not v3.Disconnect and not v3.DisconnectAll then
        error("Invalid MaidTask, class/table must contain at least one of the following methods for cleanup: :Destroy(), :CleanUp(), :DisconnectAll() or :Disconnect().");
        return;
    else
        table.insert(v2.Tasks, v3);
        return;
    end;
end;
v0.CleanUp = function(v4) --[[ Line: 60 ]] --[[ Name: CleanUp ]]
    for _, v6 in pairs(v4.Tasks) do
        if typeof(v6) == "function" then
            v6();
        elseif typeof(v6) == "RBXScriptConnection" then
            if v6.Connected then
                v6:Disconnect();
            end;
        elseif typeof(v6) == "Instance" then
            v6:Destroy();
        elseif typeof(v6) == "thread" then
            task.cancel(v6);
        else
            if v6.Destroy then
                v6:Destroy();
            end;
            if v6.CleanUp then
                v6:CleanUp();
            end;
            if v6.Disconnect then
                v6:Disconnect();
            end;
            if v6.DisconnectAll then
                v6:DisconnectAll();
            end;
        end;
    end;
    table.clear(v4.Tasks);
end;
return v0;