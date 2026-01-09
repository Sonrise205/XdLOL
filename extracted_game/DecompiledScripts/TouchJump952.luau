local _ = game:GetService("Players");
local l_GuiService_0 = game:GetService("GuiService");
local l_CommonUtils_0 = script.Parent.Parent:WaitForChild("CommonUtils");
local l_ConnectionUtil_0 = require(l_CommonUtils_0:WaitForChild("ConnectionUtil"));
local l_CharacterUtil_0 = require(l_CommonUtils_0:WaitForChild("CharacterUtil"));
local v5 = {
    HUMANOID_STATE_ENABLED_CHANGED = "HUMANOID_STATE_ENABLED_CHANGED", 
    HUMANOID_JUMP_POWER = "HUMANOID_JUMP_POWER", 
    HUMANOID = "HUMANOID", 
    JUMP_INPUT_ENDED = "JUMP_INPUT_ENDED", 
    MENU_OPENED = "MENU_OPENED"
};
local l_BaseCharacterController_0 = require(script.Parent:WaitForChild("BaseCharacterController"));
local v7 = setmetatable({}, l_BaseCharacterController_0);
v7.__index = v7;
v7.new = function() --[[ Line: 50 ]] --[[ Name: new ]]
    -- upvalues: l_BaseCharacterController_0 (copy), v7 (copy), l_ConnectionUtil_0 (copy)
    local v8 = setmetatable(l_BaseCharacterController_0.new(), v7);
    v8.parentUIFrame = nil;
    v8.jumpButton = nil;
    v8.externallyEnabled = false;
    v8.isJumping = false;
    v8._active = false;
    v8._connectionUtil = l_ConnectionUtil_0.new();
    return v8;
end;
v7._reset = function(v9) --[[ Line: 64 ]] --[[ Name: _reset ]]
    v9.isJumping = false;
    v9.touchObject = nil;
    if v9.jumpButton then
        v9.jumpButton.ImageRectOffset = Vector2.new(1, 146);
    end;
end;
v7.EnableButton = function(v10, v11) --[[ Line: 74 ]] --[[ Name: EnableButton ]]
    -- upvalues: v5 (copy), l_GuiService_0 (copy)
    if v11 == v10._active then
        v10:_reset();
        return;
    else
        return;
    end;
end;
v7.UpdateEnabled = function(v12) --[[ Line: 123 ]] --[[ Name: UpdateEnabled ]]
    -- upvalues: l_CharacterUtil_0 (copy)
    local v13 = l_CharacterUtil_0.getChild("Humanoid", "Humanoid");
    if v13 and v12.externallyEnabled and v13.JumpPower > 0 and v13:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
        v12:EnableButton(true);
        return;
    else
        v12:EnableButton(false);
        return;
    end;
end;
v7._setupConfigurations = function(v14) --[[ Line: 132 ]] --[[ Name: _setupConfigurations ]]
    -- upvalues: l_CharacterUtil_0 (copy), v5 (copy)
    local function v15() --[[ Line: 133 ]] --[[ Name: update ]]
        -- upvalues: v14 (copy)
        v14:UpdateEnabled();
    end;
    local v19 = l_CharacterUtil_0.onChild("Humanoid", "Humanoid", function(v16) --[[ Line: 138 ]]
        -- upvalues: v14 (copy), v5 (ref), v15 (copy)
        v14:UpdateEnabled();
        v14._connectionUtil:trackConnection(v5.HUMANOID_JUMP_POWER, v16:GetPropertyChangedSignal("JumpPower"):Connect(v15));
        v14._connectionUtil:trackConnection(v5.HUMANOID_STATE_ENABLED_CHANGED, v16.StateEnabledChanged:Connect(function(v17, v18) --[[ Line: 146 ]]
            -- upvalues: v14 (ref)
            if v17 == Enum.HumanoidStateType.Jumping and v18 ~= v14._active then
                v14:UpdateEnabled();
            end;
        end));
    end);
    v14._connectionUtil:trackConnection(v5.HUMANOID, v19);
end;
v7.Enable = function(v20, v21, v22) --[[ Line: 158 ]] --[[ Name: Enable ]]
    if v22 then
        v20.parentUIFrame = v22;
    end;
    if v20.externallyEnabled == v21 then
        return;
    else
        v20.externallyEnabled = v21;
        v20:UpdateEnabled();
        if v21 then
            v20:_setupConfigurations();
            return;
        else
            v20._connectionUtil:disconnectAll();
            return;
        end;
    end;
end;
v7.Create = function(v23) --[[ Line: 175 ]] --[[ Name: Create ]]
    if not v23.parentUIFrame then
        return;
    else
        if v23.jumpButton then
            v23.jumpButton:Destroy();
            v23.jumpButton = nil;
        end;
        if v23.absoluteSizeChangedConn then
            v23.absoluteSizeChangedConn:Disconnect();
            v23.absoluteSizeChangedConn = nil;
        end;
        v23.jumpButton = Instance.new("ImageButton");
        v23.jumpButton.Name = "JumpButton";
        v23.jumpButton.Visible = false;
        v23.jumpButton.BackgroundTransparency = 1;
        v23.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
        v23.jumpButton.ImageRectOffset = Vector2.new(1, 146);
        v23.jumpButton.ImageRectSize = Vector2.new(144, 144);
        local function v26() --[[ Line: 198 ]] --[[ Name: ResizeJumpButton ]]
            -- upvalues: v23 (copy)
            local v24 = math.min(v23.parentUIFrame.AbsoluteSize.x, v23.parentUIFrame.AbsoluteSize.y) <= 500;
            local v25 = v24 and 70 or 120;
            v23.jumpButton.Size = UDim2.new(0, v25, 0, v25);
            v23.jumpButton.Position = v24 and UDim2.new(1, -(v25 * 1.5 - 10), 1, -v25 - 20) or UDim2.new(1, -(v25 * 1.5 - 10), 1, -v25 * 1.75);
        end;
        v26();
        v23.absoluteSizeChangedConn = v23.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(v26);
        v23.touchObject = nil;
        v23.jumpButton.InputBegan:connect(function(v27) --[[ Line: 212 ]]
            -- upvalues: v23 (copy)
            if v23.touchObject or v27.UserInputType ~= Enum.UserInputType.Touch or v27.UserInputState ~= Enum.UserInputState.Begin then
                return;
            else
                v23.touchObject = v27;
                v23.jumpButton.ImageRectOffset = Vector2.new(146, 146);
                v23.isJumping = true;
                return;
            end;
        end);
        v23.jumpButton.Parent = v23.parentUIFrame;
        return;
    end;
end;
return v7;