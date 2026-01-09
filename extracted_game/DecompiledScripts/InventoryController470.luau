local l_select_0 = select;
local function v6(v1, v2, ...)
    local v3, v4 = {
        ...
    }, l_select_0("#", ...);
    for v5 = v2, v2 + v4 - 1 do
        v1[v5] = v3[v5 - v2 + 1];
    end;
end;
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local _ = game:GetService("UserInputService");
local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("TextService");
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local v13 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v14 = require(l_ReplicatedStorage_0.Modules.Controllers.MatchController);
local _ = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v16 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v18 = require(l_ReplicatedStorage_0.Modules.Configs.CaseConfigs);
local v19 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v20 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v21 = require(l_ReplicatedStorage_0.Modules.Misc.ItemPagesLoader);
local v22 = require(l_ReplicatedStorage_0.Modules.Misc.ConnectScrollingframeBottomReached);
local v23 = require(script.TradeController);
local v24 = require(script.TradeUpController);
local v25 = {
    LoadingPage = false, 
    LoadingPage_OtherPlayerInventory = false, 
    Mode = "Default", 
    ItemUIDsSelectedForTrash = {}
};
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_LocalPlayer_0:GetMouse();
local function v33(v28) --[[ Line: 77 ]] --[[ Name: comma_value ]]
    local v29 = tostring(v28);
    local _ = nil;
    repeat
        local v31, v32 = string.gsub(v29, "^(-?%d+)(%d%d%d)", "%1,%2");
        v29 = v31;
    until v32 == 0;
    return v29;
end;
local function v38(v34, v35) --[[ Line: 89 ]] --[[ Name: UIBtnClickedWhileDeleting ]]
    -- upvalues: v25 (copy), v13 (copy), v19 (copy)
    local v36 = table.find(v25.ItemUIDsSelectedForTrash, v35);
    if v36 then
        table.remove(v25.ItemUIDsSelectedForTrash, v36);
        v34.Delete.Visible = true;
        v34.Delete_Selected.Visible = false;
        if #v25.ItemUIDsSelectedForTrash == 0 then
            v13.MenuUI.Inventory.Bottom.Items.DeleteSelected.Visible = false;
        end;
        return;
    else
        local l_v19_ItemByUID_0 = v19:GetItemByUID(v35);
        if l_v19_ItemByUID_0 and not l_v19_ItemByUID_0.Undeletable then
            v34.Delete_Selected.Visible = true;
            v34.Delete.Visible = false;
            table.insert(v25.ItemUIDsSelectedForTrash, v35);
            v13.MenuUI.Inventory.Bottom.Items.DeleteSelected.Visible = true;
        end;
        return;
    end;
end;
local v39 = nil;
local v40 = 0;
local function v45(v41) --[[ Line: 119 ]] --[[ Name: openCase ]]
    -- upvalues: v13 (copy), l_ReplicatedStorage_0 (copy), v19 (copy)
    v13.CanChangeTabs = false;
    v13.MenuUI.Inventory.Visible = false;
    local v42, v43 = l_ReplicatedStorage_0.Remotes.PlayerData.Cases.Unbox:InvokeServer(v41.UID);
    if v42 then
        v13:CaseOpen(v41.CaseType, v43);
        v13.CanChangeTabs = true;
        local l_v19_ItemByUID_1 = v19:GetItemByUID(v43);
        if l_v19_ItemByUID_1 then
            v13:InspectSkin(l_v19_ItemByUID_1);
        end;
        if v13.MapVoting or v19.Cache.InMatch then
            v13:CloseAllTabs();
            return;
        else
            v13:ChangeTab("Inventory", true, true, true);
            return;
        end;
    else
        v13.CanChangeTabs = true;
        v13:ChangeTab("Inventory", true, true, true);
        v13:ErrorText(v43);
        return;
    end;
end;
local function _(v46, v47) --[[ Line: 149 ]] --[[ Name: createUIBtnForCase ]]
    -- upvalues: v18 (copy), v13 (copy), v19 (copy), v25 (copy), v39 (ref), v40 (ref), v45 (copy), v38 (copy)
    local v48 = v18[v46.CaseType];
    local v49 = nil;
    v49 = v13:CreateUIItemButton("Case", v46, v47, function(v50, v51) --[[ Line: 153 ]]
        -- upvalues: v13 (ref), v46 (ref), v19 (ref), v25 (ref), v39 (ref), v49 (ref), v40 (ref), v45 (ref), v48 (copy), v38 (ref)
        if v13.ModalsOpenCnt > 0 then
            return;
        else
            v46 = v19:GetItemByUID(v46.UID) or v46;
            if v25.Mode == "Default" then
                if v39 == v49 and os.clock() - v40 < 0.5 then
                    v45(v46);
                    return;
                else
                    v39 = v49;
                    v40 = os.clock();
                    local v52 = {
                        {
                            Name = "Open", 
                            Active = true, 
                            BGColor = Color3.fromRGB(86, 227, 61)
                        }, 
                        {
                            Name = "Inspect", 
                            Active = true, 
                            BGColor = Color3.fromRGB(219, 221, 227)
                        }, 
                        {
                            Name = "Delete", 
                            Active = not v46.Undeletable, 
                            BGColor = Color3.fromRGB(254, 60, 69), 
                            Delete = true, 
                            ItemName = v48.NiceName, 
                            ItemUID = v46.UID
                        }
                    };
                    local l_Dev_ItemSelectionCallback_0 = v25.Dev_ItemSelectionCallback;
                    if l_Dev_ItemSelectionCallback_0 then
                        table.insert(v52, 1, {
                            Name = "Select", 
                            Active = true, 
                            BGColor = Color3.fromRGB(255, 0, 255)
                        });
                    end;
                    v13:Dropdown(Vector2.new(v50, v51), v52, function(v54) --[[ Line: 203 ]]
                        -- upvalues: v45 (ref), v46 (ref), v25 (ref), v13 (ref), l_Dev_ItemSelectionCallback_0 (copy)
                        if v54 == "Open" then
                            v45(v46);
                            return;
                        elseif v54 == "Inspect" then
                            v25.CurrentCaseUIDViewing = v46.UID;
                            v13.MenuUI.Inventory.Bottom.Items.Visible = false;
                            v13:ViewCase(v13.MenuUI.Inventory.Bottom.ViewCase, v46.CaseType);
                            return;
                        else
                            if v54 == "Select" then
                                l_Dev_ItemSelectionCallback_0(v46.UID);
                                v25.Dev_ItemSelectionCallback = nil;
                            end;
                            return;
                        end;
                    end);
                    return;
                end;
            else
                v38(v49, v46.UID);
                return;
            end;
        end;
    end);
    return v49;
end;
local function _(v56, v57) --[[ Line: 224 ]] --[[ Name: createUIBtnForSkin ]]
    -- upvalues: v16 (copy), v13 (copy), v19 (copy), v25 (copy), v39 (ref), v40 (ref), v14 (copy), v38 (copy)
    local v58 = v16.Skins[v56.Skin];
    local v59 = nil;
    v59 = v13:CreateUIItemButton("Skin", v56, v57, function(v60, v61) --[[ Line: 228 ]]
        -- upvalues: v13 (ref), v56 (ref), v19 (ref), v25 (ref), v39 (ref), v59 (ref), v40 (ref), v58 (copy), v14 (ref), v38 (ref)
        if v13.ModalsOpenCnt > 0 then
            return;
        else
            v56 = v19:GetItemByUID(v56.UID) or v56;
            if v25.Mode == "Default" then
                if v39 == v59 and os.clock() - v40 < 0.5 and v19.Data.EquippedKnifeSkinUID ~= v56.UID and v19.Data.EquippedGunSkinUID ~= v56.UID then
                    v25:AttemptEquipSkin(v56);
                    return;
                else
                    v39 = v59;
                    v40 = os.clock();
                    local v62 = {};
                    local v63 = {
                        Name = "Equip"
                    };
                    local v64 = false;
                    if v19.Data.EquippedKnifeSkinUID ~= v56.UID then
                        v64 = v19.Data.EquippedGunSkinUID ~= v56.UID;
                    end;
                    v63.Active = v64;
                    v63.BGColor = Color3.fromRGB(86, 227, 61);
                    v64 = {
                        Name = "Inspect", 
                        Active = true, 
                        BGColor = Color3.fromRGB(219, 221, 227)
                    };
                    local v65 = {
                        Name = "Delete", 
                        Active = not v56.Undeletable, 
                        BGColor = Color3.fromRGB(254, 60, 69), 
                        Delete = true, 
                        ItemName = v58.NiceName, 
                        ItemUID = v56.UID
                    };
                    v6(v62, 1, v63, v64, v65);
                    v63 = v25.Dev_ItemSelectionCallback;
                    if v63 then
                        table.insert(v62, 1, {
                            Name = "Select", 
                            Active = true, 
                            BGColor = Color3.fromRGB(255, 0, 255)
                        });
                    end;
                    v13:Dropdown(Vector2.new(v60, v61), v62, function(v66) --[[ Line: 278 ]]
                        -- upvalues: v19 (ref), v56 (ref), v25 (ref), v14 (ref), v13 (ref), v63 (copy)
                        if v66 == "Equip" then
                            if v19.Data.EquippedKnifeSkinUID == v56.UID or v19.Data.EquippedGunSkinUID == v56.UID then
                                return;
                            else
                                v25:AttemptEquipSkin(v56);
                                return;
                            end;
                        elseif v66 == "Inspect" then
                            if v14.CurrentMatch and v14.CurrentMatch.Arena then
                                return;
                            else
                                v13:InspectSkin(v56);
                                return;
                            end;
                        else
                            if v66 == "Select" then
                                v63(v56.UID);
                                v25.Dev_ItemSelectionCallback = nil;
                            end;
                            return;
                        end;
                    end);
                    return;
                end;
            else
                v38(v59, v56.UID);
                return;
            end;
        end;
    end);
    return v59;
