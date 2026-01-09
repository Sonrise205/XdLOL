local v0 = {};
v0.__index = v0;
local l_CollectionService_0 = game:GetService("CollectionService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v5 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v6 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local v7 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
v0.new = function() --[[ Line: 52 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    if v0.currentToolbar then
        v0.currentToolbar:CleanUp();
        v0.currentToolbar = nil;
    end;
    local v9 = setmetatable({}, v0);
    v9.ToolsInOrder = {};
    v9.CurrentIndexSelected = -1;
    v0.currentToolbar = v9;
    return v9;
end;
v0.ConstructBtn = function(v10, v11) --[[ Line: 68 ]] --[[ Name: ConstructBtn ]]
    -- upvalues: l_CollectionService_0 (copy), l_ReplicatedStorage_0 (copy)
    local v12 = "GeneralToolBtn";
    if l_CollectionService_0:HasTag(v11, "Gun") then
        v12 = "GunSpecificToolBtn";
    end;
    local v13 = l_ReplicatedStorage_0.Assets.UI._Templates.Buttons[v12]:Clone();
    v13.WeaponIcon.Icon.Image = v11.TextureId or "";
    v13.ItemNamePopup.mText.Text = v11.ToolTip;
    v13.ItemNamePopup.mTextBG.Text = v11.ToolTip;
    v13.ItemNamePopup.mText.TextTransparency = 1;
    v13.ItemNamePopup.mTextBG.TextTransparency = 1;
    v13.MouseButton1Down:Connect(function() --[[ Line: 83 ]]
        -- upvalues: v10 (copy), v11 (copy)
        local l_v10_IndexFromTool_0 = v10:GetIndexFromTool(v11);
        if l_v10_IndexFromTool_0 == -1 then
            return;
        else
            v10:AttemptEquipIndex(l_v10_IndexFromTool_0);
            return;
        end;
    end);
    return v13;
end;
v0.SetAmmoForGunSpecificTool = function(v15, v16, v17, v18) --[[ Line: 92 ]] --[[ Name: SetAmmoForGunSpecificTool ]]
    local l_v15_IndexFromTool_0 = v15:GetIndexFromTool(v16);
    if l_v15_IndexFromTool_0 == -1 then
        return;
    else
        local l_btn_0 = v15.ToolsInOrder[l_v15_IndexFromTool_0].btn;
        if not l_btn_0:FindFirstChild("Ammo") then
            return;
        else
            l_btn_0.Ammo.Text = string.format("%d <font size=\"15\">/ %d</font>", v17, v18);
            return;
        end;
    end;
end;
local v21 = {};
v0.ItemNamePopup = function(_, v23) --[[ Line: 110 ]] --[[ Name: ItemNamePopup ]]
    -- upvalues: v21 (copy), v5 (copy), l_TweenService_0 (copy)
    for _, v25 in v21 do
        v25:Cancel();
    end;
    table.clear(v21);
    for _, v27 in v5.InGameUI.Bottom.Backpack:GetChildren() do
        if v27:IsA("GuiObject") and v27 ~= v23 and v27:FindFirstChild("ItemNamePopup") ~= nil then
            v27.ItemNamePopup.Visible = false;
        end;
    end;
    for _, v29 in {
        v23.ItemNamePopup.mText, 
        v23.ItemNamePopup.mTextBG
    } do
        v29.TextTransparency = 0;
        local v30 = l_TweenService_0:Create(v29, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.5), {
            TextTransparency = 1
        });
        v30:Play();
        table.insert(v21, v30);
    end;
    v23.ItemNamePopup.Visible = true;
end;
v0.FixUpOrderForBtns = function(v31) --[[ Line: 140 ]] --[[ Name: FixUpOrderForBtns ]]
    for v32, v33 in pairs(v31.ToolsInOrder) do
        v33.btn.LayoutOrder = v32;
    end;
end;
v0.ToolAdded = function(v34, v35) --[[ Line: 146 ]] --[[ Name: ToolAdded ]]
    -- upvalues: v5 (copy)
    if v34:GetIndexFromTool(v35) ~= -1 then
        return;
    else
        local v36 = v34:ConstructBtn(v35);
        local v37 = {
            tool = v35, 
            btn = v36, 
            btnDefaultSize = v36.Size
        };
        v36.LayoutOrder = #v34.ToolsInOrder + 1;
        v36.Parent = v5.InGameUI.Bottom.Backpack;
        table.insert(v34.ToolsInOrder, v37);
        return;
    end;
end;
v0.ToolDestroyed = function(v38, v39) --[[ Line: 167 ]] --[[ Name: ToolDestroyed ]]
    local l_v38_IndexFromTool_0 = v38:GetIndexFromTool(v39);
    if l_v38_IndexFromTool_0 == -1 then
        return;
    else
        v38.ToolsInOrder[l_v38_IndexFromTool_0].btn:Destroy();
        table.remove(v38.ToolsInOrder, l_v38_IndexFromTool_0);
        v38:FixUpOrderForBtns();
        return;
    end;
end;
v0.ToolEquipped = function(v41, v42) --[[ Line: 179 ]] --[[ Name: ToolEquipped ]]
    -- upvalues: l_UserInputService_0 (copy), l_TweenService_0 (copy)
    local l_v41_IndexFromTool_0 = v41:GetIndexFromTool(v42);
    if l_v41_IndexFromTool_0 == -1 then
        return;
    else
        local l_l_UserInputService_0_LastInputType_0 = l_UserInputService_0:GetLastInputType();
        for v45, v46 in pairs(v41.ToolsInOrder) do
            if v46.btn and v46.btn.Parent then
                if l_l_UserInputService_0_LastInputType_0 == Enum.UserInputType.Gamepad1 then
                    local v47 = v45 ~= l_v41_IndexFromTool_0;
                    v46.btn.Number.Visible = not v47;
                    v46.btn.ControllerButton.Visible = v47;
                else
                    v46.btn.Number.Visible = true;
                    v46.btn.ControllerButton.Visible = false;
                end;
            end;
        end;
        v41.CurrentIndexSelected = l_v41_IndexFromTool_0;
        local v48 = v41.ToolsInOrder[l_v41_IndexFromTool_0];
        v41:ItemNamePopup(v48.btn);
        l_TweenService_0:Create(v48.btn, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(v48.btnDefaultSize.X.Offset * 1.2, v48.btnDefaultSize.Y.Offset * 1.2)
        }):Play();
        return;
    end;
end;
v0.ToolUnequipped = function(v49, v50) --[[ Line: 212 ]] --[[ Name: ToolUnequipped ]]
    -- upvalues: l_TweenService_0 (copy)
    local l_v49_IndexFromTool_0 = v49:GetIndexFromTool(v50);
    if l_v49_IndexFromTool_0 == -1 then
        return;
    else
        local v52 = v49.ToolsInOrder[l_v49_IndexFromTool_0];
        l_TweenService_0:Create(v52.btn, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = v52.btnDefaultSize
        }):Play();
        return;
    end;
