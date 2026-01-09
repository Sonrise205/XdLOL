local v0 = {
    _activeCharms = {}, 
    _toolsListening = {}
};
local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local v3 = require(l_ReplicatedStorage_0.Modules.Configs.Misc.CharmConfig);
local v4 = require(l_ReplicatedStorage_0.Modules.Lib.Spring);
v0.CheckWeaponCharm = function(v5, v6) --[[ Line: 51 ]] --[[ Name: CheckWeaponCharm ]]
    local l_v6_Attribute_0 = v6:GetAttribute("Charm");
    if l_v6_Attribute_0 then
        local v8 = v5._activeCharms[v6];
        if v8 then
            if v8.CharmName ~= l_v6_Attribute_0 then
                v5:_RemoveTool(v6);
            else
                return;
            end;
        end;
        v5:_AddToolCharm(v6, l_v6_Attribute_0);
        return;
    else
        v5:_RemoveTool(v6);
        return;
    end;
end;
v0._AddToolCharm = function(v9, v10, v11) --[[ Line: 71 ]] --[[ Name: _AddToolCharm ]]
    -- upvalues: v3 (copy), v4 (copy)
    print("Adding tool " .. v10.Name);
    local v12 = v3.Charms[v11];
    if not v12 then
        error((("%*::Could not identify charm %*."):format(script.Name, v11)));
        return;
    else
        local l_ToolHandle_0 = v10:FindFirstChild("ToolHandle");
        if not l_ToolHandle_0 then
            return;
        else
            local l_CharmPosition_0 = l_ToolHandle_0:FindFirstChild("CharmPosition");
            if not l_CharmPosition_0 then
                warn((("%*::Can not apply charm %* for weapon %* because the weapon has no \"CharmPosition\" attachment under \"ToolHandle\"."):format(script.Name, v11, (v10:GetFullName()))));
                return;
            else
                local v15 = v12.Model:Clone();
                v15.Name = "Charm";
                v15.Parent = v10;
                table.insert(v9._toolsListening, v10);
                v9._activeCharms[v10] = {
                    CharmName = v11, 
                    Model = v15, 
                    Springs = {
                        X = v4.new(3, 5, 300, 0, 0, 0), 
                        Z = v4.new(3, 5, 300, 0, 0, 0)
                    }, 
                    LastCF = v15.Main.CFrame, 
                    Attachment = l_CharmPosition_0
                };
                v9:_CheckJobs();
                return;
            end;
        end;
    end;
end;
v0._CheckJobs = function(v16) --[[ Line: 115 ]] --[[ Name: _CheckJobs ]]
    -- upvalues: l_RunService_0 (copy)
    if #v16._toolsListening == 0 then
        if v16._renderstepBound then
            v16._renderstepBound = false;
            l_RunService_0:UnbindFromRenderStep("CharmRuntime");
            return;
        end;
    elseif not v16._renderstepBound then
        v16._renderstepBound = true;
        l_RunService_0:BindToRenderStep("CharmRuntime", Enum.RenderPriority.Character.Value + 5, v16._RenderstepFunction);
    end;
end;
v0._RemoveTool = function(v17, v18) --[[ Line: 131 ]] --[[ Name: _RemoveTool ]]
    print("Removing tool " .. v18.Name);
    local v19 = table.find(v17._toolsListening, v18);
    if v19 then
        table.remove(v17._toolsListening, v19);
    end;
    local v20 = v17._activeCharms[v18];
    v17._activeCharms[v18] = nil;
    if v20 then
        v20.Model:Destroy();
    end;
    v17:_CheckJobs();
end;
v0._RenderstepFunction = function(_) --[[ Line: 150 ]] --[[ Name: _RenderstepFunction ]]
    -- upvalues: v0 (copy)
    for v22, v23 in v0._activeCharms do
        if not v22.Parent or not v23.Model.Parent then
            v0:_RemoveTool(v22);
        else
            local l_Model_0 = v23.Model;
            local l_Attachment_0 = v23.Attachment;
            local l_WorldCFrame_0 = l_Attachment_0.WorldCFrame;
            local v27 = math.clamp((l_WorldCFrame_0.Position - v23.LastCF.Position).Y * 3, -15, 15);
            local v28 = nil;
            local v29 = nil;
            local l_Position_0 = (l_WorldCFrame_0 * v23.LastCF:Inverse()).Position;
            v28 = math.clamp(l_Position_0.X * 16, -15, 15);
            v29 = math.clamp(l_Position_0.Z * 16, -15, 15);
            l_Position_0 = nil;
            local v31, _, v33 = l_Attachment_0.WorldCFrame:ToOrientation();
            l_Position_0 = Vector3.new(math.deg(-v31), 0, (math.deg(-v33)));
            if l_Position_0.Magnitude > 0.001 then
                v23.Springs.X:SetGoal(l_Position_0.X - v27);
                v23.Springs.Z:SetGoal(l_Position_0.Z + v28 / 2 + v29 / 2);
            end;
            l_Model_0:PivotTo(l_Attachment_0.WorldCFrame * CFrame.Angles(math.rad(v23.Springs.X.Offset), 0, (math.rad(v23.Springs.Z.Offset))));
            v23.LastCF = l_WorldCFrame_0;
        end;
    end;
end;
return v0;