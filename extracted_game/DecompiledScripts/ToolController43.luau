local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_UserInputService_0 = game:GetService("UserInputService");
local v4 = {};
local l_UIToolbar_0 = require(script:WaitForChild("UIToolbar"));
local l_InputMap_0 = require(l_ReplicatedStorage_0.Modules:WaitForChild("Configs"):WaitForChild("Settings"):WaitForChild("InputMap"));
local l_MatchController_0 = require(l_ReplicatedStorage_0.Modules.Controllers:WaitForChild("MatchController"));
local v8 = require(l_ReplicatedStorage_0.Modules.Configs.Settings.SettingsMain);
local v9 = require(l_ReplicatedStorage_0.Modules.Controllers.ViewmodelController);
local v10 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
v4.Connections = {};
v4.InitializedTools = {};
v4.CantEquipItems = 0;
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local v12 = {
    Gun = l_ReplicatedStorage_0.Modules.Controllers.WeaponController.Gun, 
    Melee = l_ReplicatedStorage_0.Modules.Controllers.WeaponController.Melee
};
v4.BackpackAdded = function(v13, v14) --[[ Line: 55 ]] --[[ Name: BackpackAdded ]]
    -- upvalues: l_UIToolbar_0 (copy), v4 (copy)
    if v13.CurToolbar then
        v13.CurToolbar:CleanUp();
    end;
    v13.CantEquipItems = 0;
    for _, v16 in pairs(v13.Connections) do
        if v16.Connected then
            v16:Disconnect();
        end;
    end;
    v13.CurToolbar = l_UIToolbar_0.new();
    table.clone(v13.Connections);
    table.insert(v13.Connections, v14.ChildAdded:Connect(function(v17) --[[ Line: 72 ]]
        -- upvalues: v4 (ref), v13 (copy)
        if not v17:IsA("Tool") then
            return;
        elseif table.find(v4.InitializedTools, v17) then
            return;
        else
            v13:ToolAdded(v17);
            return;
        end;
    end));
    for _, v19 in pairs(v14:GetChildren()) do
        if v19:IsA("Tool") and not table.find(v13.InitializedTools, v19) then
            v13:ToolAdded(v19);
        end;
    end;
    v13.CurBackpack = v14;
end;
v4.ToolAdded = function(v20, v21) --[[ Line: 87 ]] --[[ Name: ToolAdded ]]
    -- upvalues: v4 (copy), l_CollectionService_0 (copy), v12 (copy), l_MatchController_0 (copy), v10 (copy), l_LocalPlayer_0 (copy), v9 (copy)
    v21.AncestryChanged:Connect(function() --[[ Line: 88 ]]
        -- upvalues: v21 (copy), v20 (copy), v4 (ref)
        if v21.Parent then
            return;
        else
            v20.CurToolbar:ToolDestroyed(v21);
            local v22 = table.find(v4.InitializedTools, v21);
            if v22 then
                table.remove(v4.InitializedTools, v22);
            end;
            return;
        end;
    end);
    v20.CurToolbar:ToolAdded(v21);
    local v23 = nil;
    for _, v25 in pairs(l_CollectionService_0:GetTags(v21)) do
        if v12[v25] then
            v23 = require(v12[v25]).new(v21);
            break;
        end;
    end;
    v21.Equipped:Connect(function() --[[ Line: 111 ]]
        -- upvalues: v20 (copy), v21 (copy), v23 (ref)
        v20.CurToolbar:ToolEquipped(v21);
        v23:Equip();
    end);
    v21.Unequipped:Connect(function() --[[ Line: 117 ]]
        -- upvalues: v20 (copy), v21 (copy), v23 (ref)
        v20.CurToolbar:ToolUnequipped(v21);
        v23:Unequip();
    end);
    v21.Destroying:Connect(function() --[[ Line: 123 ]]
        -- upvalues: v20 (copy), v21 (copy)
        v20:ToolRemoving(v21);
    end);
    local l_Highlight_0 = Instance.new("Highlight");
    l_Highlight_0.FillTransparency = 1;
    l_Highlight_0.OutlineTransparency = 1;
    l_Highlight_0.Name = "PreventSelfTeamHighlight";
    l_Highlight_0.Parent = v21;
    table.insert(v4.InitializedTools, v21);
    if (l_MatchController_0.CurrentMatch and l_MatchController_0.CurrentMatch.Arena or v10.Cache.InShootingRange) and #v4.InitializedTools == 1 then
        local l_Humanoid_0 = l_LocalPlayer_0.Character:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            if v9.activeViewmodel then
                v9.activeViewmodel:Destroy();
                v9.activeViewmodel = nil;
            end;
            l_Humanoid_0:EquipTool(v21);
        end;
    end;
