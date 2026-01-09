local l_TweenService_0 = game:GetService("TweenService");
return function(v1) --[[ Line: 14 ]]
    -- upvalues: l_TweenService_0 (copy)
    return task.spawn(function() --[[ Line: 15 ]]
        -- upvalues: v1 (copy), l_TweenService_0 (ref)
        while true do
            for v2 = 1, 8 do
                for _, v4 in v1 do
                    local l_Loading_0 = v4:FindFirstChild("Loading");
                    if l_Loading_0 then
                        for _, v7 in l_Loading_0:GetChildren() do
                            if v7:IsA("Frame") then
                                if v7.Name == "Middle" then
                                    v7.BackgroundTransparency = 0.5;
                                else
                                    local v8 = tonumber(v7.Name);
                                    if v8 then
                                        local v9 = {};
                                        if v8 == v2 then
                                            v9.BackgroundTransparency = 0.15;
                                        else
                                            v9.BackgroundTransparency = 0.9;
                                        end;
                                        l_TweenService_0:Create(v7, TweenInfo.new(0.3, Enum.EasingStyle.Circular), v9):Play();
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
                task.wait(0.1);
            end;
        end;
    end);
end;