end;
local function v83() --[[ Line: 304 ]] --[[ Name: updateSkinEquippedStatusForButtons ]]
    -- upvalues: v19 (copy), v13 (copy), v16 (copy), v25 (copy), v39 (ref), v40 (ref), v14 (copy), v38 (copy)
    for _, v69 in pairs(v19.Data.Inventory) do
        if v69.CATEGORY == "Skin" then
            local l_FirstChild_0 = v13.MenuUI.Inventory.Bottom.Items.ContentsHolder.Contents:FindFirstChild(v69.UID);
            if v69.UID == v19.Data.EquippedKnifeSkinUID or v69.UID == v19.Data.EquippedGunSkinUID then
                if not l_FirstChild_0 then
                    local l_v69_0 = v69;
                    local v72 = v16.Skins[l_v69_0.Skin];
                    local v73 = nil;
                    do
                        local l_l_v69_0_0, l_v73_0 = l_v69_0, v73;
                        l_v73_0 = v13:CreateUIItemButton("Skin", l_l_v69_0_0, false, function(v76, v77) --[[ Line: 228 ]]
                            -- upvalues: v13 (ref), l_l_v69_0_0 (ref), v19 (ref), v25 (ref), v39 (ref), l_v73_0 (ref), v40 (ref), v72 (copy), v14 (ref), v38 (ref)
                            if v13.ModalsOpenCnt > 0 then
                                return;
                            else
                                l_l_v69_0_0 = v19:GetItemByUID(l_l_v69_0_0.UID) or l_l_v69_0_0;
                                if v25.Mode == "Default" then
                                    if v39 == l_v73_0 and os.clock() - v40 < 0.5 and v19.Data.EquippedKnifeSkinUID ~= l_l_v69_0_0.UID and v19.Data.EquippedGunSkinUID ~= l_l_v69_0_0.UID then
                                        v25:AttemptEquipSkin(l_l_v69_0_0);
                                        return;
                                    else
                                        v39 = l_v73_0;
                                        v40 = os.clock();
                                        local v78 = {};
                                        local v79 = {
                                            Name = "Equip"
                                        };
                                        local v80 = false;
                                        if v19.Data.EquippedKnifeSkinUID ~= l_l_v69_0_0.UID then
                                            v80 = v19.Data.EquippedGunSkinUID ~= l_l_v69_0_0.UID;
                                        end;
                                        v79.Active = v80;
                                        v79.BGColor = Color3.fromRGB(86, 227, 61);
                                        v80 = {
                                            Name = "Inspect", 
                                            Active = true, 
                                            BGColor = Color3.fromRGB(219, 221, 227)
                                        };
                                        local v81 = {
                                            Name = "Delete", 
                                            Active = not l_l_v69_0_0.Undeletable, 
                                            BGColor = Color3.fromRGB(254, 60, 69), 
                                            Delete = true, 
                                            ItemName = v72.NiceName, 
                                            ItemUID = l_l_v69_0_0.UID
                                        };
                                        v6(v78, 1, v79, v80, v81);
                                        v79 = v25.Dev_ItemSelectionCallback;
                                        if v79 then
                                            table.insert(v78, 1, {
                                                Name = "Select", 
                                                Active = true, 
                                                BGColor = Color3.fromRGB(255, 0, 255)
                                            });
                                        end;
                                        v13:Dropdown(Vector2.new(v76, v77), v78, function(v82) --[[ Line: 278 ]]
                                            -- upvalues: v19 (ref), l_l_v69_0_0 (ref), v25 (ref), v14 (ref), v13 (ref), v79 (copy)
                                            if v82 == "Equip" then
                                                if v19.Data.EquippedKnifeSkinUID == l_l_v69_0_0.UID or v19.Data.EquippedGunSkinUID == l_l_v69_0_0.UID then
                                                    return;
                                                else
                                                    v25:AttemptEquipSkin(l_l_v69_0_0);
                                                    return;
                                                end;
                                            elseif v82 == "Inspect" then
                                                if v14.CurrentMatch and v14.CurrentMatch.Arena then
                                                    return;
                                                else
                                                    v13:InspectSkin(l_l_v69_0_0);
                                                    return;
                                                end;
                                            else
                                                if v82 == "Select" then
                                                    v79(l_l_v69_0_0.UID);
                                                    v25.Dev_ItemSelectionCallback = nil;
                                                end;
                                                return;
                                            end;
                                        end);
                                        return;
                                    end;
                                else
                                    v38(l_v73_0, l_l_v69_0_0.UID);
                                    return;
                                end;
                            end;
                        end);
                        l_FirstChild_0 = l_v73_0;
                    end;
                    l_FirstChild_0.Parent = v13.MenuUI.Inventory.Bottom.Items.ContentsHolder.Contents;
                end;
                l_FirstChild_0.Equipped.Visible = true;
            elseif l_FirstChild_0 then
                l_FirstChild_0.Equipped.Visible = false;
            end;
        end;
    end;
    v25:FilterAndSortUpdate();
