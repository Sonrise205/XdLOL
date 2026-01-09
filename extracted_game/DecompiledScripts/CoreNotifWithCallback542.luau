local l_StarterGui_0 = game:GetService("StarterGui");
return function(v1, v2) --[[ Line: 13 ]]
    -- upvalues: l_StarterGui_0 (copy)
    local l_BindableFunction_0 = Instance.new("BindableFunction");
    l_BindableFunction_0.OnInvoke = v2;
    v1.Callback = l_BindableFunction_0;
    l_StarterGui_0:SetCore("SendNotification", v1);
    task.delay(v1.Time and v1.Time + 3 or 10, function() --[[ Line: 21 ]]
        -- upvalues: l_BindableFunction_0 (copy)
        l_BindableFunction_0:Destroy();
    end);
end;