end;
v4.ToolRemoving = function(v28, v29) --[[ Line: 149 ]] --[[ Name: ToolRemoving ]]
    v28.CurToolbar:ToolDestroyed(v29);
end;
v4.Init = function(v30) --[[ Line: 153 ]] --[[ Name: Init ]]
    -- upvalues: l_LocalPlayer_0 (copy), l_StarterGui_0 (copy), l_UserInputService_0 (copy), l_InputMap_0 (copy), v8 (copy)
    l_LocalPlayer_0.ChildAdded:Connect(function(v31) --[[ Line: 154 ]]
        -- upvalues: v30 (copy)
        if v31:IsA("Backpack") then
            v30:BackpackAdded(v31);
        end;
    end);
    local l_Backpack_0 = l_LocalPlayer_0:FindFirstChild("Backpack");
    if l_Backpack_0 and not v30.CurBackpack then
        v30:BackpackAdded(l_Backpack_0);
    end;
    l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    local function v34(v33) --[[ Line: 168 ]] --[[ Name: incrementalEquip ]]
        -- upvalues: v30 (copy)
        if v33 ~= 1 and v33 ~= -1 then
            return;
        elseif v30.CurToolbar.CurrentIndexSelected == -1 then
            v30.CurToolbar:AttemptEquipIndex(v33 == 1 and v33 or #v30.CurToolbar.ToolsInOrder);
            return;
        elseif v30.CurToolbar.CurrentIndexSelected == 1 and v33 == -1 then
            v30.CurToolbar:AttemptEquipIndex(#v30.CurToolbar.ToolsInOrder);
            return;
        elseif v30.CurToolbar.CurrentIndexSelected == #v30.CurToolbar.ToolsInOrder and v33 == 1 then
            v30.CurToolbar:AttemptEquipIndex(1);
            return;
        else
            v30.CurToolbar:AttemptEquipIndex(v30.CurToolbar.CurrentIndexSelected + v33);
            return;
        end;
    end;
    l_UserInputService_0.InputBegan:Connect(function(v35, v36) --[[ Line: 182 ]]
        -- upvalues: v30 (copy), l_InputMap_0 (ref), v34 (copy)
        if v36 then
            return;
        elseif v30.CantEquipItems > 0 then
            return;
        elseif v35.KeyCode.Value >= 48 and v35.KeyCode.Value <= 57 then
            if v35.KeyCode.Value == 48 then
                v30.CurToolbar:AttemptEquipIndex(10);
                return;
            else
                v30.CurToolbar:AttemptEquipIndex(9 - (57 - v35.KeyCode.Value));
                return;
            end;
        elseif v35.KeyCode == l_InputMap_0.GamepadSwapWeapons then
            if v30.CurToolbar.CurrentIndexSelected == -1 or v30.CurToolbar.CurrentIndexSelected == 1 then
                v30.CurToolbar:AttemptEquipIndex(2);
                return;
            else
                v30.CurToolbar:AttemptEquipIndex(1);
                return;
            end;
        else
            if v35.KeyCode == l_InputMap_0.GamepadNextWeapon or v35.KeyCode == l_InputMap_0.GamepadPreviousWeapon then
                v34(v35.KeyCode == l_InputMap_0.GamepadNextWeapon and 1 or -1);
            end;
            return;
        end;
    end);
    l_UserInputService_0.InputChanged:Connect(function(v37, v38) --[[ Line: 204 ]]
        -- upvalues: v30 (copy), v8 (ref), l_LocalPlayer_0 (ref), v34 (copy)
        if v38 then
            return;
        elseif v30.CantEquipItems > 0 then
            return;
        elseif v37.UserInputType ~= Enum.UserInputType.MouseWheel then
            return;
        elseif not v8.Settings.WeaponScrolling then
            return;
        elseif l_LocalPlayer_0.CameraMode ~= Enum.CameraMode.LockFirstPerson then
            return;
        else
            v34(v37.Position.Z >= 0 and 1 or -1);
            return;
        end;
    end);
end;
return v4;