end;
local function _(v84, v85) --[[ Line: 329 ]] --[[ Name: createUIItemBtn ]]
    -- upvalues: v16 (copy), v13 (copy), v19 (copy), v25 (copy), v39 (ref), v40 (ref), v14 (copy), v38 (copy), v18 (copy), v45 (copy)
    local v86 = nil;
    if v84.CATEGORY == "Skin" then
        local l_v84_0 = v84;
        local v88 = v16.Skins[l_v84_0.Skin];
        local v89 = nil;
        v89 = v13:CreateUIItemButton("Skin", l_v84_0, v85, function(v90, v91) --[[ Line: 228 ]]
            -- upvalues: v13 (ref), l_v84_0 (ref), v19 (ref), v25 (ref), v39 (ref), v89 (ref), v40 (ref), v88 (copy), v14 (ref), v38 (ref)
            if v13.ModalsOpenCnt > 0 then
                return;
            else
                l_v84_0 = v19:GetItemByUID(l_v84_0.UID) or l_v84_0;
                if v25.Mode == "Default" then
                    if v39 == v89 and os.clock() - v40 < 0.5 and v19.Data.EquippedKnifeSkinUID ~= l_v84_0.UID and v19.Data.EquippedGunSkinUID ~= l_v84_0.UID then
                        v25:AttemptEquipSkin(l_v84_0);
                        return;
                    else
                        v39 = v89;
                        v40 = os.clock();
                        local v92 = {};
                        local v93 = {
                            Name = "Equip"
                        };
                        local v94 = false;
                        if v19.Data.EquippedKnifeSkinUID ~= l_v84_0.UID then
                            v94 = v19.Data.EquippedGunSkinUID ~= l_v84_0.UID;
                        end;
                        v93.Active = v94;
                        v93.BGColor = Color3.fromRGB(86, 227, 61);
                        v94 = {
                            Name = "Inspect", 
                            Active = true, 
                            BGColor = Color3.fromRGB(219, 221, 227)
                        };
                        local v95 = {
                            Name = "Delete", 
                            Active = not l_v84_0.Undeletable, 
                            BGColor = Color3.fromRGB(254, 60, 69), 
                            Delete = true, 
                            ItemName = v88.NiceName, 
                            ItemUID = l_v84_0.UID
                        };
                        v6(v92, 1, v93, v94, v95);
                        v93 = v25.Dev_ItemSelectionCallback;
                        if v93 then
                            table.insert(v92, 1, {
                                Name = "Select", 
                                Active = true, 
                                BGColor = Color3.fromRGB(255, 0, 255)
                            });
                        end;
                        v13:Dropdown(Vector2.new(v90, v91), v92, function(v96) --[[ Line: 278 ]]
                            -- upvalues: v19 (ref), l_v84_0 (ref), v25 (ref), v14 (ref), v13 (ref), v93 (copy)
                            if v96 == "Equip" then
                                if v19.Data.EquippedKnifeSkinUID == l_v84_0.UID or v19.Data.EquippedGunSkinUID == l_v84_0.UID then
                                    return;
                                else
                                    v25:AttemptEquipSkin(l_v84_0);
                                    return;
                                end;
                            elseif v96 == "Inspect" then
                                if v14.CurrentMatch and v14.CurrentMatch.Arena then
                                    return;
                                else
                                    v13:InspectSkin(l_v84_0);
                                    return;
                                end;
                            else
                                if v96 == "Select" then
                                    v93(l_v84_0.UID);
                                    v25.Dev_ItemSelectionCallback = nil;
                                end;
                                return;
                            end;
                        end);
                        return;
                    end;
                else
                    v38(v89, l_v84_0.UID);
                    return;
                end;
            end;
        end);
        return v89;
    else
        if v84.CATEGORY == "Case" then
            local l_v84_1 = v84;
            local v98 = v18[l_v84_1.CaseType];
            local v99 = nil;
            do
                local l_l_v84_1_0, l_v99_0 = l_v84_1, v99;
                l_v99_0 = v13:CreateUIItemButton("Case", l_l_v84_1_0, v85, function(v102, v103) --[[ Line: 153 ]]
                    -- upvalues: v13 (ref), l_l_v84_1_0 (ref), v19 (ref), v25 (ref), v39 (ref), l_v99_0 (ref), v40 (ref), v45 (ref), v98 (copy), v38 (ref)
                    if v13.ModalsOpenCnt > 0 then
                        return;
                    else
                        l_l_v84_1_0 = v19:GetItemByUID(l_l_v84_1_0.UID) or l_l_v84_1_0;
                        if v25.Mode == "Default" then
                            if v39 == l_v99_0 and os.clock() - v40 < 0.5 then
                                v45(l_l_v84_1_0);
                                return;
                            else
                                v39 = l_v99_0;
                                v40 = os.clock();
                                local v104 = {
                                    {
                                        Name = "Open", 
                                        Active = true, 
                                        BGColor = Color3.fromRGB(86, 227, 61)
                                    }, 
                                    {
                                        Name = "Inspect", 
                                        Active = true, 
                                        BGColor = Color3.fromRGB(219, 221, 227)
                                    }, 
                                    {
                                        Name = "Delete", 
                                        Active = not l_l_v84_1_0.Undeletable, 
                                        BGColor = Color3.fromRGB(254, 60, 69), 
                                        Delete = true, 
                                        ItemName = v98.NiceName, 
                                        ItemUID = l_l_v84_1_0.UID
                                    }
                                };
                                local l_Dev_ItemSelectionCallback_1 = v25.Dev_ItemSelectionCallback;
                                if l_Dev_ItemSelectionCallback_1 then
                                    table.insert(v104, 1, {
                                        Name = "Select", 
                                        Active = true, 
                                        BGColor = Color3.fromRGB(255, 0, 255)
                                    });
                                end;
                                v13:Dropdown(Vector2.new(v102, v103), v104, function(v106) --[[ Line: 203 ]]
                                    -- upvalues: v45 (ref), l_l_v84_1_0 (ref), v25 (ref), v13 (ref), l_Dev_ItemSelectionCallback_1 (copy)
                                    if v106 == "Open" then
                                        v45(l_l_v84_1_0);
                                        return;
                                    elseif v106 == "Inspect" then
                                        v25.CurrentCaseUIDViewing = l_l_v84_1_0.UID;
                                        v13.MenuUI.Inventory.Bottom.Items.Visible = false;
                                        v13:ViewCase(v13.MenuUI.Inventory.Bottom.ViewCase, l_l_v84_1_0.CaseType);
                                        return;
                                    else
                                        if v106 == "Select" then
                                            l_Dev_ItemSelectionCallback_1(l_l_v84_1_0.UID);
                                            v25.Dev_ItemSelectionCallback = nil;
                                        end;
                                        return;
                                    end;
                                end);
                                return;
                            end;
                        else
                            v38(l_v99_0, l_l_v84_1_0.UID);
                            return;
                        end;
                    end;
                end);
                v86 = l_v99_0;
            end;
        end;
        return v86;
    end;
end;
local function _(v108) --[[ Line: 341 ]] --[[ Name: createUIItemBtnForOtherPlayerInventory ]]
    -- upvalues: v13 (copy), v25 (copy)
    local v109 = nil;
    v109 = v13:CreateUIItemButton(v108.CATEGORY, v108, false, v108.CATEGORY == "Skin" and function(v110, v111) --[[ Line: 343 ]]
        -- upvalues: v13 (ref), v25 (ref), v108 (copy)
        if v13.ModalsOpenCnt > 0 then
            return;
        else
            local v112 = if v25.Mod_ShowUIDs then {
                Name = "Copy UID", 
                Active = true, 
                BGColor = Color3.fromRGB(78, 164, 255)
            } else nil;
            v13:Dropdown(Vector2.new(v110, v111), {
                {
                    Name = "Inspect", 
                    Active = true, 
                    BGColor = Color3.fromRGB(219, 221, 227)
                }, 
                v112
            }, function(v113) --[[ Line: 364 ]]
                -- upvalues: v13 (ref), v108 (ref)
                if v113 == "Copy UID" then
                    v13:Modal("COPY", {
                        Description = v108.UID
                    });
                    return;
                else
                    v13:InspectSkin(v108);
                    v13.MenuUI.Inventory.Visible = false;
                    v13.MenuUI.OtherPlayerInventory.Visible = true;
                    return;
                end;
            end);
            return;
        end;
    end or nil);
    v109.Equipped.Visible = false;
    return v109;
