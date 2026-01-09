local v0 = {};
local v1 = {
    attachments = {}, 
    motors_6D = {}
};
v0.Unragdoll = function(_, v3, v4) --[[ Line: 10 ]] --[[ Name: Unragdoll ]]
    -- upvalues: v1 (copy)
    if v3 then
        local l_HumanoidRootPart_0 = v3:FindFirstChild("HumanoidRootPart");
        local l_RagdollInstances_0 = v3:FindFirstChild("RagdollInstances");
        local l_Humanoid_0 = v3:FindFirstChild("Humanoid");
        if l_Humanoid_0 and l_HumanoidRootPart_0 and l_RagdollInstances_0 then
            for v8, v9 in pairs(v1.motors_6D) do
                v8.Part0 = v9;
            end;
            table.clear(v1.motors_6D);
            for _, v11 in pairs(v1.attachments) do
                v11:Destroy();
            end;
            table.clear(v1.attachments);
            l_RagdollInstances_0:Destroy();
            l_Humanoid_0.EvaluateStateMachine = true;
            l_Humanoid_0:ChangeState(Enum.HumanoidStateType.GettingUp);
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 32 ]]
                -- upvalues: l_HumanoidRootPart_0 (copy), v4 (copy)
                l_HumanoidRootPart_0:SetNetworkOwner(v4);
            end);
            if not l_status_0 then
                print("Failed to set Network Ownership in ragdoll module, error: " .. l_result_0);
            end;
        end;
    end;
end;
v0.Ragdoll = function(_, v15, v16) --[[ Line: 43 ]] --[[ Name: Ragdoll ]]
    if not v15 then
        return;
    elseif not v15.Parent then
        return;
    elseif not v15:FindFirstChild("Torso") then
        return;
    elseif not v15:FindFirstChild("HumanoidRootPart") then
        return;
    elseif not v15:FindFirstChild("Head") then
        return;
    else
        local l_HumanoidRootPart_1 = v15:FindFirstChild("HumanoidRootPart");
        local l_RagdollInstances_1 = v15:FindFirstChild("RagdollInstances");
        local l_Humanoid_1 = v15:FindFirstChild("Humanoid");
        l_HumanoidRootPart_1.CollisionGroup = "Ragdoll";
        if l_Humanoid_1 and l_HumanoidRootPart_1 and not l_RagdollInstances_1 then
            if v16 then
                local l_status_1, l_result_1 = pcall(function() --[[ Line: 58 ]]
                    -- upvalues: l_HumanoidRootPart_1 (copy)
                    l_HumanoidRootPart_1:SetNetworkOwner();
                end);
                if not l_status_1 then
                    print("Failed to set Network Ownership in ragdoll module, error: " .. l_result_1);
                end;
            end;
            l_RagdollInstances_1 = Instance.new("Folder");
            l_HumanoidRootPart_1.Anchored = false;
            l_Humanoid_1.EvaluateStateMachine = false;
            l_RagdollInstances_1.Name = "RagdollInstances";
            l_RagdollInstances_1.Parent = v15;
            for _, v23 in pairs(v15:GetDescendants()) do
                if not v23:IsDescendantOf(l_HumanoidRootPart_1) then
                    local l_v23_FirstAncestorWhichIsA_0 = v23:FindFirstAncestorWhichIsA("Accessory");
                    if not l_v23_FirstAncestorWhichIsA_0 or l_v23_FirstAncestorWhichIsA_0.Parent ~= v15 then
                        if v23:IsA("BasePart") and v23 ~= l_HumanoidRootPart_1 then
                            v23.CollisionGroup = "Ragdoll";
                            local l_Part_0 = Instance.new("Part");
                            local l_Weld_0 = Instance.new("Weld");
                            l_Part_0.CollisionGroup = "Players";
                            l_Part_0.Name = "ragdollHitbox";
                            l_Part_0.Size = v23.Size * 0.75;
                            l_Part_0.Transparency = 1;
                            l_Part_0.Massless = true;
                            l_Part_0.Shape = Enum.PartType.Block;
                            l_Part_0.CollisionGroup = "Ragdoll";
                            l_Part_0.CanCollide = true;
                            l_Weld_0.Part0 = v23;
                            l_Weld_0.Part1 = l_Part_0;
                            l_Part_0.Parent = l_RagdollInstances_1;
                            l_Weld_0.Parent = l_Part_0;
                        elseif v23:IsA("Motor6D") then
                            local l_BallSocketConstraint_0 = Instance.new("BallSocketConstraint");
                            local l_Attachment_0 = Instance.new("Attachment");
                            local l_Attachment_1 = Instance.new("Attachment");
                            l_BallSocketConstraint_0.Name = "ball_Socket_Constraint | Ragdoll Module";
                            l_Attachment_0.Name = "second_Attachment | Ragdoll Module";
                            l_Attachment_1.Name = "first_Attachment | Ragdoll Module";
                            l_Attachment_0.CFrame = v23.C1;
                            l_Attachment_1.CFrame = v23.C0;
                            l_BallSocketConstraint_0.LimitsEnabled = true;
                            l_BallSocketConstraint_0.MaxFrictionTorque = 1;
                            l_BallSocketConstraint_0.UpperAngle = 45;
                            l_BallSocketConstraint_0.TwistLimitsEnabled = true;
                            l_BallSocketConstraint_0.TwistLowerAngle = -22.5;
                            l_BallSocketConstraint_0.TwistUpperAngle = 22.5;
                            l_BallSocketConstraint_0.Attachment1 = l_Attachment_0;
                            l_BallSocketConstraint_0.Attachment0 = l_Attachment_1;
                            l_BallSocketConstraint_0.Parent = l_RagdollInstances_1;
                            l_Attachment_0.Parent = v23.Part1;
                            l_Attachment_1.Parent = v23.Part0;
                            v23.Part0 = nil;
                        end;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
return v0;