local l_Value_0 = Enum.ContextActionPriority.High.Value;
local v1 = {
    0.10999999999999999, 
    0.30000000000000004, 
    0.4, 
    0.5, 
    0.6, 
    0.7, 
    0.75
};
local v2 = #v1;
local v3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
local l_Players_0 = game:GetService("Players");
local l_GuiService_0 = game:GetService("GuiService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_RunService_0 = game:GetService("RunService");
local l_TweenService_0 = game:GetService("TweenService");
local l_ClEditingMobileHUD_0 = game:GetService("ReplicatedStorage"):WaitForChild("Variables"):WaitForChild("Client"):WaitForChild("ClEditingMobileHUD");
local v11 = nil;
local v12 = nil;
local l_status_0, l_result_0 = pcall(function() --[[ Line: 41 ]]
    return UserSettings():IsUserFeatureEnabled("UserDynamicThumbstickMoveOverButtons2");
end);
v12 = l_status_0 and l_result_0;
l_status_0 = nil;
local v15;
l_result_0, v15 = pcall(function() --[[ Line: 48 ]]
    return UserSettings():IsUserFeatureEnabled("UserDynamicThumbstickSafeAreaUpdate");
end);
l_status_0 = l_result_0 and v15;
l_result_0 = l_Players_0.LocalPlayer;
if not l_result_0 then
    l_Players_0:GetPropertyChangedSignal("LocalPlayer"):Wait();
    l_result_0 = l_Players_0.LocalPlayer;
end;
v15 = require(script.Parent:WaitForChild("BaseCharacterController"));
local v16 = setmetatable({}, v15);
v16.__index = v16;
v16.new = function() --[[ Line: 65 ]] --[[ Name: new ]]
    -- upvalues: v15 (copy), v16 (copy)
    local v17 = setmetatable(v15.new(), v16);
    v17.moveTouchObject = nil;
    v17.moveTouchLockedIn = false;
    v17.moveTouchFirstChanged = false;
    v17.moveTouchStartPosition = nil;
    v17.startImage = nil;
    v17.endImage = nil;
    v17.middleImages = {};
    v17.startImageFadeTween = nil;
    v17.endImageFadeTween = nil;
    v17.middleImageFadeTweens = {};
    v17.isFirstTouch = true;
    v17.thumbstickFrame = nil;
    v17.onRenderSteppedConn = nil;
    v17.fadeInAndOutBalance = 0.5;
    v17.fadeInAndOutHalfDuration = 0.3;
    v17.hasFadedBackgroundInPortrait = false;
    v17.hasFadedBackgroundInLandscape = false;
    v17.tweenInAlphaStart = nil;
    v17.tweenOutAlphaStart = nil;
    return v17;
end;
v16.GetIsJumping = function(v18) --[[ Line: 100 ]] --[[ Name: GetIsJumping ]]
    local l_isJumping_0 = v18.isJumping;
    v18.isJumping = false;
    return l_isJumping_0;
end;
v16.Enable = function(v20, v21, v22) --[[ Line: 106 ]] --[[ Name: Enable ]]
    -- upvalues: v12 (ref), l_ContextActionService_0 (copy)
    if v21 == nil then
        return false;
    else
        v21 = v21 and true or false;
        if v20.enabled == v21 then
            return true;
        else
            if v21 then
                if not v20.thumbstickFrame then
                    v20:Create(v22);
                end;
                v20:BindContextActions();
            else
                if v12 then
                    v20:UnbindContextActions();
                else
                    l_ContextActionService_0:UnbindAction("DynamicThumbstickAction");
                end;
                v20:OnInputEnded();
            end;
            v20.enabled = v21;
            v20.thumbstickFrame.Visible = v21;
            return nil;
        end;
    end;
end;
v16.OnInputEnded = function(v23) --[[ Line: 135 ]] --[[ Name: OnInputEnded ]]
    v23.moveTouchObject = nil;
    v23.moveVector = Vector3.new(0, 0, 0, 0);
    v23:FadeThumbstick(false);
end;
v16.FadeThumbstick = function(v24, v25) --[[ Line: 141 ]] --[[ Name: FadeThumbstick ]]
    -- upvalues: l_TweenService_0 (copy), v3 (copy), v1 (copy)
    if not v25 and v24.moveTouchObject then
        return;
    elseif v24.isFirstTouch then
        return;
    else
        if v24.startImageFadeTween then
            v24.startImageFadeTween:Cancel();
        end;
        if v24.endImageFadeTween then
            v24.endImageFadeTween:Cancel();
        end;
        for v26 = 1, #v24.middleImages do
            if v24.middleImageFadeTweens[v26] then
                v24.middleImageFadeTweens[v26]:Cancel();
            end;
        end;
        if v25 then
            v24.startImageFadeTween = l_TweenService_0:Create(v24.startImage, v3, {
                ImageTransparency = 0
            });
            v24.startImageFadeTween:Play();
            v24.endImageFadeTween = l_TweenService_0:Create(v24.endImage, v3, {
                ImageTransparency = 0.2
            });
            v24.endImageFadeTween:Play();
            for v27 = 1, #v24.middleImages do
                v24.middleImageFadeTweens[v27] = l_TweenService_0:Create(v24.middleImages[v27], v3, {
                    ImageTransparency = v1[v27]
                });
                v24.middleImageFadeTweens[v27]:Play();
            end;
            return;
        else
            v24.startImageFadeTween = l_TweenService_0:Create(v24.startImage, v3, {
                ImageTransparency = 1
            });
            v24.startImageFadeTween:Play();
            v24.endImageFadeTween = l_TweenService_0:Create(v24.endImage, v3, {
                ImageTransparency = 1
            });
            v24.endImageFadeTween:Play();
            for v28 = 1, #v24.middleImages do
                v24.middleImageFadeTweens[v28] = l_TweenService_0:Create(v24.middleImages[v28], v3, {
                    ImageTransparency = 1
                });
                v24.middleImageFadeTweens[v28]:Play();
            end;
            return;
        end;
    end;
end;
v16.FadeThumbstickFrame = function(v29, v30, v31) --[[ Line: 184 ]] --[[ Name: FadeThumbstickFrame ]]
    v29.fadeInAndOutHalfDuration = v30 * 0.5;
    v29.fadeInAndOutBalance = v31;
    v29.tweenInAlphaStart = tick();
end;
v16.InputInFrame = function(v32, v33) --[[ Line: 190 ]] --[[ Name: InputInFrame ]]
    local l_AbsolutePosition_0 = v32.thumbstickFrame.AbsolutePosition;
    local v35 = l_AbsolutePosition_0 + v32.thumbstickFrame.AbsoluteSize;
    local l_Position_0 = v33.Position;
    if l_Position_0.X >= l_AbsolutePosition_0.X and l_Position_0.Y >= l_AbsolutePosition_0.Y and l_Position_0.X <= v35.X and l_Position_0.Y <= v35.Y then
        return true;
    else
        return false;
    end;
end;
v16.DoFadeInBackground = function(v37) --[[ Line: 202 ]] --[[ Name: DoFadeInBackground ]]
    -- upvalues: l_result_0 (ref)
    local l_PlayerGui_0 = l_result_0:FindFirstChildOfClass("PlayerGui");
    local v39 = false;
    if l_PlayerGui_0 then
        if l_PlayerGui_0.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or l_PlayerGui_0.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then
            v39 = v37.hasFadedBackgroundInLandscape;
            v37.hasFadedBackgroundInLandscape = true;
        elseif l_PlayerGui_0.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
            v39 = v37.hasFadedBackgroundInPortrait;
            v37.hasFadedBackgroundInPortrait = true;
        end;
    end;
    if not v39 then
        v37.fadeInAndOutHalfDuration = 0.3;
        v37.fadeInAndOutBalance = 0.5;
        v37.tweenInAlphaStart = tick();
    end;
end;
v16.DoMove = function(v40, v41) --[[ Line: 225 ]] --[[ Name: DoMove ]]
    local l_v41_0 = v41;
    if l_v41_0.Magnitude < v40.radiusOfDeadZone then
        l_v41_0 = Vector3.new(0, 0, 0, 0);
    else
        l_v41_0 = l_v41_0.Unit * (1 - math.max(0, (v40.radiusOfMaxSpeed - l_v41_0.Magnitude) / v40.radiusOfMaxSpeed));
        l_v41_0 = Vector3.new(l_v41_0.X, 0, l_v41_0.Y);
    end;
    v40.moveVector = l_v41_0;
end;
v16.LayoutMiddleImages = function(v43, v44, v45) --[[ Line: 243 ]] --[[ Name: LayoutMiddleImages ]]
    -- upvalues: v2 (copy)
    local v46 = v43.thumbstickSize / 2 + v43.middleSize;
    local v47 = v45 - v44;
    local v48 = v47.Magnitude - v43.thumbstickRingSize / 2 - v43.middleSize;
    local l_Unit_0 = v47.Unit;
    local v50 = v43.middleSpacing * v2;
    local l_middleSpacing_0 = v43.middleSpacing;
    if v50 < v48 then
        l_middleSpacing_0 = v48 / v2;
    end;
    for v52 = 1, v2 do
        local v53 = v43.middleImages[v52];
        local v54 = v46 + l_middleSpacing_0 * (v52 - 2);
        local v55 = v46 + l_middleSpacing_0 * (v52 - 1);
        if v54 < v48 then
            local v56 = v45 - l_Unit_0 * v55;
            local v57 = math.clamp(1 - (v55 - v48) / l_middleSpacing_0, 0, 1);
            v53.Visible = true;
            v53.Position = UDim2.new(0, v56.X, 0, v56.Y);
            v53.Size = UDim2.new(0, v43.middleSize * v57, 0, v43.middleSize * v57);
        else
            v53.Visible = false;
        end;
    end;
end;
v16.MoveStick = function(v58, v59) --[[ Line: 274 ]] --[[ Name: MoveStick ]]
    local v60 = Vector2.new(v58.moveTouchStartPosition.X, v58.moveTouchStartPosition.Y) - v58.thumbstickFrame.AbsolutePosition;
    local v61 = Vector2.new(v59.X, v59.Y) - v58.thumbstickFrame.AbsolutePosition;
    v58.endImage.Position = UDim2.new(0, v61.X, 0, v61.Y);
    v58:LayoutMiddleImages(v60, v61);
end;
v16.BindContextActions = function(v62) --[[ Line: 282 ]] --[[ Name: BindContextActions ]]
    -- upvalues: l_TweenService_0 (copy), v12 (ref), l_ContextActionService_0 (copy), l_Value_0 (copy), l_UserInputService_0 (copy)
    local function v65(v63) --[[ Line: 283 ]] --[[ Name: inputBegan ]]
        -- upvalues: v62 (copy), l_TweenService_0 (ref)
        if v62.moveTouchObject then
            return Enum.ContextActionResult.Pass;
        elseif not v62:InputInFrame(v63) then
            return Enum.ContextActionResult.Pass;
        else
            if v62.isFirstTouch then
                v62.isFirstTouch = false;
                local v64 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
                l_TweenService_0:Create(v62.startImage, v64, {
                    Size = UDim2.new(0, 0, 0, 0)
                }):Play();
                l_TweenService_0:Create(v62.endImage, v64, {
                    Size = UDim2.new(0, v62.thumbstickSize, 0, v62.thumbstickSize), 
                    ImageColor3 = Color3.new(0, 0, 0)
                }):Play();
            end;
            v62.moveTouchLockedIn = false;
            v62.moveTouchObject = v63;
            v62.moveTouchStartPosition = v63.Position;
            v62.moveTouchFirstChanged = true;
            v62:DoFadeInBackground();
            return Enum.ContextActionResult.Pass;
        end;
    end;
    local function v69(v66) --[[ Line: 315 ]] --[[ Name: inputChanged ]]
        -- upvalues: v62 (copy)
        if v66 == v62.moveTouchObject then
            if v62.moveTouchFirstChanged then
                v62.moveTouchFirstChanged = false;
                local v67 = Vector2.new(v66.Position.X - v62.thumbstickFrame.AbsolutePosition.X, v66.Position.Y - v62.thumbstickFrame.AbsolutePosition.Y);
                v62.startImage.Visible = true;
                v62.startImage.Position = UDim2.new(0, v67.X, 0, v67.Y);
                v62.endImage.Visible = true;
                v62.endImage.Position = v62.startImage.Position;
                v62:FadeThumbstick(true);
                v62:MoveStick(v66.Position);
            end;
            v62.moveTouchLockedIn = true;
            local v68 = Vector2.new(v66.Position.X - v62.moveTouchStartPosition.X, v66.Position.Y - v62.moveTouchStartPosition.Y);
            if math.abs(v68.X) > 0 or math.abs(v68.Y) > 0 then
                v62:DoMove(v68);
                v62:MoveStick(v66.Position);
            end;
            return Enum.ContextActionResult.Sink;
        else
            return Enum.ContextActionResult.Pass;
        end;
    end;
    local function _(v70) --[[ Line: 348 ]] --[[ Name: inputEnded ]]
        -- upvalues: v62 (copy)
        if v70 == v62.moveTouchObject then
            v62:OnInputEnded();
            if v62.moveTouchLockedIn then
                return Enum.ContextActionResult.Sink;
            end;
        end;
        return Enum.ContextActionResult.Pass;
    end;
    l_ContextActionService_0:BindActionAtPriority("DynamicThumbstickAction", function(_, v73, v74) --[[ Line: 358 ]] --[[ Name: handleInput ]]
        -- upvalues: v65 (copy), v12 (ref), v62 (copy), v69 (copy)
        if v73 == Enum.UserInputState.Begin then
            return (v65(v74));
        elseif v73 == Enum.UserInputState.Change then
            if v12 then
                if v74 == v62.moveTouchObject then
                    return Enum.ContextActionResult.Sink;
                else
                    return Enum.ContextActionResult.Pass;
                end;
            else
                return (v69(v74));
            end;
        elseif v73 == Enum.UserInputState.End then
            if v74 == v62.moveTouchObject then
                v62:OnInputEnded();
                if v62.moveTouchLockedIn then
                    return Enum.ContextActionResult.Sink;
                end;
            end;
            return Enum.ContextActionResult.Pass;
        else
            if v73 == Enum.UserInputState.Cancel then
                v62:OnInputEnded();
            end;
            return;
        end;
    end, false, l_Value_0, Enum.UserInputType.Touch);
    if v12 then
        v62.TouchMovedCon = l_UserInputService_0.TouchMoved:Connect(function(v75, _) --[[ Line: 386 ]]
            -- upvalues: v69 (copy)
            v69(v75);
        end);
    end;
end;
v16.UnbindContextActions = function(v77) --[[ Line: 392 ]] --[[ Name: UnbindContextActions ]]
    -- upvalues: l_ContextActionService_0 (copy)
    l_ContextActionService_0:UnbindAction("DynamicThumbstickAction");
    if v77.TouchMovedCon then
        v77.TouchMovedCon:Disconnect();
    end;
end;
v16.Create = function(v78, v79) --[[ Line: 400 ]] --[[ Name: Create ]]
    -- upvalues: l_status_0 (ref), v11 (ref), l_ClEditingMobileHUD_0 (copy), v2 (copy), v1 (copy), l_RunService_0 (copy), l_UserInputService_0 (copy), l_GuiService_0 (copy), l_result_0 (ref)
    if v78.thumbstickFrame then
        v78.thumbstickFrame:Destroy();
        v78.thumbstickFrame = nil;
        if v78.onRenderSteppedConn then
            v78.onRenderSteppedConn:Disconnect();
            v78.onRenderSteppedConn = nil;
        end;
        if v78.absoluteSizeChangedConn then
            v78.absoluteSizeChangedConn:Disconnect();
            v78.absoluteSizeChangedConn = nil;
        end;
    end;
    local v80 = l_status_0 and 100 or 0;
    local function v82(v81) --[[ Line: 415 ]] --[[ Name: layoutThumbstickFrame ]]
        -- upvalues: v78 (copy), v80 (copy)
        if v81 then
            v78.thumbstickFrame.Size = UDim2.new(1, v80, 0.4, v80);
            v78.thumbstickFrame.Position = UDim2.new(0, -v80, 0.6, 0);
            return;
        else
            v78.thumbstickFrame.Size = UDim2.new(0.4, v80, 0.6666666666666666, v80);
            v78.thumbstickFrame.Position = UDim2.new(0, -v80, 0.3333333333333333, 0);
            return;
        end;
    end;
    v78.thumbstickFrame = Instance.new("Frame");
    v78.thumbstickFrame.BorderSizePixel = 0;
    v78.thumbstickFrame.Name = "DynamicThumbstickFrame";
    v78.thumbstickFrame.Visible = false;
    v78.thumbstickFrame.BackgroundTransparency = 1;
    v78.thumbstickFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    v78.thumbstickFrame.Active = false;
    v82(false);
    if v11 then
        v11:Disconnect();
    end;
    v11 = l_ClEditingMobileHUD_0.Changed:Connect(function() --[[ Line: 438 ]]
        -- upvalues: v78 (copy), l_ClEditingMobileHUD_0 (ref)
        v78.thumbstickFrame.BackgroundTransparency = l_ClEditingMobileHUD_0.Value and 0.8 or 1;
    end);
    v78.startImage = Instance.new("ImageLabel");
    v78.startImage.Name = "ThumbstickStart";
    v78.startImage.Visible = true;
    v78.startImage.BackgroundTransparency = 1;
    v78.startImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    v78.startImage.ImageRectOffset = Vector2.new(1, 1);
    v78.startImage.ImageRectSize = Vector2.new(144, 144);
    v78.startImage.ImageColor3 = Color3.new(0, 0, 0);
    v78.startImage.AnchorPoint = Vector2.new(0.5, 0.5);
    v78.startImage.ZIndex = 10;
    v78.startImage.Parent = v78.thumbstickFrame;
    v78.endImage = Instance.new("ImageLabel");
    v78.endImage.Name = "ThumbstickEnd";
    v78.endImage.Visible = true;
    v78.endImage.BackgroundTransparency = 1;
    v78.endImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    v78.endImage.ImageRectOffset = Vector2.new(1, 1);
    v78.endImage.ImageRectSize = Vector2.new(144, 144);
    v78.endImage.AnchorPoint = Vector2.new(0.5, 0.5);
    v78.endImage.ZIndex = 10;
    v78.endImage.Parent = v78.thumbstickFrame;
    for v83 = 1, v2 do
        v78.middleImages[v83] = Instance.new("ImageLabel");
        v78.middleImages[v83].Name = "ThumbstickMiddle";
        v78.middleImages[v83].Visible = false;
        v78.middleImages[v83].BackgroundTransparency = 1;
        v78.middleImages[v83].Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
        v78.middleImages[v83].ImageRectOffset = Vector2.new(1, 1);
        v78.middleImages[v83].ImageRectSize = Vector2.new(144, 144);
        v78.middleImages[v83].ImageTransparency = v1[v83];
        v78.middleImages[v83].AnchorPoint = Vector2.new(0.5, 0.5);
        v78.middleImages[v83].ZIndex = 9;
        v78.middleImages[v83].Parent = v78.thumbstickFrame;
    end;
    local function v85() --[[ Line: 480 ]] --[[ Name: ResizeThumbstick ]]
        -- upvalues: v79 (copy), v78 (copy), v80 (copy)
        local l_AbsoluteSize_0 = v79.AbsoluteSize;
        if math.min(l_AbsoluteSize_0.X, l_AbsoluteSize_0.Y) > 500 then
            v78.thumbstickSize = 90;
            v78.thumbstickRingSize = 40;
            v78.middleSize = 20;
            v78.middleSpacing = 28;
            v78.radiusOfDeadZone = 4;
            v78.radiusOfMaxSpeed = 40;
        else
            v78.thumbstickSize = 45;
            v78.thumbstickRingSize = 20;
            v78.middleSize = 10;
            v78.middleSpacing = 14;
            v78.radiusOfDeadZone = 2;
            v78.radiusOfMaxSpeed = 20;
        end;
        v78.startImage.Position = UDim2.new(0, v78.thumbstickRingSize * 3.3 + v80, 1, -v78.thumbstickRingSize * 2.8 - v80);
        v78.startImage.Size = UDim2.new(0, v78.thumbstickRingSize * 3.7, 0, v78.thumbstickRingSize * 3.7);
        v78.endImage.Position = v78.startImage.Position;
        v78.endImage.Size = UDim2.new(0, v78.thumbstickSize * 0.8, 0, v78.thumbstickSize * 0.8);
    end;
    v85();
    v78.absoluteSizeChangedConn = v79:GetPropertyChangedSignal("AbsoluteSize"):Connect(v85);
    local v86 = nil;
    local function v93() --[[ Line: 518 ]] --[[ Name: onCurrentCameraChanged ]]
        -- upvalues: v86 (ref), v82 (copy)
        if v86 then
            v86:Disconnect();
            v86 = nil;
        end;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        if l_CurrentCamera_0 then
            local function v90() --[[ Line: 525 ]] --[[ Name: onViewportSizeChanged ]]
                -- upvalues: l_CurrentCamera_0 (copy), v82 (ref)
                local l_ViewportSize_0 = l_CurrentCamera_0.ViewportSize;
                local v89 = l_ViewportSize_0.X < l_ViewportSize_0.Y;
                v82(v89);
            end;
            v86 = l_CurrentCamera_0:GetPropertyChangedSignal("ViewportSize"):Connect(v90);
            local l_ViewportSize_1 = l_CurrentCamera_0.ViewportSize;
            local v92 = l_ViewportSize_1.X < l_ViewportSize_1.Y;
            v82(v92);
        end;
    end;
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v93);
    if workspace.CurrentCamera then
        v93();
    end;
    v78.moveTouchStartPosition = nil;
    v78.startImageFadeTween = nil;
    v78.endImageFadeTween = nil;
    v78.middleImageFadeTweens = {};
    v78.onRenderSteppedConn = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 545 ]]
        -- upvalues: v78 (copy), l_ClEditingMobileHUD_0 (ref)
        if v78.tweenInAlphaStart ~= nil then
            local v94 = tick() - v78.tweenInAlphaStart;
            local v95 = v78.fadeInAndOutHalfDuration * 2 * v78.fadeInAndOutBalance;
            if l_ClEditingMobileHUD_0.Value then
                v78.thumbstickFrame.BackgroundTransparency = 0.5;
            else
                v78.thumbstickFrame.BackgroundTransparency = 1 - math.min(v94 / v95, 1) * 0.35;
            end;
            if v95 < v94 then
                v78.tweenOutAlphaStart = tick();
                v78.tweenInAlphaStart = nil;
                return;
            end;
        elseif v78.tweenOutAlphaStart ~= nil then
            local v96 = tick() - v78.tweenOutAlphaStart;
            local v97 = v78.fadeInAndOutHalfDuration * 2 - v78.fadeInAndOutHalfDuration * 2 * v78.fadeInAndOutBalance;
            if l_ClEditingMobileHUD_0.Value then
                v78.thumbstickFrame.BackgroundTransparency = 0.5;
            else
                v78.thumbstickFrame.BackgroundTransparency = math.min(v96 / v97, 1) * 0.35 + 0.65;
            end;
            if v97 < v96 then
                v78.tweenOutAlphaStart = nil;
            end;
        end;
    end);
    v78.onTouchEndedConn = l_UserInputService_0.TouchEnded:connect(function(v98) --[[ Line: 576 ]]
        -- upvalues: v78 (copy)
        if v98 == v78.moveTouchObject then
            v78:OnInputEnded();
        end;
    end);
    l_GuiService_0.MenuOpened:connect(function() --[[ Line: 582 ]]
        -- upvalues: v78 (copy)
        if v78.moveTouchObject then
            v78:OnInputEnded();
        end;
    end);
    local l_PlayerGui_1 = l_result_0:FindFirstChildOfClass("PlayerGui");
    while not l_PlayerGui_1 do
        l_result_0.ChildAdded:wait();
        l_PlayerGui_1 = l_result_0:FindFirstChildOfClass("PlayerGui");
    end;
    local v100 = nil;
    local v101 = true;
    if l_PlayerGui_1.CurrentScreenOrientation ~= Enum.ScreenOrientation.LandscapeLeft then
        v101 = l_PlayerGui_1.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight;
    end;
    local function _() --[[ Line: 598 ]] --[[ Name: longShowBackground ]]
        -- upvalues: v78 (copy)
        v78.fadeInAndOutHalfDuration = 2.5;
        v78.fadeInAndOutBalance = 0.05;
        v78.tweenInAlphaStart = tick();
    end;
    v100 = l_PlayerGui_1:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(function() --[[ Line: 604 ]]
        -- upvalues: v101 (copy), l_PlayerGui_1 (ref), v100 (ref), v78 (copy)
        if v101 and l_PlayerGui_1.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait or not v101 and l_PlayerGui_1.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait then
            v100:disconnect();
            v78.fadeInAndOutHalfDuration = 2.5;
            v78.fadeInAndOutBalance = 0.05;
            v78.tweenInAlphaStart = tick();
            if v101 then
                v78.hasFadedBackgroundInPortrait = true;
                return;
            else
                v78.hasFadedBackgroundInLandscape = true;
            end;
        end;
    end);
    v78.thumbstickFrame.Parent = v79;
    if game:IsLoaded() then
        v78.fadeInAndOutHalfDuration = 2.5;
        v78.fadeInAndOutBalance = 0.05;
        v78.tweenInAlphaStart = tick();
    else
        coroutine.wrap(function() --[[ Line: 624 ]]
            -- upvalues: v78 (copy)
            game.Loaded:Wait();
            v78.fadeInAndOutHalfDuration = 2.5;
            v78.fadeInAndOutBalance = 0.05;
            v78.tweenInAlphaStart = tick();
        end)();
    end;
end;
return v16;