end;
v25.NextPage = function(v115) --[[ Line: 384 ]] --[[ Name: NextPage ]]
    -- upvalues: v13 (copy), v16 (copy), v19 (copy), v25 (copy), v39 (ref), v40 (ref), v14 (copy), v38 (copy), v18 (copy), v45 (copy)
    if v115.LoadingPage or v115.InventoryPages.LastPageReached then
        return;
    else
        v115.LoadingPage = true;
        local l_ContentsHolder_0 = v13.MenuUI.Inventory.Bottom.Items.ContentsHolder;
        local v117 = v115.InventoryPages.CurrentPage * v115.InventoryPages.ItemsPerPage;
        local l_CurrentPage_0 = v115.InventoryPages:GetCurrentPage(v13.ItemSorterOptions[v13.ItemVariables.ItemSorting], v13.ItemVariables.ItemFilter, v13.ItemVariables.ItemSearchQuery);
        for v119, v120 in pairs(l_CurrentPage_0) do
            if not l_ContentsHolder_0.Contents:FindFirstChild(v120.UID) then
                local v121 = nil;
                if v120.CATEGORY == "Skin" then
                    local l_v120_0 = v120;
                    local v123 = v16.Skins[l_v120_0.Skin];
                    local v124 = nil;
                    do
                        local l_l_v120_0_0, l_v124_0 = l_v120_0, v124;
                        l_v124_0 = v13:CreateUIItemButton("Skin", l_l_v120_0_0, nil, function(v127, v128) --[[ Line: 228 ]]
                            -- upvalues: v13 (ref), l_l_v120_0_0 (ref), v19 (ref), v25 (ref), v39 (ref), l_v124_0 (ref), v40 (ref), v123 (copy), v14 (ref), v38 (ref)
                            if v13.ModalsOpenCnt > 0 then
                                return;
                            else
                                l_l_v120_0_0 = v19:GetItemByUID(l_l_v120_0_0.UID) or l_l_v120_0_0;
                                if v25.Mode == "Default" then
                                    if v39 == l_v124_0 and os.clock() - v40 < 0.5 and v19.Data.EquippedKnifeSkinUID ~= l_l_v120_0_0.UID and v19.Data.EquippedGunSkinUID ~= l_l_v120_0_0.UID then
                                        v25:AttemptEquipSkin(l_l_v120_0_0);
                                        return;
                                    else
                                        v39 = l_v124_0;
                                        v40 = os.clock();
                                        local v129 = {};
                                        local v130 = {
                                            Name = "Equip"
                                        };
                                        local v131 = false;
                                        if v19.Data.EquippedKnifeSkinUID ~= l_l_v120_0_0.UID then
                                            v131 = v19.Data.EquippedGunSkinUID ~= l_l_v120_0_0.UID;
                                        end;
                                        v130.Active = v131;
                                        v130.BGColor = Color3.fromRGB(86, 227, 61);
                                        v131 = {
                                            Name = "Inspect", 
                                            Active = true, 
                                            BGColor = Color3.fromRGB(219, 221, 227)
                                        };
                                        local v132 = {
                                            Name = "Delete", 
                                            Active = not l_l_v120_0_0.Undeletable, 
                                            BGColor = Color3.fromRGB(254, 60, 69), 
                                            Delete = true, 
                                            ItemName = v123.NiceName, 
                                            ItemUID = l_l_v120_0_0.UID
                                        };
                                        v6(v129, 1, v130, v131, v132);
                                        v130 = v25.Dev_ItemSelectionCallback;
                                        if v130 then
                                            table.insert(v129, 1, {
                                                Name = "Select", 
                                                Active = true, 
                                                BGColor = Color3.fromRGB(255, 0, 255)
                                            });
                                        end;
                                        v13:Dropdown(Vector2.new(v127, v128), v129, function(v133) --[[ Line: 278 ]]
                                            -- upvalues: v19 (ref), l_l_v120_0_0 (ref), v25 (ref), v14 (ref), v13 (ref), v130 (copy)
                                            if v133 == "Equip" then
                                                if v19.Data.EquippedKnifeSkinUID == l_l_v120_0_0.UID or v19.Data.EquippedGunSkinUID == l_l_v120_0_0.UID then
                                                    return;
                                                else
                                                    v25:AttemptEquipSkin(l_l_v120_0_0);
                                                    return;
                                                end;
                                            elseif v133 == "Inspect" then
                                                if v14.CurrentMatch and v14.CurrentMatch.Arena then
                                                    return;
                                                else
                                                    v13:InspectSkin(l_l_v120_0_0);
                                                    return;
                                                end;
                                            else
                                                if v133 == "Select" then
                                                    v130(l_l_v120_0_0.UID);
                                                    v25.Dev_ItemSelectionCallback = nil;
                                                end;
                                                return;
                                            end;
                                        end);
                                        return;
                                    end;
                                else
                                    v38(l_v124_0, l_l_v120_0_0.UID);
                                    return;
                                end;
                            end;
                        end);
                        v121 = l_v124_0;
                    end;
                elseif v120.CATEGORY == "Case" then
                    local l_v120_1 = v120;
                    local v135 = v18[l_v120_1.CaseType];
                    local v136 = nil;
                    do
                        local l_l_v120_1_0, l_v136_0 = l_v120_1, v136;
                        l_v136_0 = v13:CreateUIItemButton("Case", l_l_v120_1_0, nil, function(v139, v140) --[[ Line: 153 ]]
                            -- upvalues: v13 (ref), l_l_v120_1_0 (ref), v19 (ref), v25 (ref), v39 (ref), l_v136_0 (ref), v40 (ref), v45 (ref), v135 (copy), v38 (ref)
                            if v13.ModalsOpenCnt > 0 then
                                return;
                            else
                                l_l_v120_1_0 = v19:GetItemByUID(l_l_v120_1_0.UID) or l_l_v120_1_0;
                                if v25.Mode == "Default" then
                                    if v39 == l_v136_0 and os.clock() - v40 < 0.5 then
                                        v45(l_l_v120_1_0);
                                        return;
                                    else
                                        v39 = l_v136_0;
                                        v40 = os.clock();
                                        local v141 = {
                                            {
                                                Name = "Open", 
                                                Active = true, 
                                                BGColor = Color3.fromRGB(86, 227, 61)
                                            }, 
                                            {
                                                Name = "Inspect", 
                                                Active = true, 
                                                BGColor = Color3.fromRGB(219, 221, 227)
                                            }, 
                                            {
                                                Name = "Delete", 
                                                Active = not l_l_v120_1_0.Undeletable, 
                                                BGColor = Color3.fromRGB(254, 60, 69), 
                                                Delete = true, 
                                                ItemName = v135.NiceName, 
                                                ItemUID = l_l_v120_1_0.UID
                                            }
                                        };
                                        local l_Dev_ItemSelectionCallback_2 = v25.Dev_ItemSelectionCallback;
                                        if l_Dev_ItemSelectionCallback_2 then
                                            table.insert(v141, 1, {
                                                Name = "Select", 
                                                Active = true, 
                                                BGColor = Color3.fromRGB(255, 0, 255)
                                            });
                                        end;
                                        v13:Dropdown(Vector2.new(v139, v140), v141, function(v143) --[[ Line: 203 ]]
                                            -- upvalues: v45 (ref), l_l_v120_1_0 (ref), v25 (ref), v13 (ref), l_Dev_ItemSelectionCallback_2 (copy)
                                            if v143 == "Open" then
                                                v45(l_l_v120_1_0);
                                                return;
                                            elseif v143 == "Inspect" then
                                                v25.CurrentCaseUIDViewing = l_l_v120_1_0.UID;
                                                v13.MenuUI.Inventory.Bottom.Items.Visible = false;
                                                v13:ViewCase(v13.MenuUI.Inventory.Bottom.ViewCase, l_l_v120_1_0.CaseType);
                                                return;
                                            else
                                                if v143 == "Select" then
                                                    l_Dev_ItemSelectionCallback_2(l_l_v120_1_0.UID);
                                                    v25.Dev_ItemSelectionCallback = nil;
                                                end;
                                                return;
                                            end;
                                        end);
                                        return;
                                    end;
                                else
                                    v38(l_v136_0, l_l_v120_1_0.UID);
                                    return;
                                end;
                            end;
                        end);
                        v121 = l_v136_0;
                    end;
                end;
                local l_v121_0 = v121;
                l_v121_0.LayoutOrder = v117 + v119;
                l_v121_0.Parent = l_ContentsHolder_0.Contents;
            end;
        end;
        v115.LoadingPage = false;
        return;
    end;
end;
v25.NextPage_OtherPlayerInventory = function(v145) --[[ Line: 409 ]] --[[ Name: NextPage_OtherPlayerInventory ]]
    -- upvalues: v13 (copy), v25 (copy)
    if v145.LoadingPage_OtherPlayerInventory or v145.OtherPlayerInventoryPages.LastPageReached then
        return;
    else
        v145.LoadingPage_OtherPlayerInventory = true;
        local l_Contents_0 = v13.MenuUI.OtherPlayerInventory.Bottom.Items.Contents;
        local v147 = v145.OtherPlayerInventoryPages.CurrentPage * v145.OtherPlayerInventoryPages.ItemsPerPage;
        local l_CurrentPage_1 = v145.OtherPlayerInventoryPages:GetCurrentPage(v13.ItemSorterOptions[v13.ItemVariables.ItemSorting], v13.ItemVariables.ItemFilter, v13.ItemVariables.ItemSearchQuery);
        for v149, v150 in pairs(l_CurrentPage_1) do
            if not l_Contents_0:FindFirstChild(v150.UID) then
                local v151 = nil;
                v151 = v13:CreateUIItemButton(v150.CATEGORY, v150, false, v150.CATEGORY == "Skin" and function(v152, v153) --[[ Line: 343 ]]
                    -- upvalues: v13 (ref), v25 (ref), v150 (copy)
                    if v13.ModalsOpenCnt > 0 then
                        return;
                    else
                        local v154 = if v25.Mod_ShowUIDs then {
                            Name = "Copy UID", 
                            Active = true, 
                            BGColor = Color3.fromRGB(78, 164, 255)
                        } else nil;
                        v13:Dropdown(Vector2.new(v152, v153), {
                            {
                                Name = "Inspect", 
                                Active = true, 
                                BGColor = Color3.fromRGB(219, 221, 227)
                            }, 
                            v154
                        }, function(v155) --[[ Line: 364 ]]
                            -- upvalues: v13 (ref), v150 (ref)
                            if v155 == "Copy UID" then
                                v13:Modal("COPY", {
                                    Description = v150.UID
                                });
                                return;
                            else
                                v13:InspectSkin(v150);
                                v13.MenuUI.Inventory.Visible = false;
                                v13.MenuUI.OtherPlayerInventory.Visible = true;
                                return;
                            end;
                        end);
                        return;
                    end;
                end or nil);
                v151.Equipped.Visible = false;
                local l_v151_0 = v151;
                l_v151_0.LayoutOrder = v147 + v149;
                l_v151_0.Parent = l_Contents_0;
            end;
        end;
        v145.LoadingPage_OtherPlayerInventory = false;
        return;
    end;
