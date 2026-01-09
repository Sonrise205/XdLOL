local v0 = {};
local l_abs_0 = math.abs;
local l_clamp_0 = math.clamp;
local l_exp_0 = math.exp;
local _ = math.rad;
local l_sign_0 = math.sign;
local _ = math.sqrt;
local _ = math.tan;
local _ = game:GetService("TweenService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("StarterGui");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Workspace_0 = game:GetService("Workspace");
local l_GameSettings_0 = UserSettings().GameSettings;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
if not l_LocalPlayer_0 then
    l_Players_0:GetPropertyChangedSignal("LocalPlayer"):Wait();
    l_LocalPlayer_0 = l_Players_0.LocalPlayer;
end;
local l_PlayerModule_0 = require(l_LocalPlayer_0.PlayerScripts:WaitForChild("PlayerModule"));
local l_CurrentCamera_0 = l_Workspace_0.CurrentCamera;
l_Workspace_0:GetPropertyChangedSignal("CurrentCamera"):Connect(function() --[[ Line: 33 ]]
    -- upvalues: l_Workspace_0 (copy), l_CurrentCamera_0 (ref)
    local l_CurrentCamera_1 = l_Workspace_0.CurrentCamera;
    if l_CurrentCamera_1 then
        l_CurrentCamera_0 = l_CurrentCamera_1;
    end;
end);
local v20 = nil;
local l_status_0, l_result_0 = pcall(function() --[[ Line: 42 ]]
    return UserSettings():IsUserFeatureEnabled("UserExitFreecamBreaksWithShiftlock");
end);
v20 = l_status_0 and l_result_0;
l_status_0 = nil;
local v23;
l_result_0, v23 = pcall(function() --[[ Line: 50 ]]
    return UserSettings():IsUserFeatureEnabled("UserShowGuiHideToggles");
end);
l_status_0 = l_result_0 and v23;
l_result_0 = Enum.ContextActionPriority.Low.Value;
v23 = Enum.ContextActionPriority.High.Value;
local _ = Vector2.new(0.75, 1) * 1;
local v25 = Vector3.new(1, 1, 1, 0);
local v26 = Vector3.new(1, 1, 1, 0);
local v27 = {};
v27.__index = v27;
v27.new = function(v28, v29) --[[ Line: 78 ]] --[[ Name: new ]]
    -- upvalues: v27 (copy)
    local v30 = setmetatable({}, v27);
    v30.f = v28;
    v30.p = v29;
    v30.v = v29 * 0;
    return v30;
end;
v27.Update = function(v31, v32, v33) --[[ Line: 86 ]] --[[ Name: Update ]]
    -- upvalues: l_exp_0 (copy)
    local v34 = v31.f * 2 * 3.141592653589793;
    local l_p_0 = v31.p;
    local l_v_0 = v31.v;
    local v37 = v33 - l_p_0;
    local v38 = l_exp_0(-v34 * v32);
    local v39 = v33 + (l_v_0 * v32 - v37 * (v34 * v32 + 1)) * v38;
    local v40 = (v34 * v32 * (v37 * v34 - l_v_0) + l_v_0) * v38;
    v31.p = v39;
    v31.v = v40;
    return v39;
end;
v27.Reset = function(v41, v42) --[[ Line: 103 ]] --[[ Name: Reset ]]
    v41.p = v42;
    v41.v = v42 * 0;
end;
local v43 = Vector3.new();
local v44 = Vector2.new();
local v45 = 0;
local v46 = v27.new(4, (Vector3.new()));
local v47 = v27.new(5, Vector2.new());
local v48 = {};
local v49 = nil;
local function v51(v50) --[[ Line: 125 ]] --[[ Name: fCurve ]]
    -- upvalues: l_exp_0 (copy)
    return (l_exp_0(2 * v50) - 1) / 6.38905609893065;
end;
local function v53(v52) --[[ Line: 129 ]] --[[ Name: fDeadzone ]]
    -- upvalues: l_exp_0 (copy)
    return (l_exp_0(2 * ((v52 - 0.15) / 0.85)) - 1) / 6.38905609893065;
end;
v49 = function(v54) --[[ Line: 133 ]] --[[ Name: thumbstickCurve ]]
    -- upvalues: l_sign_0 (copy), l_abs_0 (copy), l_exp_0 (copy), l_clamp_0 (copy)
    return l_sign_0(v54) * l_clamp_0((l_exp_0(2 * ((l_abs_0(v54) - 0.15) / 0.85)) - 1) / 6.38905609893065, 0, 1);
end;
v51 = {
    ButtonL3 = 0, 
    ButtonL2 = 0, 
    ButtonR2 = 0, 
    Thumbstick1 = Vector2.new(), 
    Thumbstick2 = Vector2.new()
};
v53 = {
    W = 0, 
    A = 0, 
    S = 0, 
    D = 0, 
    E = 0, 
    Q = 0, 
    LeftShift = 0, 
    RightShift = 0
};
local v55 = {
    Delta = Vector2.new()
};
local v56 = Vector2.new(1, 1) * 0.04908738521234052;
local v57 = Vector2.new(0.6, 0.6);
local v58 = 1;
local l_v51_0 = v51 --[[ copy: 35 -> 48 ]];
local l_v53_0 = v53 --[[ copy: 36 -> 49 ]];
do
    local l_v49_0, l_v58_0 = v49, v58;
    v48.Vel = function(_) --[[ Line: 170 ]] --[[ Name: Vel ]]
        -- upvalues: l_v49_0 (ref), l_v51_0 (copy), v25 (ref), l_v53_0 (copy), v26 (ref), l_UserInputService_0 (copy), l_PlayerModule_0 (copy), l_v58_0 (ref)
        local v64 = Vector3.new(l_v49_0(l_v51_0.Thumbstick1.X), l_v49_0(l_v51_0.ButtonR2) - l_v49_0(l_v51_0.ButtonL2), l_v49_0(-l_v51_0.Thumbstick1.Y)) * v25;
        local v65 = Vector3.new(l_v53_0.D - l_v53_0.A, l_v53_0.E - l_v53_0.Q, l_v53_0.S - l_v53_0.W) * v26;
        local v66 = l_UserInputService_0:IsKeyDown(Enum.KeyCode.LeftShift) or l_v51_0.ButtonL3 > 0;
        local v67 = Vector3.new();
        if l_UserInputService_0.TouchEnabled then
            v67 = l_PlayerModule_0:GetControls():GetMoveVector().Unit * v25;
            if v67 ~= v67 then
                v67 = Vector3.new();
            end;
        end;
        return (v64 + v65 + v67) * (l_v58_0 * (v66 and 0.25 or 1));
    end;
    local l_v57_0 = v57 --[[ copy: 39 -> 50 ]];
    local l_v55_0 = v55 --[[ copy: 37 -> 51 ]];
    local l_v56_0 = v56 --[[ copy: 38 -> 52 ]];
    v48.Pan = function(v71) --[[ Line: 197 ]] --[[ Name: Pan ]]
        -- upvalues: l_v49_0 (ref), l_v51_0 (copy), l_v57_0 (copy), l_v55_0 (copy), l_v56_0 (copy)
        local v72 = Vector2.new(l_v49_0(l_v51_0.Thumbstick2.Y), l_v49_0(-l_v51_0.Thumbstick2.X)) * v71 * l_v57_0 * 60;
        local v73 = l_v55_0.Delta * l_v56_0 * 2.5;
        l_v55_0.Delta = Vector2.new();
        return v72 + v73;
    end;
    v48.VerticalMovement = function() --[[ Line: 207 ]] --[[ Name: VerticalMovement ]]
        -- upvalues: l_v53_0 (copy), l_v51_0 (copy)
        local v74 = 0;
        if l_v53_0.E > 0 or l_v51_0.ButtonL2 > 0 then
            return 1;
        else
            if l_v53_0.Q > 0 or l_v51_0.ButtonR2 > 0 then
                v74 = -1;
            end;
            return v74;
        end;
    end;
    local function v78(_, v76, v77) --[[ Line: 220 ]] --[[ Name: Keypress ]]
        -- upvalues: l_v53_0 (copy)
        l_v53_0[v77.KeyCode.Name] = v76 == Enum.UserInputState.Begin and 1 or 0;
        return Enum.ContextActionResult.Sink;
    end;
    local function v82(_, v80, v81) --[[ Line: 225 ]] --[[ Name: GpButton ]]
        -- upvalues: l_v51_0 (copy)
        l_v51_0[v81.KeyCode.Name] = v80 == Enum.UserInputState.Begin and 1 or 0;
        return Enum.ContextActionResult.Sink;
    end;
    local function v87(_, _, v85) --[[ Line: 230 ]] --[[ Name: MousePan ]]
        -- upvalues: l_v55_0 (copy)
        local l_Delta_0 = v85.Delta;
        l_v55_0.Delta = Vector2.new(-l_Delta_0.y, -l_Delta_0.x);
        return Enum.ContextActionResult.Sink;
    end;
    local function v91(_, _, v90) --[[ Line: 236 ]] --[[ Name: Thumb ]]
        -- upvalues: l_v51_0 (copy)
        l_v51_0[v90.KeyCode.Name] = v90.Position;
        return Enum.ContextActionResult.Sink;
    end;
    local function v95(_, _, v94) --[[ Line: 241 ]] --[[ Name: Trigger ]]
        -- upvalues: l_v51_0 (copy)
        l_v51_0[v94.KeyCode.Name] = v94.Position.z;
        return Enum.ContextActionResult.Sink;
    end;
    local _ = function(_, _, v98) --[[ Line: 246 ]] --[[ Name: MouseWheel ]]
        -- upvalues: l_v55_0 (copy)
        l_v55_0[v98.UserInputType.Name] = -v98.Position.z;
        return Enum.ContextActionResult.Sink;
    end;
    local function _(v100) --[[ Line: 251 ]] --[[ Name: Zero ]]
        for v101, v102 in pairs(v100) do
            v100[v101] = v102 * 0;
        end;
    end;
    local l_v78_0 = v78 --[[ copy: 41 -> 53 ]];
    local l_v87_0 = v87 --[[ copy: 43 -> 54 ]];
    local l_v82_0 = v82 --[[ copy: 42 -> 55 ]];
    local l_v91_0 = v91 --[[ copy: 44 -> 56 ]];
    v48.StartCapture = function() --[[ Line: 257 ]] --[[ Name: StartCapture ]]
        -- upvalues: l_ContextActionService_0 (copy), l_v78_0 (copy), v23 (copy), l_v87_0 (copy), l_v82_0 (copy), v95 (copy), l_v91_0 (copy)
        l_ContextActionService_0:BindActionAtPriority("FreecamKeyboard", l_v78_0, false, v23, Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.E, Enum.KeyCode.Q, Enum.KeyCode.Up, Enum.KeyCode.Down);
        l_ContextActionService_0:BindActionAtPriority("FreecamMousePan", l_v87_0, false, v23, Enum.UserInputType.MouseMovement, Enum.UserInputType.Touch);
        l_ContextActionService_0:BindActionAtPriority("FreecamGamepadButton", l_v82_0, false, v23, Enum.KeyCode.ButtonL3, Enum.KeyCode.ButtonR3);
        l_ContextActionService_0:BindActionAtPriority("FreecamGamepadTrigger", v95, false, v23, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2);
        l_ContextActionService_0:BindActionAtPriority("FreecamGamepadThumbstick", l_v91_0, false, v23, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2);
    end;
    v48.StopCapture = function() --[[ Line: 273 ]] --[[ Name: StopCapture ]]
        -- upvalues: l_v58_0 (ref), l_v51_0 (copy), l_v53_0 (copy), l_v55_0 (copy), l_ContextActionService_0 (copy)
        l_v58_0 = 1;
        local l_l_v51_0_0 = l_v51_0;
        for v109, v110 in pairs(l_l_v51_0_0) do
            l_l_v51_0_0[v109] = v110 * 0;
        end;
        l_l_v51_0_0 = l_v53_0;
        for v111, v112 in pairs(l_l_v51_0_0) do
            l_l_v51_0_0[v111] = v112 * 0;
        end;
        l_l_v51_0_0 = l_v55_0;
        for v113, v114 in pairs(l_l_v51_0_0) do
            l_l_v51_0_0[v113] = v114 * 0;
        end;
        l_ContextActionService_0:UnbindAction("FreecamKeyboard");
        l_ContextActionService_0:UnbindAction("FreecamMousePan");
        l_ContextActionService_0:UnbindAction("FreecamMouseWheel");
        l_ContextActionService_0:UnbindAction("FreecamGamepadButton");
        l_ContextActionService_0:UnbindAction("FreecamGamepadTrigger");
        l_ContextActionService_0:UnbindAction("FreecamGamepadThumbstick");
    end;
end;
v49 = function(v115) --[[ Line: 290 ]] --[[ Name: StepFreecam ]]
    -- upvalues: v46 (copy), v48 (copy), v47 (copy), v44 (ref), l_clamp_0 (copy), v43 (ref), l_CurrentCamera_0 (ref)
    local v116 = v46:Update(v115, v48.Vel(v115));
    local v117 = v47:Update(v115, v48.Pan(v115));
    v44 = v44 + v117 * 0.1;
    v44 = Vector2.new(l_clamp_0(v44.x, -1.5707963267948966, 1.5707963267948966), v44.y % 6.283185307179586);
    local v118 = CFrame.new(v43) * CFrame.fromOrientation(v44.x, v44.y, 0);
    local l_LookVector_0 = v118.LookVector;
    local l_RightVector_0 = v118.RightVector;
    v43 = v43 + (l_LookVector_0 * -v116.Z + l_RightVector_0 * v116.X) * Vector3.new(64, 64, 64, 0) * v115;
    v43 = v43 + Vector3.new(0, 1, 0, 0) * v48.VerticalMovement() * Vector3.new(21.33333396911621, 21.33333396911621, 21.33333396911621, 0) * v115;
    l_CurrentCamera_0.CFrame = v118;
    l_CurrentCamera_0.Focus = CFrame.new(v118.Position + l_LookVector_0);
end;
v51 = function() --[[ Line: 314 ]] --[[ Name: CheckMouseLockAvailability ]]
    -- upvalues: l_Players_0 (copy), l_GameSettings_0 (copy)
    local l_DevEnableMouseLock_0 = l_Players_0.LocalPlayer.DevEnableMouseLock;
    local v122 = l_Players_0.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable;
    local v123 = l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch;
    local v124 = l_GameSettings_0.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove;
    return l_DevEnableMouseLock_0 and v123 and not v124 and not v122;
end;
v53 = {};
v55 = nil;
v56 = nil;
v57 = nil;
v58 = nil;
local v125 = nil;
local _ = {};
local _ = {
    Backpack = true, 
    Chat = true, 
    Health = true, 
    PlayerList = true
};
local _ = {
    BadgesNotificationsActive = true, 
    PointsNotificationsActive = true
};
do
    local l_v55_1, l_v56_1, l_v57_1, l_v58_1, l_v125_0 = v55, v56, v57, v58, v125;
    v53.Push = function() --[[ Line: 346 ]] --[[ Name: Push ]]
        -- upvalues: l_v125_0 (ref), l_CurrentCamera_0 (ref), l_v56_1 (ref), l_v58_1 (ref), l_v57_1 (ref), v20 (ref), l_Players_0 (copy), l_GameSettings_0 (copy), l_v55_1 (ref), l_UserInputService_0 (copy)
        local v134 = false;
        l_v125_0 = l_CurrentCamera_0.FieldOfView;
        l_CurrentCamera_0.FieldOfView = 70;
        l_v56_1 = l_CurrentCamera_0.CameraType;
        l_CurrentCamera_0.CameraType = Enum.CameraType.Custom;
        l_v58_1 = l_CurrentCamera_0.CFrame;
        l_v57_1 = l_CurrentCamera_0.Focus;
        if v20 then
            local l_DevEnableMouseLock_1 = l_Players_0.LocalPlayer.DevEnableMouseLock;
            local v136 = l_Players_0.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable;
            local v137 = l_GameSettings_0.ControlMode == Enum.ControlMode.MouseLockSwitch;
            local v138 = l_GameSettings_0.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove;
            if l_DevEnableMouseLock_1 and v137 and not v138 and not v136 then
                l_v55_1 = Enum.MouseBehavior.Default;
                v134 = true;
            end;
        end;
        if not v134 then
            l_v55_1 = l_UserInputService_0.MouseBehavior;
        end;
        v134 = false;
        l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
    end;
    v53.Pop = function() --[[ Line: 366 ]] --[[ Name: Pop ]]
        -- upvalues: l_CurrentCamera_0 (ref), l_v125_0 (ref), l_v56_1 (ref), l_v58_1 (ref), l_v57_1 (ref), l_UserInputService_0 (copy), l_v55_1 (ref)
        l_CurrentCamera_0.FieldOfView = l_v125_0 or l_CurrentCamera_0.FieldOfView;
        l_v125_0 = nil;
        l_CurrentCamera_0.CameraType = l_v56_1 or Enum.CameraType.Custom;
        l_v56_1 = nil;
        l_CurrentCamera_0.CFrame = l_v58_1 or l_CurrentCamera_0.CFrame;
        l_v58_1 = nil;
        l_CurrentCamera_0.Focus = l_v57_1 or l_CurrentCamera_0.Focus;
        l_UserInputService_0.MouseBehavior = l_v55_1 or Enum.MouseBehavior.Default;
        l_v55_1 = nil;
    end;
end;
v55 = function(v139, v140, v141) --[[ Line: 383 ]] --[[ Name: lerp ]]
    return v139 + (v140 - v139) * v141;
end;
v0.StartFreecam = function(_, v143) --[[ Line: 390 ]] --[[ Name: StartFreecam ]]
    -- upvalues: l_status_0 (ref), l_CurrentCamera_0 (ref), v44 (ref), v43 (ref), v45 (ref), v46 (copy), v47 (copy), v53 (copy), l_RunService_0 (copy), v49 (copy), v48 (copy)
    if l_status_0 then
        script:SetAttribute("FreecamEnabled", true);
    end;
    local v144 = l_CurrentCamera_0.CFrame * CFrame.Angles(0.17453292519943295, 0, 0) * CFrame.new(0, 0, 5);
    v44 = Vector2.new(v144:toEulerAnglesYXZ());
    v43 = v144.Position;
    v45 = l_CurrentCamera_0.FieldOfView;
    v46:Reset((Vector3.new()));
    v47:Reset(Vector2.new());
    if not v143 then
        v53.Push();
    end;
    l_RunService_0:BindToRenderStep("Freecam", Enum.RenderPriority.Camera.Value, v49);
    v48.StartCapture();
end;
v0.StopFreecam = function(_, v146) --[[ Line: 415 ]] --[[ Name: StopFreecam ]]
    -- upvalues: l_status_0 (ref), v48 (copy), l_RunService_0 (copy), v53 (copy)
    if l_status_0 then
        script:SetAttribute("FreecamEnabled", false);
    end;
    v48.StopCapture();
    l_RunService_0:UnbindFromRenderStep("Freecam");
    if not v146 then
        v53.Pop();
    end;
end;
v0.SetFreeCamSpeed = function(_, v148) --[[ Line: 430 ]] --[[ Name: SetFreeCamSpeed ]]
    -- upvalues: v25 (ref), v26 (ref)
    if v148 then
        v25 = Vector3.new(v148, v148, v148);
        v26 = Vector3.new(v148, v148, v148);
        return;
    else
        v25 = Vector3.new(1, 1, 1, 0);
        v26 = Vector3.new(1, 1, 1, 0);
        return;
    end;
end;
return v0;