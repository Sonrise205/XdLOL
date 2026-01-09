local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local l_TweenService_0 = game:GetService("TweenService");
local l_SoundService_0 = game:GetService("SoundService");
local v6 = require(l_ReplicatedStorage_0.Modules.Controllers.UIController);
local v7 = require(l_ReplicatedStorage_0.Modules.Shared.Skins);
local _ = require(l_ReplicatedStorage_0.Modules.Configs.SkinConfig);
local v9 = require(l_ReplicatedStorage_0.Modules.Shared.NetworkShared);
local v10 = require(l_ReplicatedStorage_0.Modules.Controllers.CameraController);
local v11 = require(l_ReplicatedStorage_0.Modules.Controllers.CrosshairController);
local v12 = require(l_ReplicatedStorage_0.Modules.Misc.UpdateFragTrakrVisual);
local v13 = require(l_ReplicatedStorage_0.Modules.Misc.ApplyFestiveLightsToGun);
local v14 = require(l_ReplicatedStorage_0.Modules.Main.ClientData);
local v15 = require(l_ReplicatedStorage_0.Modules.Misc.changeTextForTextWithDropShadow);
local v16 = require(l_ReplicatedStorage_0.Modules.Configs.WeaponConfigs.GetWeaponConfig);
local v17 = require(script.MVPCutsceneConfig);
local v18 = require(script.PosesConfig);
local l_UI_0 = l_SoundService_0.Game.Local.Menu.UI;
local function v29(v20) --[[ Line: 70 ]] --[[ Name: Rig_CreateForUID ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), l_Players_0 (copy)
    local v21 = l_ReplicatedStorage_0.Assets.Characters.TemplateR6:Clone();
    local l_Humanoid_0 = v21.Humanoid;
    v21.Parent = workspace;
    if v20 ~= 0 then
        local v23 = nil;
        do
            local l_v23_0 = v23;
            local l_status_0, _ = pcall(function() --[[ Line: 78 ]]
                -- upvalues: l_v23_0 (ref), l_Players_0 (ref), v20 (copy)
                l_v23_0 = l_Players_0:GetHumanoidDescriptionFromUserId(v20);
            end);
            if l_status_0 and l_v23_0 then
                local l_ApplyDescriptionReset_0 = l_Humanoid_0.ApplyDescriptionReset;
                do
                    local l_l_ApplyDescriptionReset_0_0 = l_ApplyDescriptionReset_0;
                    pcall(function() --[[ Line: 86 ]]
                        -- upvalues: l_l_ApplyDescriptionReset_0_0 (ref), l_Humanoid_0 (copy)
                        l_l_ApplyDescriptionReset_0_0 = l_Humanoid_0.ApplyDescriptionResetAsync;
                    end);
                    l_l_ApplyDescriptionReset_0_0(l_Humanoid_0, l_v23_0, Enum.AssetTypeVerification.ClientOnly);
                end;
            end;
        end;
    end;
    return v21;
end;
local function v36(v30, v31) --[[ Line: 97 ]] --[[ Name: Animation_YieldUntilAnimationTracksLoaded ]]
    -- upvalues: l_RunService_0 (copy)
    local v32 = 0;
    while v32 < v31 do
        v32 = v32 + l_RunService_0.RenderStepped:Wait();
        local v33 = true;
        for _, v35 in pairs(v30) do
            if v35.Length == 0 then
                v33 = false;
                break;
            end;
        end;
        if v33 then
            break;
        end;
    end;
end;
local function v39(v37) --[[ Line: 117 ]] --[[ Name: PlayerCard_Appear ]]
    -- upvalues: l_UI_0 (copy), l_TweenService_0 (copy)
    local v38 = l_UI_0.EndScreenCardPopUp:Clone();
    v38.Parent = l_UI_0;
    v38:Play();
    v38.Ended:Once(function() --[[ Line: 122 ]]
        -- upvalues: v38 (copy)
        v38:Destroy();
    end);
    v37.White.BackgroundTransparency = 0;
    v37.Visible = true;
    v37.UIStroke.Transparency = 0;
    l_TweenService_0:Create(v37.White, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
end;
getCenter = function(v40) --[[ Line: 133 ]] --[[ Name: getCenter ]]
    local v41 = nil;
    local v42 = nil;
    for _, v44 in pairs(v40) do
        if not v41 then
            v41 = v44;
        else
            if v44.X < v41.X then
                v41 = Vector3.new(v44.X, v41.Y, v41.Z);
            end;
            if v44.Y < v41.Y then
                v41 = Vector3.new(v41.X, v44.Y, v41.Z);
            end;
            if v44.Z < v41.Z then
                v41 = Vector3.new(v41.X, v41.Y, v44.Z);
            end;
        end;
        if not v42 then
            v42 = v44;
        else
            if v44.X > v42.X then
                v42 = Vector3.new(v44.X, v42.Y, v42.Z);
            end;
            if v44.Y > v42.Y then
                v42 = Vector3.new(v42.X, v44.Y, v42.Z);
            end;
            if v44.Z > v42.Z then
                v42 = Vector3.new(v42.X, v42.Y, v44.Z);
            end;
        end;
    end;
    return (v42 - v41) / 2 + v41;
end;
v0.Setup = function(v45, v46, v47, v48, v49, v50, v51) --[[ Line: 159 ]] --[[ Name: Setup ]]
    -- upvalues: v0 (copy)
    if not v46 or not v45 then
        v0.Data = nil;
        return;
    else
        v0.Data = {
            player_info = v45, 
            cutscene_folder = v46, 
            map_name = v47, 
            my_wins = v48, 
            enemy_wins = v49, 
            neutral = v50, 
            match_result = v51
        };
        return;
    end;
end;
v0.Trigger = function(v52) --[[ Line: 176 ]] --[[ Name: Trigger ]]
    -- upvalues: v6 (copy), v14 (copy), v10 (copy), v11 (copy), l_Players_0 (copy), l_ReplicatedStorage_0 (copy), v9 (copy), v29 (copy), v7 (copy), v18 (copy), v16 (copy), v12 (copy), v13 (copy), v15 (copy), v36 (copy), v39 (copy), l_TweenService_0 (copy), l_RunService_0 (copy), l_UI_0 (copy)
    if not v52.Data then
        return;
    else
        v6:FadeTransition(0, 0);
        v14.Cache.InMatchEndScreen = true;
        v6:CheckMobileControlsShouldBeVisible();
        local v53 = false;
        local v54 = nil;
        v54 = v6.MenuUI.MatchEnd.Holder.Buttons.Return.MouseButton1Down:Connect(function() --[[ Line: 188 ]]
            -- upvalues: v53 (ref)
            v53 = true;
        end);
        v6.MenuUI.IngameLeaderboard.Visible = false;
        local l_CamPart_0 = v52.Data.cutscene_folder.Camera.CamPart;
        v10:LockFOV(true);
        v11:Deactivate();
        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace.CurrentCamera.FieldOfView = l_CamPart_0.FOV.Value;
        workspace.CurrentCamera.CFrame = l_CamPart_0.CFrame;
        for _, v57 in pairs(v6.MenuUI.MatchEnd.Holder.Players:GetChildren()) do
            if v57:IsA("Frame") then
                v57:Destroy();
            end;
        end;
        local v58 = {};
        local v59 = {};
        local v60 = -1;
        local v61 = 0;
        for v62, v63 in pairs(v52.Data.player_info) do
            v61 = v61 + 1;
            local l_l_Players_0_PlayerByUserId_0 = l_Players_0:GetPlayerByUserId((tonumber(v62)));
            if not l_l_Players_0_PlayerByUserId_0 then
                if tonumber(v62) < 0 then
                    l_l_Players_0_PlayerByUserId_0 = {
                        Name = "HubertSkeletrix", 
                        DisplayName = "Hubert Skeletrix", 
                        CharacterAppearanceId = 0, 
                        GetAttribute = function() --[[ Line: 229 ]] --[[ Name: GetAttribute ]]
                            return 1;
                        end
                    };
                else
                    v61 = v61 - 1;
                    continue;
                end;
            end;
            if v60 < v63.idx then
                v60 = v63.idx;
            end;
            local v65 = l_ReplicatedStorage_0.Assets.UI._Templates.Misc.MatchEndPlayerCard:Clone();
            v65.Info.StreakHolder.Value.Text = tostring(v63.winstreak);
            v65.Info.LevelHolder.Value.Text = tostring(v63.level);
            v65.Info.Device.Text = v9.Constants.PlatformEmojis[l_l_Players_0_PlayerByUserId_0:GetAttribute("Platform") or 1].emoji;
            v65.Icon.Image = typeof(l_l_Players_0_PlayerByUserId_0) == "Instance" and ("rbxthumb://type=AvatarHeadShot&id=%*&w=150&h=150"):format(l_l_Players_0_PlayerByUserId_0.CharacterAppearanceId) or "rbxassetid://70766469669415";
            v65.KD.Text = ("%* /<font color=\"rgb(222, 69, 49)\"> %*</font>"):format(tostring(v63.kills), (tostring(v63.deaths)));
            v65.Username.Text = "@" .. string.upper(l_l_Players_0_PlayerByUserId_0.Name);
            v65.DisplayName.Text = string.upper(l_l_Players_0_PlayerByUserId_0.DisplayName) .. (l_l_Players_0_PlayerByUserId_0.HasVerifiedBadge and utf8.char(57344) or "");
            for _, v67 in pairs(v65.Items:GetChildren()) do
                if v67:IsA("GuiObject") then
                    v67:Destroy();
                end;
            end;
            local l_v6_UIItemButton_0 = v6:CreateUIItemButton("Skin", v63.gun_skin);
            local l_v6_UIItemButton_1 = v6:CreateUIItemButton("Skin", v63.knife_skin);
            l_v6_UIItemButton_0.Equipped.Visible = false;
            l_v6_UIItemButton_1.Equipped.Visible = false;
            l_v6_UIItemButton_0.Size = UDim2.fromOffset(54, 54);
            l_v6_UIItemButton_0.LayoutOrder = 1;
            l_v6_UIItemButton_0.AutoButtonColor = false;
            l_v6_UIItemButton_1.Size = UDim2.fromOffset(54, 54);
            l_v6_UIItemButton_1.LayoutOrder = 2;
            l_v6_UIItemButton_1.AutoButtonColor = false;
            l_v6_UIItemButton_0.Parent = v65.Items;
            l_v6_UIItemButton_1.Parent = v65.Items;
            local v70 = false;
            if v63.idx == 1 then
                v70 = v52.Data.my_wins > v52.Data.enemy_wins;
            end;
            v65.MVP.Visible = v70;
            v65.UIStroke.Color = v70 and Color3.fromRGB(244, 199, 18) or Color3.fromRGB(67, 67, 67);
            v65.UIStroke.Transparency = 1;
            v65.LayoutOrder = v61;
            v65.Visible = false;
            v65.Name = tostring(v63.idx);
            v65.Parent = v6.MenuUI.MatchEnd.Holder.Players;
            local v71 = v29(l_l_Players_0_PlayerByUserId_0.CharacterAppearanceId);
            v71:PivotTo(v52.Data.cutscene_folder.CharacterPositions.Center.CFrame * CFrame.new(-(v61 * 4.5), 0, 0));
            v71.Parent = v52.Data.cutscene_folder.Characters;
            local v72 = math.random(1, 2) == 1 and v63.gun_skin or v63.knife_skin;
            local v73 = v7.Skins[v72.Skin];
            local v74 = nil;
            v74 = if v73.MatchEndScreenPose then v73.MatchEndScreenPose else if v73.OriginalWeaponName and v18[v73.WeaponType][v73.OriginalWeaponName] then v73.OriginalWeaponName else v73.OriginalTool;
            local v75 = v18[v73.WeaponType][v74];
            print(v18, v73.WeaponType, v74);
            if not v58[v74] or #v58[v74] == 0 then
                v58[v74] = {};
                for v76 = 1, #v75 do
                    table.insert(v58[v74], v76);
                end;
            end;
            if v75 then
                local v77 = math.random(1, #v58[v74]);
                local v78 = v75[v58[v74][v77]];
                table.remove(v58[v74], v77);
                local v79 = v73.WeaponType == "Gun";
                local v80 = v16(v73.OriginalTool, v73.WeaponType);
                local v81 = l_ReplicatedStorage_0.Assets.SkinPreviewModels[v79 and "Firearm" or "Melee"][v73.OriginalTool]:Clone();
                local l_Motor6D_0 = Instance.new("Motor6D");
                if v73.ApplyFunc then
                    v73.ApplyFunc(v81, v7:GetSkinCondition(v72));
                end;
                v12(v81, v72);
                if v72.Festive then
                    v13(v81, v73);
                end;
                v81.ToolHandle.Anchored = false;
                l_Motor6D_0.Name = "ToolHandle";
                l_Motor6D_0.C0 = v80.MotorSettings.C0 or CFrame.identity;
                l_Motor6D_0.Part0 = v71[v80.MotorSettings.Part0];
                l_Motor6D_0.Part1 = v81.ToolHandle;
                l_Motor6D_0.Parent = l_Motor6D_0.Part0;
                v81.Parent = v71;
                local l_Animation_0 = Instance.new("Animation");
                local l_Animation_1 = Instance.new("Animation");
                l_Animation_0.AnimationId = v78.IntroAnimationID;
                l_Animation_1.AnimationId = v78.LoopAnimationID;
                l_Animation_0.Parent = v71;
                l_Animation_1.Parent = v71;
                local v85 = nil;
                local v86 = nil;
                do
                    local l_v85_0, l_v86_0 = v85, v86;
                    pcall(function() --[[ Line: 356 ]]
                        -- upvalues: l_v85_0 (ref), v71 (copy), l_Animation_0 (copy), l_v86_0 (ref), l_Animation_1 (copy)
                        l_v85_0 = v71.Humanoid.Animator:LoadAnimation(l_Animation_0);
                        l_v86_0 = v71.Humanoid.Animator:LoadAnimation(l_Animation_1);
                    end);
                    if l_Animation_0 and l_v86_0 then
                        table.insert(v59, {
                            l_v85_0, 
                            l_v86_0
                        });
                    end;
                end;
            end;
        end;
        local l_CFrame_0 = v52.Data.cutscene_folder.CharacterPositions.Center.CFrame;
        local v90 = {};
        for _, v92 in pairs(v52.Data.cutscene_folder.Characters:GetChildren()) do
            table.insert(v90, v92.HumanoidRootPart.CFrame.Position);
        end;
        if #v90 ~= 0 then
            local v93 = getCenter(v90) or l_CFrame_0.Position;
            local v94 = CFrame.new(v93) * l_CFrame_0.Rotation;
            for _, v96 in pairs(v52.Data.cutscene_folder.Characters:GetChildren()) do
                v96:PivotTo(l_CFrame_0 * v94:ToObjectSpace(v96.HumanoidRootPart.CFrame));
            end;
        end;
        v6.InGameUI.Enabled = false;
        local l_Top_0 = v6.MenuUI.MatchEnd.Holder.Top;
        v6.MenuUI.MatchEnd.Holder.Top.Visible = false;
        v15(l_Top_0.WinsFrame.MyTeamWins.mText, (tostring(v52.Data.my_wins)));
        v15(l_Top_0.WinsFrame.EnemyTeamWins.mText, (tostring(v52.Data.enemy_wins)));
        local l_mText_0 = l_Top_0.Info.Status.mText;
        local v99 = v52.Data.match_result ~= nil and v9.CompBuffers(v52.Data.match_result, v9.Constants.MatchEndResultEnum.Canceled);
        print("Bro", v52.Data.match_result);
        l_Top_0.WinsFrame.Dash.Visible = not v99;
        l_Top_0.WinsFrame.EnemyTeamWins.Visible = not v99;
        l_Top_0.WinsFrame.MyTeamWins.Visible = not v99;
        l_Top_0.WinsFrame.MatchCanceledNotice.Visible = v99;
        if v99 then
            v15(l_mText_0, "CANCELED");
            l_mText_0.TextColor3 = Color3.fromRGB(214, 71, 55);
        elseif v52.Data.neutral then
            v15(l_mText_0, "END");
            l_mText_0.TextColor3 = Color3.fromRGB(235, 237, 244);
        else
            local v100 = "#MatchResult";
            if v52.Data.match_result then
                print("Yes.", v9.GetKeyFromBuffer(v9.Constants.MatchEndResultEnum, v52.Data.match_result));
                if v9.CompBuffers(v52.Data.match_result, v9.Constants.MatchEndResultEnum.Tie) then
                    v100 = "TIE";
                elseif v9.CompBuffers(v52.Data.match_result, v9.Constants.MatchEndResultEnum.Victory) then
                    v100 = "VICTORY";
                elseif v9.CompBuffers(v52.Data.match_result, v9.Constants.MatchEndResultEnum.Defeat) then
                    v100 = "DEFEAT";
                end;
            else
                print("NO!");
                v100 = v52.Data.my_wins == v52.Data.enemy_wins and "TIE" or v52.Data.my_wins > v52.Data.enemy_wins and "VICTORY" or "DEFEAT";
            end;
            v15(l_mText_0, v100);
            l_mText_0.TextColor3 = Color3.fromRGB(235, 237, 244);
        end;
        v6.MenuUI.MatchEnd.Holder.Buttons.Visible = false;
        v6.MenuUI.MatchEnd.Visible = true;
        for _, v102 in pairs(v59) do
            v36(v102, 2 / #v59);
        end;
        for _, v104 in pairs(v59) do
            local v105 = math.random(0, 348) / 1000;
            v104[1]:Play();
            v104[1].TimePosition = v105;
            task.delay(v104[1].Length - v105 - 0.1, function() --[[ Line: 441 ]]
                -- upvalues: v104 (copy), v53 (ref)
                if not v104[2] or v53 then
                    return;
                else
                    v104[2]:Play();
                    return;
                end;
            end);
        end;
        task.delay(1, function() --[[ Line: 457 ]]
            -- upvalues: v52 (copy), v6 (ref), v53 (ref), v39 (ref)
            for _, v107 in pairs(v52.Data.player_info) do
                local l_FirstChild_0 = v6.MenuUI.MatchEnd.Holder.Players:FindFirstChild((tostring(v107.idx)));
                if l_FirstChild_0 and l_FirstChild_0:IsA("GuiObject") then
                    if v53 then
                        return;
                    elseif not l_FirstChild_0.Visible then
                        v39(l_FirstChild_0);
                        task.wait(0.2);
                    end;
                end;
            end;
        end);
        v6.MenuUI.MatchEnd.Holder.Top.Visible = true;
        v6.MenuUI.MatchEnd.Holder.Buttons.Visible = true;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        l_CurrentCamera_0.FieldOfView = l_CamPart_0.FOV.Value - 5;
        l_CurrentCamera_0.CFrame = l_CamPart_0.CFrame * CFrame.Angles(0, -0.13962634015954636, 0) * CFrame.new(-3, 0, 0) * CFrame.new(0, -2, 0);
        l_CurrentCamera_0.CFrame = CFrame.lookAt(l_CurrentCamera_0.CFrame.Position, l_CFrame_0.Position);
        task.spawn(function() --[[ Line: 487 ]]
            -- upvalues: l_CurrentCamera_0 (copy), l_TweenService_0 (ref), l_CamPart_0 (copy), l_RunService_0 (ref)
            local v110 = 0;
            local l_CFrame_1 = l_CurrentCamera_0.CFrame;
            local l_FieldOfView_0 = l_CurrentCamera_0.FieldOfView;
            while l_CurrentCamera_0.CameraType == Enum.CameraType.Scriptable and v110 < 4 do
                local l_l_TweenService_0_Value_0 = l_TweenService_0:GetValue(v110 / 4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                l_CurrentCamera_0.CFrame = l_CFrame_1:Lerp(l_CamPart_0.CFrame, l_l_TweenService_0_Value_0);
                l_CurrentCamera_0.FieldOfView = math.lerp(l_FieldOfView_0, l_CamPart_0.FOV.Value, l_l_TweenService_0_Value_0);
                v110 = v110 + l_RunService_0.RenderStepped:Wait();
            end;
            if l_CurrentCamera_0.CameraType ~= Enum.CameraType.Scriptable then
                return;
            else
                l_CurrentCamera_0.CFrame = l_CamPart_0.CFrame;
                return;
            end;
        end);
        v6:FadeTransition(0, 1, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
        l_UI_0.EndScreenFadeIn:Play();
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v53;
        if v54.Connected then
            v54:Disconnect();
        end;
        v52:ReturnToLobby();
        return;
    end;
end;
v0.DoMVPCutscene = function(v114, v115) --[[ Line: 519 ]] --[[ Name: DoMVPCutscene ]]
    -- upvalues: v17 (copy), l_ReplicatedStorage_0 (copy), l_Players_0 (copy), l_RunService_0 (copy), v36 (copy), l_TweenService_0 (copy), v39 (copy), v6 (copy)
    if not v114.Data or not v17[v114.Data.map_name] or #v17[v114.Data.map_name] == 0 then
        return;
    else
        local v116 = v17[v114.Data.map_name][math.random(1, #v17[v114.Data.map_name])];
        local v117 = l_ReplicatedStorage_0.Assets.MatchEndScreen.MVPCutscenes[v114.Data.map_name][v116.Name]:Clone();
        local l_Model_0 = Instance.new("Model");
        local v119 = l_ReplicatedStorage_0.Assets.MatchEndScreen.MVPCutscenes[v114.Data.map_name].MAP_PIVOT:Clone();
        v119.Parent = l_Model_0;
        v117.Parent = l_Model_0;
        l_Model_0.PrimaryPart = v119;
        l_Model_0:PivotTo(v114.Data.cutscene_folder.Parent.Map.Pivots.MAP_PIVOT.CFrame);
        v117.Parent = workspace;
        l_Model_0:Destroy();
        local l_Characters_0 = v117.Characters;
        local l_CamPart_1 = v117.Camera.CamPart;
        local v122 = nil;
        for v123, v124 in pairs(v114.Data.player_info) do
            local l_l_Players_0_PlayerByUserId_1 = l_Players_0:GetPlayerByUserId((tonumber(v123)));
            if l_l_Players_0_PlayerByUserId_1 and v124.idx == 1 then
                v122 = l_l_Players_0_PlayerByUserId_1;
                break;
            end;
        end;
        if not v116.DefaultBehaviorDisabled then
            local l__PLAYER_0 = l_Characters_0:FindFirstChild("_PLAYER");
            if l__PLAYER_0 and v122 then
                local l_l_Players_0_HumanoidDescriptionFromUserId_0 = l_Players_0:GetHumanoidDescriptionFromUserId(v122.CharacterAppearanceId);
                l__PLAYER_0.Humanoid:ApplyDescriptionReset(l_l_Players_0_HumanoidDescriptionFromUserId_0, Enum.AssetTypeVerification.ClientOnly);
            end;
        end;
        l_RunService_0:BindToRenderStep("MVPCutsceneCamera", 200, function() --[[ Line: 565 ]]
            -- upvalues: l_CamPart_1 (copy)
            workspace.CurrentCamera.CFrame = l_CamPart_1.CFrame;
            workspace.CurrentCamera.FieldOfView = l_CamPart_1.FOV.Value;
        end);
        if not v116.Behavior then
            local v128 = {};
            local v129 = v117.Camera.AnimationController.Animator:LoadAnimation(v117.Camera.Animation);
            table.insert(v128, v129);
            v129:GetMarkerReachedSignal("end"):Once(function() --[[ Line: 577 ]]
                -- upvalues: v114 (copy)
                v114.Data.mvp_cutscene_finished = true;
            end);
            for _, v131 in pairs(l_Characters_0:GetChildren()) do
                local l_Animation_2 = v131:FindFirstChild("Animation");
                local l_Animator_0 = v131.Humanoid:FindFirstChild("Animator");
                if not l_Animator_0 then
                    l_Animator_0 = Instance.new("Animator");
                    l_Animator_0.Parent = v131.Humanoid;
                end;
                if l_Animation_2 then
                    table.insert(v128, l_Animator_0:LoadAnimation(l_Animation_2));
                end;
            end;
            v36(v128, 2);
            for _, v135 in pairs(v128) do
                v135:Play();
            end;
        else
            v116.Behavior(function() --[[ Line: 601 ]]
                -- upvalues: v114 (copy)
                v114.Data.mvp_cutscene_finished = true;
            end, v117, v122, v114.Data.player_info[tostring(v122.UserId)].gun_skin, v114.Data.player_info[tostring(v122.UserId)].knife_skin);
        end;
        l_TweenService_0:Create(v115, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        }):Play();
        task.wait(0.8);
        v39(v6.MenuUI.MatchEnd.Holder.Players["1"]);
        repeat
            l_RunService_0.Heartbeat:Wait();
        until v114.Data.mvp_cutscene_finished;
        l_TweenService_0:Create(v115, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            BackgroundTransparency = 0
        }):Play();
        task.wait(0.5);
        l_RunService_0:UnbindFromRenderStep("MVPCutsceneCamera");
        v117:Destroy();
        return;
    end;
end;
v0.ReturnToLobby = function(v136) --[[ Line: 622 ]] --[[ Name: ReturnToLobby ]]
    -- upvalues: v10 (copy), v6 (copy), l_ReplicatedStorage_0 (copy), l_RunService_0 (copy), l_Players_0 (copy)
    v10:LockFOV(false);
    v6.MenuUI.MatchEnd.Visible = false;
    v6.MenuUI.IngameLeaderboard.Visible = false;
    v6:FadeTransition(1, 0, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In));
    task.wait(0.5);
    v136:CleanUp();
    l_ReplicatedStorage_0.Remotes.Character.Reset:FireServer();
    repeat
        l_RunService_0.Heartbeat:Wait();
    until l_Players_0.LocalPlayer.Character;
    v6.MenuUI.IngameLeaderboard.Visible = false;
    task.wait(0.3);
    v6:FadeTransition(0, 1, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out));
end;
v0.CleanUp = function(_) --[[ Line: 642 ]] --[[ Name: CleanUp ]]
    -- upvalues: v14 (copy)
    v14.Cache.InMatchEndScreen = false;
end;
return v0;