end;
v25.FilterAndSortUpdate = function(v157) --[[ Line: 434 ]] --[[ Name: FilterAndSortUpdate ]]
    -- upvalues: v13 (copy), v16 (copy), v19 (copy), v25 (copy), v39 (ref), v40 (ref), v14 (copy), v38 (copy), v18 (copy), v45 (copy)
    local l_Contents_1 = v13.MenuUI.Inventory.Bottom.Items.ContentsHolder.Contents;
    v157.InventoryPages:Reset();
    local l_CurrentPage_2 = v157.InventoryPages:GetCurrentPage(v13.ItemSorterOptions[v13.ItemVariables.ItemSorting], v13.ItemVariables.ItemFilter, v13.ItemVariables.ItemSearchQuery);
    local v160 = {};
    for v161, v162 in pairs(l_CurrentPage_2) do
        local l_l_Contents_1_FirstChild_0 = l_Contents_1:FindFirstChild(v162.UID);
        if not l_l_Contents_1_FirstChild_0 then
            local v164 = nil;
            if v162.CATEGORY == "Skin" then
                local l_v162_0 = v162;
                local v166 = v16.Skins[l_v162_0.Skin];
                local v167 = nil;
                do
                    local l_l_v162_0_0, l_v167_0 = l_v162_0, v167;
                    l_v167_0 = v13:CreateUIItemButton("Skin", l_l_v162_0_0, false, function(v170, v171) --[[ Line: 228 ]]
                        -- upvalues: v13 (ref), l_l_v162_0_0 (ref), v19 (ref), v25 (ref), v39 (ref), l_v167_0 (ref), v40 (ref), v166 (copy), v14 (ref), v38 (ref)
                        if v13.ModalsOpenCnt > 0 then
                            return;
                        else
                            l_l_v162_0_0 = v19:GetItemByUID(l_l_v162_0_0.UID) or l_l_v162_0_0;
                            if v25.Mode == "Default" then
                                if v39 == l_v167_0 and os.clock() - v40 < 0.5 and v19.Data.EquippedKnifeSkinUID ~= l_l_v162_0_0.UID and v19.Data.EquippedGunSkinUID ~= l_l_v162_0_0.UID then
                                    v25:AttemptEquipSkin(l_l_v162_0_0);
                                    return;
                                else
                                    v39 = l_v167_0;
                                    v40 = os.clock();
                                    local v172 = {};
                                    local v173 = {
                                        Name = "Equip"
                                    };
                                    local v174 = false;
                                    if v19.Data.EquippedKnifeSkinUID ~= l_l_v162_0_0.UID then
                                        v174 = v19.Data.EquippedGunSkinUID ~= l_l_v162_0_0.UID;
                                    end;
                                    v173.Active = v174;
                                    v173.BGColor = Color3.fromRGB(86, 227, 61);
                                    v174 = {
                                        Name = "Inspect", 
                                        Active = true, 
                                        BGColor = Color3.fromRGB(219, 221, 227)
                                    };
                                    local v175 = {
                                        Name = "Delete", 
                                        Active = not l_l_v162_0_0.Undeletable, 
                                        BGColor = Color3.fromRGB(254, 60, 69), 
                                        Delete = true, 
                                        ItemName = v166.NiceName, 
                                        ItemUID = l_l_v162_0_0.UID
                                    };
                                    v6(v172, 1, v173, v174, v175);
                                    v173 = v25.Dev_ItemSelectionCallback;
                                    if v173 then
                                        table.insert(v172, 1, {
                                            Name = "Select", 
                                            Active = true, 
                                            BGColor = Color3.fromRGB(255, 0, 255)
                                        });
                                    end;
                                    v13:Dropdown(Vector2.new(v170, v171), v172, function(v176) --[[ Line: 278 ]]
                                        -- upvalues: v19 (ref), l_l_v162_0_0 (ref), v25 (ref), v14 (ref), v13 (ref), v173 (copy)
                                        if v176 == "Equip" then
                                            if v19.Data.EquippedKnifeSkinUID == l_l_v162_0_0.UID or v19.Data.EquippedGunSkinUID == l_l_v162_0_0.UID then
                                                return;
                                            else
                                                v25:AttemptEquipSkin(l_l_v162_0_0);
                                                return;
                                            end;
                                        elseif v176 == "Inspect" then
                                            if v14.CurrentMatch and v14.CurrentMatch.Arena then
                                                return;
                                            else
                                                v13:InspectSkin(l_l_v162_0_0);
                                                return;
                                            end;
                                        else
                                            if v176 == "Select" then
                                                v173(l_l_v162_0_0.UID);
                                                v25.Dev_ItemSelectionCallback = nil;
                                            end;
                                            return;
                                        end;
                                    end);
                                    return;
                                end;
                            else
                                v38(l_v167_0, l_l_v162_0_0.UID);
                                return;
                            end;
                        end;
                    end);
                    v164 = l_v167_0;
                end;
            elseif v162.CATEGORY == "Case" then
                local l_v162_1 = v162;
                local v178 = v18[l_v162_1.CaseType];
                local v179 = nil;
                do
                    local l_l_v162_1_0, l_v179_0 = l_v162_1, v179;
                    l_v179_0 = v13:CreateUIItemButton("Case", l_l_v162_1_0, false, function(v182, v183) --[[ Line: 153 ]]
                        -- upvalues: v13 (ref), l_l_v162_1_0 (ref), v19 (ref), v25 (ref), v39 (ref), l_v179_0 (ref), v40 (ref), v45 (ref), v178 (copy), v38 (ref)
                        if v13.ModalsOpenCnt > 0 then
                            return;
                        else
                            l_l_v162_1_0 = v19:GetItemByUID(l_l_v162_1_0.UID) or l_l_v162_1_0;
                            if v25.Mode == "Default" then
                                if v39 == l_v179_0 and os.clock() - v40 < 0.5 then
                                    v45(l_l_v162_1_0);
                                    return;
                                else
                                    v39 = l_v179_0;
                                    v40 = os.clock();
                                    local v184 = {
                                        {
                                            Name = "Open", 
                                            Active = true, 
                                            BGColor = Color3.fromRGB(86, 227, 61)
                                        }, 
                                        {
                                            Name = "Inspect", 
                                            Active = true, 
                                            BGColor = Color3.fromRGB(219, 221, 227)
                                        }, 
                                        {
                                            Name = "Delete", 
                                            Active = not l_l_v162_1_0.Undeletable, 
                                            BGColor = Color3.fromRGB(254, 60, 69), 
                                            Delete = true, 
                                            ItemName = v178.NiceName, 
                                            ItemUID = l_l_v162_1_0.UID
                                        }
                                    };
                                    local l_Dev_ItemSelectionCallback_3 = v25.Dev_ItemSelectionCallback;
                                    if l_Dev_ItemSelectionCallback_3 then
                                        table.insert(v184, 1, {
                                            Name = "Select", 
                                            Active = true, 
                                            BGColor = Color3.fromRGB(255, 0, 255)
                                        });
                                    end;
                                    v13:Dropdown(Vector2.new(v182, v183), v184, function(v186) --[[ Line: 203 ]]
                                        -- upvalues: v45 (ref), l_l_v162_1_0 (ref), v25 (ref), v13 (ref), l_Dev_ItemSelectionCallback_3 (copy)
                                        if v186 == "Open" then
                                            v45(l_l_v162_1_0);
                                            return;
                                        elseif v186 == "Inspect" then
                                            v25.CurrentCaseUIDViewing = l_l_v162_1_0.UID;
                                            v13.MenuUI.Inventory.Bottom.Items.Visible = false;
                                            v13:ViewCase(v13.MenuUI.Inventory.Bottom.ViewCase, l_l_v162_1_0.CaseType);
                                            return;
                                        else
                                            if v186 == "Select" then
                                                l_Dev_ItemSelectionCallback_3(l_l_v162_1_0.UID);
                                                v25.Dev_ItemSelectionCallback = nil;
                                            end;
                                            return;
                                        end;
                                    end);
                                    return;
                                end;
                            else
                                v38(l_v179_0, l_l_v162_1_0.UID);
                                return;
                            end;
                        end;
                    end);
                    v164 = l_v179_0;
                end;
            end;
            l_l_Contents_1_FirstChild_0 = v164;
            l_l_Contents_1_FirstChild_0.Parent = l_Contents_1;
        end;
        table.insert(v160, l_l_Contents_1_FirstChild_0);
        l_l_Contents_1_FirstChild_0.LayoutOrder = v161;
    end;
    for _, v188 in pairs(l_Contents_1:GetChildren()) do
        if v188:IsA("GuiButton") and not table.find(v160, v188) then
            v188:Destroy();
        end;
    end;