end;
v0.GetIndexFromTool = function(v53, v54) --[[ Line: 224 ]] --[[ Name: GetIndexFromTool ]]
    for v55, v56 in pairs(v53.ToolsInOrder) do
        if v56.tool == v54 then
            return v55;
        end;
    end;
    return -1;
end;
v0.AttemptEquipIndex = function(v57, v58) --[[ Line: 234 ]] --[[ Name: AttemptEquipIndex ]]
    -- upvalues: l_LocalPlayer_0 (copy), v6 (copy), v7 (copy)
    if not l_LocalPlayer_0.Character then
        return;
    else
        local l_Humanoid_0 = l_LocalPlayer_0.Character:FindFirstChild("Humanoid");
        if not l_Humanoid_0 or l_Humanoid_0.Health <= 0 then
            return;
        elseif v58 < 0 or v58 > 9 then
            return;
        elseif not v57.ToolsInOrder[v58] then
            return;
        elseif v57.CurrentIndexSelected == v58 or v57.ToolsInOrder[v58].tool.Parent == l_LocalPlayer_0.Character then
            if (not v6.CurrentMatch or not v6.CurrentMatch.Arena) and not v7.Cache.InShootingRange then
                l_Humanoid_0:UnequipTools();
                v57:ToolUnequipped(v57.ToolsInOrder[v58].tool);
                v57.CurrentIndexSelected = -1;
            end;
            return;
        else
            if v57.CurrentIndexSelected ~= -1 then
                v57:ToolUnequipped(v57.ToolsInOrder[v57.CurrentIndexSelected].tool);
            end;
            v57.CurrentIndexSelected = v58;
            l_Humanoid_0:EquipTool(v57.ToolsInOrder[v58].tool);
            v57:ToolEquipped(v57.ToolsInOrder[v58].tool);
            return;
        end;
    end;
end;
v0.CleanUp = function(v60) --[[ Line: 275 ]] --[[ Name: CleanUp ]]
    for _, v62 in pairs(v60.ToolsInOrder) do
        v62.btn:Destroy();
    end;
    table.clear(v60.ToolsInOrder);
end;
return v0;