end;
v25.FilterAndSortUpdate_OtherPlayerInventory = function(v189) --[[ Line: 463 ]] --[[ Name: FilterAndSortUpdate_OtherPlayerInventory ]]
    -- upvalues: v13 (copy), v25 (copy)
    local l_Contents_2 = v13.MenuUI.OtherPlayerInventory.Bottom.Items.Contents;
    v189.OtherPlayerInventoryPages:Reset();
    local l_CurrentPage_3 = v189.OtherPlayerInventoryPages:GetCurrentPage(v13.ItemSorterOptions[v13.ItemVariables.ItemSorting], v13.ItemVariables.ItemFilter, v13.ItemVariables.ItemSearchQuery);
    local v192 = {};
    for v193, v194 in pairs(l_CurrentPage_3) do
        local l_l_Contents_2_FirstChild_0 = l_Contents_2:FindFirstChild(v194.UID);
        if not l_l_Contents_2_FirstChild_0 then
            local v196 = nil;
            v196 = v13:CreateUIItemButton(v194.CATEGORY, v194, false, v194.CATEGORY == "Skin" and function(v197, v198) --[[ Line: 343 ]]
                -- upvalues: v13 (ref), v25 (ref), v194 (copy)
                if v13.ModalsOpenCnt > 0 then
                    return;
                else
                    local v199 = if v25.Mod_ShowUIDs then {
                        Name = "Copy UID", 
                        Active = true, 
                        BGColor = Color3.fromRGB(78, 164, 255)
                    } else nil;
                    v13:Dropdown(Vector2.new(v197, v198), {
                        {
                            Name = "Inspect", 
                            Active = true, 
                            BGColor = Color3.fromRGB(219, 221, 227)
                        }, 
                        v199
                    }, function(v200) --[[ Line: 364 ]]
                        -- upvalues: v13 (ref), v194 (ref)
                        if v200 == "Copy UID" then
                            v13:Modal("COPY", {
                                Description = v194.UID
                            });
                            return;
                        else
                            v13:InspectSkin(v194);
                            v13.MenuUI.Inventory.Visible = false;
                            v13.MenuUI.OtherPlayerInventory.Visible = true;
                            return;
                        end;
                    end);
                    return;
                end;
            end or nil);
            v196.Equipped.Visible = false;
            l_l_Contents_2_FirstChild_0 = v196;
            l_l_Contents_2_FirstChild_0.Parent = l_Contents_2;
        end;
        table.insert(v192, l_l_Contents_2_FirstChild_0);
        l_l_Contents_2_FirstChild_0.LayoutOrder = v193;
    end;
    for _, v202 in pairs(l_Contents_2:GetChildren()) do
        if v202:IsA("GuiButton") and not table.find(v192, v202) then
            v202:Destroy();
        end;
    end;
end;
local function v214(v203) --[[ Line: 492 ]] --[[ Name: TabChanged_TradeTab ]]
    -- upvalues: v13 (copy), l_Players_0 (copy), l_LocalPlayer_0 (copy), v23 (copy), v25 (copy)
    for _, v205 in pairs(v13.MenuUI.Inventory.Bottom.Trade.Contents:GetChildren()) do
        if v205:IsA("Frame") and v205.Name ~= "Divider" then
            v205:Destroy();
        end;
    end;
    if not v203 then
        return;
    else
        local v206 = {};
        for _, v208 in pairs(l_Players_0:GetPlayers()) do
            if v208 ~= l_LocalPlayer_0 then
                table.insert(v206, v208);
            end;
        end;
        table.sort(v206, function(v209, v210) --[[ Line: 512 ]]
            return v209.Name < v210.Name;
        end);
        for v211, v212 in pairs(v206) do
            local v213 = v13:AddPlayerToTradingList(v212);
            v213.LayoutOrder = v211;
            if v213.Buttons.Request.Visible then
                v13:InitializeButton(v213.Buttons.Request, function() --[[ Line: 522 ]]
                    -- upvalues: v23 (ref), v212 (copy)
                    v23.SendTradeRequest(v212, false);
                end, true, 1.08);
            end;
            if v213.Buttons.Items.Visible then
                v13:InitializeButton(v213.Buttons.Items, function() --[[ Line: 527 ]]
                    -- upvalues: v25 (ref), v212 (copy)
                    v25:ViewOtherPlayerInventory(v212);
                end, true, 1.08);
            end;
        end;
        return;
    end;
end;
local v215 = 0;
v25.ViewOtherInventory = function(v216, v217) --[[ Line: 536 ]] --[[ Name: ViewOtherInventory ]]
    -- upvalues: v13 (copy), v19 (copy)
    v13:CloseAllTabs();
    for _, v219 in pairs(v13.MenuUI.OtherPlayerInventory.Bottom.Items.Contents:GetChildren()) do
        if v219:IsA("TextButton") then
            v219:Destroy();
        end;
    end;
    v13.MenuUI.OtherPlayerInventory.Visible = true;
    table.clear(v19.Cache.OtherPlayerInventory);
    for v220, v221 in pairs(v217) do
        v19.Cache.OtherPlayerInventory[v220] = v221;
    end;
    v216:FilterAndSortUpdate_OtherPlayerInventory();
end;
v25.ViewOtherPlayerInventory = function(v222, v223) --[[ Line: 554 ]] --[[ Name: ViewOtherPlayerInventory ]]
    -- upvalues: v13 (copy), l_ReplicatedStorage_0 (copy), v19 (copy)
    local l_Top_0 = v13.MenuUI.OtherPlayerInventory.Top;
    l_Top_0.DisplayName.Text = v223.DisplayName .. (v223.HasVerifiedBadge and utf8.char(57344) or "");
    l_Top_0.Username.Text = "@" .. v223.Name;
    l_Top_0.PlayerIcon.Image = ("rbxthumb://type=AvatarHeadShot&id=%*&w=60&h=60"):format(v223.CharacterAppearanceId);
    local v225, v226 = l_ReplicatedStorage_0.Remotes.PlayerData.GetPlrItems:InvokeServer(v223);
    if not v225 then
        table.clear(v19.Cache.OtherPlayerInventory);
        v13.MenuUI.OtherPlayerInventory.Visible = false;
        v13:ErrorText(v226 or "Unknown error.");
        return;
    else
        v222:ViewOtherInventory(v225);
        return;
    end;
end;
local v227 = v20.new();
v25.NewInventoryMode = function(v228, v229) --[[ Line: 577 ]] --[[ Name: NewInventoryMode ]]
    -- upvalues: v227 (copy), v13 (copy), v25 (copy), v215 (ref), v19 (copy), l_TweenService_0 (copy), l_RunService_0 (copy)
    v227:CleanUp();
    local l_Items_0 = v13.MenuUI.Inventory.Bottom.Items;
    v25.Mode = v229 or v25.Mode == "Default" and "Deleting" or "Default";
    v215 = v215 + 1;
    local l_v215_0 = v215;
    for _, v233 in pairs(v25.ItemUIDsSelectedForTrash) do
        local l_FirstChild_1 = l_Items_0.ContentsHolder.Contents:FindFirstChild(v233);
        if l_FirstChild_1 then
            l_FirstChild_1.Delete_Selected.Visible = false;
        end;
    end;
    table.clear(v25.ItemUIDsSelectedForTrash);
    l_Items_0.DeleteSelected.Visible = false;
    if v25.Mode == "Deleting" then
        local v235 = true;
        local v236 = {};
        for _, v238 in pairs(l_Items_0.ContentsHolder.Contents:GetChildren()) do
            if v238:IsA("TextButton") then
                local l_v19_ItemByUID_2 = v19:GetItemByUID(v238.Name);
                if l_v19_ItemByUID_2 and not l_v19_ItemByUID_2.Undeletable then
                    table.insert(v236, v238);
                end;
            end;
        end;
        if #v236 >= 100 then
            v235 = false;
        end;
        local function _(v240, v241) --[[ Line: 619 ]] --[[ Name: setBtnAppearanceForDeleteModeWasSelected ]]
            -- upvalues: v228 (copy)
            if table.find(v228.ItemUIDsSelectedForTrash, v241) then
                v240.Delete.Visible = false;
                v240.Delete_Selected.Visible = true;
                return;
            else
                v240.Delete.Visible = true;
                v240.Delete_Selected.Visible = false;
                return;
            end;
        end;
        if v235 then
            table.sort(v236, function(v243, v244) --[[ Line: 630 ]]
                return v243.LayoutOrder < v244.LayoutOrder;
            end);
            local function _(v245, v246) --[[ Line: 634 ]] --[[ Name: attemptToFindDestroyedBtnReplacement ]]
                -- upvalues: l_Items_0 (copy), v236 (copy), v228 (copy)
                local l_FirstChild_2 = l_Items_0.ContentsHolder.Contents:FindFirstChild(v245.Name);
                if l_FirstChild_2 then
                    v236[v246] = l_FirstChild_2;
                    local l_Name_0 = l_FirstChild_2.Name;
                    if table.find(v228.ItemUIDsSelectedForTrash, l_Name_0) then
                        l_FirstChild_2.Delete.Visible = false;
                        l_FirstChild_2.Delete_Selected.Visible = true;
                        return l_FirstChild_2;
                    else
                        l_FirstChild_2.Delete.Visible = true;
                        l_FirstChild_2.Delete_Selected.Visible = false;
                        return l_FirstChild_2;
                    end;
                else
                    return nil;
                end;
            end;
            for v250, v251 in pairs(v236) do
                if not v251.Visible then
                    --[[ close >= 12 ]]
                else
                    if not v251.Parent then
                        local l_FirstChild_3 = l_Items_0.ContentsHolder.Contents:FindFirstChild(v251.Name);
                        local v253;
                        if l_FirstChild_3 then
                            v236[v250] = l_FirstChild_3;
                            local l_Name_1 = l_FirstChild_3.Name;
                            if table.find(v228.ItemUIDsSelectedForTrash, l_Name_1) then
                                l_FirstChild_3.Delete.Visible = false;
                                l_FirstChild_3.Delete_Selected.Visible = true;
                            else
                                l_FirstChild_3.Delete.Visible = true;
                                l_FirstChild_3.Delete_Selected.Visible = false;
                            end;
                            v253 = l_FirstChild_3;
                        else
                            v253 = nil;
                        end;
                        if v253 then
                            v251 = v253;
                        else
                            --[[ close >= 12 ]]
                            continue;
                        end;
                    end;
                    l_TweenService_0:Create(v251.Delete, TweenInfo.new(1.0E-6, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        ImageTransparency = 0.75
                    }):Play();
                    v251.Delete.Visible = true;
                    do
                        local l_v251_0 = v251;
                        if l_v251_0.Visible then
                            task.delay((v250 - 1) * 0.05, function() --[[ Line: 667 ]]
                                -- upvalues: l_v215_0 (copy), v215 (ref), l_v251_0 (ref), l_TweenService_0 (ref)
                                if l_v215_0 ~= v215 or not l_v251_0.Parent then
                                    return;
                                else
                                    l_TweenService_0:Create(l_v251_0.Delete, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                        ImageTransparency = 0.55
                                    }):Play();
                                    task.wait(0.4);
                                    if l_v215_0 ~= v215 or not l_v251_0.Parent then
                                        return;
                                    else
                                        l_TweenService_0:Create(l_v251_0.Delete, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                            ImageTransparency = 0.75
                                        }):Play();
                                        return;
                                    end;
                                end;
                            end);
                        end;
                    end;
                end;
            end;
            task.delay(2, function() --[[ Line: 680 ]]
                -- upvalues: l_v215_0 (copy), v215 (ref), l_RunService_0 (ref), v236 (copy), l_Items_0 (copy), v228 (copy)
                if l_v215_0 ~= v215 then
                    return;
                else
                    local v256 = 0;
                    while l_v215_0 == v215 do
                        v256 = v256 + l_RunService_0.RenderStepped:Wait();
                        if #v236 < 100 then
                            for v257, v258 in pairs(v236) do
                                if v258.Visible then
                                    if not v258.Parent then
                                        local l_FirstChild_4 = l_Items_0.ContentsHolder.Contents:FindFirstChild(v258.Name);
                                        local v260;
                                        if l_FirstChild_4 then
                                            v236[v257] = l_FirstChild_4;
                                            local l_Name_2 = l_FirstChild_4.Name;
                                            if table.find(v228.ItemUIDsSelectedForTrash, l_Name_2) then
                                                l_FirstChild_4.Delete.Visible = false;
                                                l_FirstChild_4.Delete_Selected.Visible = true;
                                            else
                                                l_FirstChild_4.Delete.Visible = true;
                                                l_FirstChild_4.Delete_Selected.Visible = false;
                                            end;
                                            v260 = l_FirstChild_4;
                                        else
                                            v260 = nil;
                                        end;
                                        if v260 then
                                            v258 = v260;
                                        else
                                            continue;
                                        end;
                                    end;
                                    if v258.Delete.Visible then
                                        v258.Delete.ImageTransparency = math.min(0, math.cos(v256 * 3) * 0.2) + 0.75;
                                    end;
                                end;
                            end;
                        else
                            break;
                        end;
                    end;
                    if l_v215_0 == v215 then
                        for _, v263 in pairs(v236) do
                            if v263 and v263.Parent and v263:FindFirstChild("Delete") then
                                v263.Delete.ImageTransparency = 0.75;
                                local l_Name_3 = v263.Name;
                                if table.find(v228.ItemUIDsSelectedForTrash, l_Name_3) then
                                    v263.Delete.Visible = false;
                                    v263.Delete_Selected.Visible = true;
                                else
                                    v263.Delete.Visible = true;
                                    v263.Delete_Selected.Visible = false;
                                end;
                            end;
                        end;
                    end;
                    return;
                end;
            end);
        else
            for _, v266 in pairs(v236) do
                v266.Delete.ImageTransparency = 0.75;
                v266.Delete.Visible = true;
            end;
        end;
        v227:GiveTask(l_Items_0.ContentsHolder.Contents.ChildAdded:Connect(function(v267) --[[ Line: 730 ]]
            -- upvalues: v19 (ref), v228 (copy), v236 (copy)
            if not v267:IsA("TextButton") then
                return;
            else
                local l_v19_ItemByUID_3 = v19:GetItemByUID(v267.Name);
                if not l_v19_ItemByUID_3 or l_v19_ItemByUID_3.Undeletable then
                    return;
                else
                    local l_UID_0 = l_v19_ItemByUID_3.UID;
                    if table.find(v228.ItemUIDsSelectedForTrash, l_UID_0) then
                        v267.Delete.Visible = false;
                        v267.Delete_Selected.Visible = true;
                    else
                        v267.Delete.Visible = true;
                        v267.Delete_Selected.Visible = false;
                    end;
                    for v270, v271 in v236 do
                        if v271.Name == v267.Name then
                            if not v271.Parent then
                                v236[v270] = v267;
                            end;
                            return;
                        end;
                    end;
                    table.insert(v236, v267);
                    return;
                end;
            end;
        end));
        return;
    else
        v215 = v215 + 1;
        l_Items_0.DeleteSelected.Visible = false;
        table.clear(v25.ItemUIDsSelectedForTrash);
        for _, v273 in pairs(l_Items_0.ContentsHolder.Contents:GetChildren()) do
            if v273:FindFirstChild("Delete") then
                v273.Delete.Visible = false;
                v273.Delete_Selected.Visible = false;
            end;
        end;
        return;
    end;
end;
v25.Init = function() --[[ Line: 775 ]] --[[ Name: Init ]]
    -- upvalues: v25 (copy), v21 (copy), v19 (copy), v13 (copy), v214 (copy), v24 (copy), v33 (copy), v83 (copy), v45 (copy), v22 (copy), l_ReplicatedStorage_0 (copy), v23 (copy)
    v25.InventoryPages = v21.new(50, v19.Data.Inventory);
    v25.OtherPlayerInventoryPages = v21.new(50, v19.Cache.OtherPlayerInventory, true);
    local _ = v13.MenuUI.Inventory.Bottom.Items;
    local _ = v13.MenuUI.OtherPlayerInventory.Bottom.Items;
    local _ = v13.MenuUI.ItemInputSelection.Bottom.Items;
    local l_ViewCase_0 = v13.MenuUI.Inventory.Bottom.ViewCase;
    local l_Items_4 = v13.MenuUI.Inventory.Bottom.Items;
    local v280 = v13:BindCategories({
        v13.MenuUI.Inventory.Top.Buttons.Items, 
        v13.MenuUI.Inventory.Top.Buttons.Trade, 
        v13.MenuUI.Inventory.Top.Buttons.Upgrade
    }, {
        l_Items_4, 
        v13.MenuUI.Inventory.Bottom.Trade, 
        v13.MenuUI.Inventory.Bottom.Upgrade
    }, function(v279) --[[ Line: 794 ]]
        -- upvalues: l_ViewCase_0 (copy), v214 (ref), v24 (ref)
        l_ViewCase_0.Visible = false;
        v214(v279 == "Trade");
        if v279 == "Upgrade" then
            v24:EnterTradeUpScreen();
            return;
        else
            v24:CleanUp();
            return;
        end;
    end);
    v13:OnTabClosed("Inventory", function() --[[ Line: 806 ]]
        -- upvalues: v25 (ref)
        v25:NewInventoryMode("Default");
    end);
    v19:OnInventoryUpdatedSignal(function(v281, v282) --[[ Line: 810 ]]
        -- upvalues: v13 (ref), l_Items_4 (copy), v25 (ref), v33 (ref), v19 (ref)
        if #v281 ~= 0 then
            v13:InventoryAlertBlip(true);
            for _, v284 in pairs(v281) do
                table.insert(v13.NewItemUIDS, v284.UID);
            end;
        end;
        for _, v286 in pairs(v282) do
            local l_FirstChild_5 = l_Items_4.ContentsHolder.Contents:FindFirstChild(v286);
            if l_FirstChild_5 then
                l_FirstChild_5:Destroy();
            end;
            local v288 = table.find(v13.NewItemUIDS, v286);
            if v288 then
                table.remove(v13.NewItemUIDS, v288);
            end;
        end;
        v25:FilterAndSortUpdate();
        v13.MenuUI.Inventory.Top.Space.Text = v33(v19:GetInventorySpace()) .. " / " .. v33(v19.Data.InventorySpace);
    end);
    v19:OnKeyChangedSignal("InventorySpace", function() --[[ Line: 840 ]]
        -- upvalues: v13 (ref), v33 (ref), v19 (ref)
        v13.MenuUI.Inventory.Top.Space.Text = v33(v19:GetInventorySpace()) .. " / " .. v33(v19.Data.InventorySpace);
    end);
    v19:OnKeyChangedSignal("EquippedGunSkinUID", v83);
    v19:OnKeyChangedSignal("EquippedKnifeSkinUID", v83);
    v13:InitializeButton(v13.MenuUI.Inspect.Buttons._CLOSE_BTN, function() --[[ Line: 846 ]]
        -- upvalues: v13 (ref)
        v13:ExitInspectingSkin(false);
    end, false, 5);
    v13:InitializeButton(v13.MenuUI.OtherPlayerInventory.Top.Close, function() --[[ Line: 850 ]]
        -- upvalues: v13 (ref), v19 (ref)
        v13.MenuUI.OtherPlayerInventory.Visible = false;
        table.clear(v19.Cache.OtherPlayerInventory);
    end, false, 5);
    v13:InitializeButton(v13.MenuUI.TheirStats.Holder.ButtonHolder.Inventory, function() --[[ Line: 856 ]]
        -- upvalues: v13 (ref), v25 (ref)
        if not v13.CurPlayerViewingStats then
            return;
        else
            v25:ViewOtherPlayerInventory(v13.CurPlayerViewingStats);
            v13.MenuUI.TheirStats.Visible = false;
            v13.MenuTabOpen = false;
            v13.CurPlayerViewingStats = nil;
            return;
        end;
    end, false, 5);
    v13:InitializeButton(l_ViewCase_0.LeftSideInfo.Back, function() --[[ Line: 868 ]]
        -- upvalues: l_ViewCase_0 (copy), v25 (ref), l_Items_4 (copy)
        l_ViewCase_0.Visible = false;
        v25.CurrentCaseUIDViewing = nil;
        l_Items_4.Visible = true;
    end, false, 5);
    v13:InitializeButton(l_ViewCase_0.Buttons.Unbox, function() --[[ Line: 874 ]]
        -- upvalues: v25 (ref), v13 (ref), v19 (ref), v45 (ref), v280 (copy)
        if not v25.CurrentCaseUIDViewing then
            v13:Modal("OK", {
                Title = "ERROR", 
                Description = "No case to unbox found."
            });
            return;
        else
            local l_v19_ItemByUID_4 = v19:GetItemByUID(v25.CurrentCaseUIDViewing);
            if l_v19_ItemByUID_4 then
                v45(l_v19_ItemByUID_4);
                v280(1);
                return;
            else
                v13:Modal("OK", {
                    Title = "ERROR", 
                    Description = "No case to unbox found."
                });
                return;
            end;
        end;
    end, false, 5);
    local l_Contents_3 = l_Items_4.ContentsHolder.Contents;
    local l_Contents_4 = v13.MenuUI.OtherPlayerInventory.Bottom.Items.Contents;
    v22(l_Contents_3, function() --[[ Line: 894 ]]
        -- upvalues: v25 (ref)
        v25:NextPage();
    end);
    v22(l_Contents_4, function() --[[ Line: 897 ]]
        -- upvalues: v25 (ref)
        v25:NextPage_OtherPlayerInventory();
    end);
    v13.MenuUI.Inventory.Top.Space.Text = v33(v19:GetInventorySpace()) .. " / " .. v33(v19.Data.InventorySpace);
    local function v292() --[[ Line: 903 ]] --[[ Name: updateEitherInventory ]]
        -- upvalues: v13 (ref), v25 (ref)
        if v13.MenuUI.Inventory.Visible then
            v25:FilterAndSortUpdate();
        end;
        if v13.MenuUI.OtherPlayerInventory.Visible then
            v25:FilterAndSortUpdate_OtherPlayerInventory();
        end;
    end;
    v13.MenuUI.Inventory:GetPropertyChangedSignal("Visible"):Connect(function() --[[ Line: 913 ]]
        -- upvalues: v13 (ref), l_Items_4 (copy), v25 (ref)
        if v13.MenuUI.Inventory.Visible then
            l_Items_4.ContentsHolder.Contents.CanvasPosition = Vector2.new(0, 0);
            v25:FilterAndSortUpdate();
        end;
    end);
    v13:OnItemVariableChanged("ItemFilter", v292);
    v13:OnItemVariableChanged("ItemSorting", v292);
    v13:OnItemVariableChanged("ItemSearchQuery", v292);
    v13:InitializeButton(l_Items_4.Trash, function() --[[ Line: 925 ]]
        -- upvalues: v25 (ref)
        v25:NewInventoryMode();
    end, false, 2);
    v13:InitializeButton(l_Items_4.DeleteSelected, function() --[[ Line: 929 ]]
        -- upvalues: v13 (ref), v25 (ref), l_ReplicatedStorage_0 (ref)
        v13:Modal("CANCEL_DELETE", {
            Title = "DELETE SELECTED?", 
            Description = "Are you sure you want to delete " .. tostring(#v25.ItemUIDsSelectedForTrash) .. " item(s)?"
        }, function(v293) --[[ Line: 933 ]]
            -- upvalues: l_ReplicatedStorage_0 (ref), v25 (ref), v13 (ref)
            if not v293 then
                return;
            else
                task.defer(function() --[[ Line: 938 ]]
                    -- upvalues: l_ReplicatedStorage_0 (ref), v25 (ref), v13 (ref)
                    local v294 = l_ReplicatedStorage_0.Remotes.PlayerData.DeleteItems:InvokeServer(v25.ItemUIDsSelectedForTrash);
                    v13:Modal("OK", {
                        Title = v294 and "SUCCESS" or "FAILED", 
                        Description = v294 and tostring(#v25.ItemUIDsSelectedForTrash) .. " items were removed from your inventory." or "Failed to 1 or more items."
                    });
                    if v294 then
                        v25:NewInventoryMode("Default");
                    end;
                end);
                return;
            end;
        end);
    end, false, 2);
    if v13.MenuUI.Inventory.Visible then
        v25:FilterAndSortUpdate();
    end;
    if v13.MenuUI.OtherPlayerInventory.Visible then
        v25:FilterAndSortUpdate_OtherPlayerInventory();
    end;
    script.InspectSkin.Event:Connect(function(v295) --[[ Line: 959 ]]
        -- upvalues: v13 (ref)
        if not v295 then
            return;
        else
            v13:InspectSkin(v295);
            return;
        end;
    end);
    script.ExitInspectingSkin.Event:Connect(function() --[[ Line: 964 ]]
        -- upvalues: v13 (ref)
        v13:ExitInspectingSkin(false);
    end);
    v23.Init();
    v24.Init();
end;
v25.AttemptEquipSkin = function(_, v297) --[[ Line: 975 ]] --[[ Name: AttemptEquipSkin ]]
    -- upvalues: l_ReplicatedStorage_0 (copy)
    l_ReplicatedStorage_0.Remotes.PlayerData.Skins.EquipSkin:FireServer(v297.UID);
end;
return v25;