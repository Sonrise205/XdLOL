local l_RunService_0 = game:GetService("RunService");
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_SoundService_0 = game:GetService("SoundService");
local v3 = require(l_ReplicatedStorage_0.Modules.Lib.Ragdoll);
local v4 = require(l_ReplicatedStorage_0.Modules.Shared.Maid);
local v5 = require(l_ReplicatedStorage_0.Modules.Configs.Misc.CharacterSoundsConfig);
local v6 = require(l_ReplicatedStorage_0.Modules.Controllers.EnvironmentalSound);
return {
    _DEFAULT = {
        Apply = function(v7) --[[ Line: 28 ]] --[[ Name: Apply ]]
            -- upvalues: v3 (copy), l_RunService_0 (copy), v5 (copy), v6 (copy), l_SoundService_0 (copy)
            v3:Ragdoll(v7);
            task.spawn(function() --[[ Line: 32 ]]
                -- upvalues: v7 (copy), l_RunService_0 (ref), v5 (ref), v6 (ref), l_SoundService_0 (ref)
                local l_Torso_0 = v7:FindFirstChild("Torso");
                if not l_Torso_0 then
                    return;
                else
                    local v9 = 0;
                    local l_Magnitude_0 = l_Torso_0.AssemblyLinearVelocity.Magnitude;
                    repeat
                        l_RunService_0.Heartbeat:Wait();
                        local l_Magnitude_1 = l_Torso_0.AssemblyLinearVelocity.Magnitude;
                        v9 = math.abs(l_Magnitude_0 - l_Magnitude_1);
                        l_Magnitude_0 = l_Magnitude_1;
                    until v9 > 50 or l_Torso_0.AssemblyLinearVelocity.Magnitude <= 0.05 or not l_Torso_0 or not l_Torso_0.Parent;
                    if not l_Torso_0 or not l_Torso_0.Parent then
                        return;
                    else
                        local l_Sound_0 = Instance.new("Sound");
                        l_Sound_0.SoundId = v5.RagdollImpact.SoundIDs[math.random(1, #v5.RagdollImpact.SoundIDs)];
                        l_Sound_0.Volume = 0.7;
                        l_Sound_0.RollOffMaxDistance = 100;
                        l_Sound_0.RollOffMinDistance = 5;
                        l_Sound_0.RollOffMode = Enum.RollOffMode.InverseTapered;
                        l_Sound_0.PlaybackSpeed = math.random(v5.RagdollImpact.PitchRange[1] * 100, v5.RagdollImpact.PitchRange[2] * 100) / 100;
                        local l_v6_AppropriateSoundGroupNameFromPosition_0 = v6:GetAppropriateSoundGroupNameFromPosition(l_Torso_0.CFrame.Position);
                        if l_v6_AppropriateSoundGroupNameFromPosition_0 then
                            l_Sound_0.SoundGroup = v6:GetAppropriateSoundGroupFromAncestorSoundgroup(l_SoundService_0.Game.World.Character.Ragdoll, l_v6_AppropriateSoundGroupNameFromPosition_0);
                        else
                            l_Sound_0.SoundGroup = l_SoundService_0.Game.World.Character.Ragdoll;
                        end;
                        l_Sound_0.Parent = l_Torso_0;
                        l_Sound_0:Play();
                        return;
                    end;
                end;
            end);
        end
    }, 
    Darkheart = {
        Apply = function(v14) --[[ Line: 78 ]] --[[ Name: Apply ]]
            v14.HumanoidRootPart.Anchored = true;
            local function v19(v15) --[[ Line: 81 ]] --[[ Name: move_part ]]
                local l_Attachment_0 = Instance.new("Attachment");
                local l_LinearVelocity_0 = Instance.new("LinearVelocity");
                local l_AngularVelocity_0 = Instance.new("AngularVelocity");
                l_LinearVelocity_0.MaxForce = 1e999;
                l_LinearVelocity_0.Attachment0 = l_Attachment_0;
                l_LinearVelocity_0.RelativeTo = Enum.ActuatorRelativeTo.World;
                l_LinearVelocity_0.Parent = l_Attachment_0;
                l_AngularVelocity_0.MaxTorque = 1e999;
                l_AngularVelocity_0.Attachment0 = l_Attachment_0;
                l_AngularVelocity_0.RelativeTo = Enum.ActuatorRelativeTo.Attachment0;
                l_AngularVelocity_0.Parent = l_Attachment_0;
                l_Attachment_0.Parent = v15;
                l_AngularVelocity_0.AngularVelocity = Vector3.new(math.random(-45, 45), math.random(-45, 45), math.random(-45, 45));
                l_LinearVelocity_0.VectorVelocity = CFrame.Angles(0, 12.566370614359172 * math.random(), 0).LookVector * 45;
            end;
            for _, v21 in pairs(v14:GetChildren()) do
                if v21:IsA("Clothing") or v21:IsA("BodyColors") or v21:IsA("CharacterMesh") or v21:IsA("ShirtGraphic") or v21:IsA("Decal") then
                    v21:Destroy();
                else
                    local v22 = nil;
                    if v21:IsA("BasePart") then
                        v22 = v21;
                    elseif v21:IsA("Accessory") then
                        v22 = v21:FindFirstChild("Handle");
                        if v22 then
                            local l_SpecialMesh_0 = v22:FindFirstChildOfClass("SpecialMesh");
                            if l_SpecialMesh_0 then
                                l_SpecialMesh_0.TextureId = "";
                            end;
                        end;
                    end;
                    if v22 then
                        v22.CollisionGroup = "_NOTHING";
                        for _, v25 in pairs(v22:GetJoints()) do
                            v25:Destroy();
                        end;
                        if v21.Name ~= "HumanoidRootPart" then
                            v22.Material = Enum.Material.Pebble;
                            v22.Color = Color3.fromRGB(29, 18, 35);
                            v19(v22);
                        end;
                    end;
                end;
            end;
        end
    }, 
    Cash = {
        Apply = function(v26) --[[ Line: 139 ]] --[[ Name: Apply ]]
            -- upvalues: v4 (copy), l_SoundService_0 (copy)
            local l_CFrame_0 = v26.HumanoidRootPart.CFrame;
            v26:Destroy();
            local v28 = v4.new();
            local l_Attachment_1 = Instance.new("Attachment");
            v28:GiveTask(l_Attachment_1);
            l_Attachment_1.Parent = workspace.Terrain;
            l_Attachment_1.WorldCFrame = l_CFrame_0;
            local v30 = l_SoundService_0.Game.World.Character.Ragdoll.KillEffects.Cash["MoneySound" .. tostring(math.random(1, 3))]:Clone();
            v30.Parent = l_Attachment_1;
            v30:Play();
            for _ = 1, math.random(8, 13) do
                local l_Part_0 = Instance.new("Part");
                l_Part_0.Size = Vector3.new(2, 0.4000000059604645, 1, 0);
                l_Part_0.BrickColor = BrickColor.new(28);
                l_Part_0.TopSurface = Enum.SurfaceType.Smooth;
                l_Part_0.BottomSurface = Enum.SurfaceType.Smooth;
                l_Part_0.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.01);
                l_Part_0.CollisionGroup = "Clipping";
                local l_Decal_0 = Instance.new("Decal");
                l_Decal_0.Face = Enum.NormalId.Bottom;
                l_Decal_0.Texture = "http://www.roblox.com/asset/?id=16658163";
                l_Decal_0.Parent = l_Part_0;
                l_Part_0.CFrame = l_CFrame_0 * CFrame.new(math.random(-100, 100) / 100, math.random(-100, 100) / 100, math.random(-100, 100) / 100) * CFrame.Angles(12.566370614359172 * math.random(), 12.566370614359172 * math.random(), 12.566370614359172 * math.random());
                l_Part_0.Parent = workspace.Debris;
                l_Part_0.AssemblyLinearVelocity = Random.new():NextUnitVector() * 10;
                l_Part_0.AssemblyAngularVelocity = Vector3.new(math.random(-25, 25), math.random(-25, 25), math.random(-25, 25));
                v28:GiveTask(l_Part_0);
            end;
            task.delay(2.2, function() --[[ Line: 185 ]]
                -- upvalues: v28 (copy)
                v28:CleanUp();
            end);
        end
    }, 
    JobApplication = {
        NiceName = "Job Application", 
        Apply = function(v34) --[[ Line: 194 ]] --[[ Name: Apply ]]
            -- upvalues: l_ReplicatedStorage_0 (copy)
            local l_HumanoidRootPart_0 = v34:FindFirstChild("HumanoidRootPart");
            if not l_HumanoidRootPart_0 then
                return;
            else
                local l_CFrame_1 = l_HumanoidRootPart_0.CFrame;
                for _, v38 in pairs(v34:GetDescendants()) do
                    if v38:IsA("BasePart") or v38:IsA("Decal") or v38:IsA("Texture") then
                        v38.Transparency = 1;
                    end;
                end;
                local v39 = l_ReplicatedStorage_0.Assets.KillEffectAssets.Job.jobs:Clone();
                v39.CFrame = l_CFrame_1;
                v39.AssemblyLinearVelocity = Random.new():NextUnitVector() * 25;
                v39.AssemblyAngularVelocity = Vector3.new(math.random(-36, 36), math.random(-36, 36), math.random(-36, 36));
                v39.Parent = workspace.Debris;
                v39.Sound:Play();
                task.delay(3, function() --[[ Line: 216 ]]
                    -- upvalues: v39 (copy)
                    if v39 and v39.Parent then
                        v39:Destroy();
                    end;
                end);
                return;
            end;
        end
    }, 
    Butcher = {
        Apply = function(v40, v41) --[[ Line: 223 ]] --[[ Name: Apply ]]
            -- upvalues: v3 (copy)
            local v42 = {
                "Left Arm", 
                "Right Arm", 
                "Left Leg", 
                "Right Leg"
            };
            local l_v40_FirstChild_0 = v40:FindFirstChild(v42[math.random(1, #v42)]);
            if l_v40_FirstChild_0 then
                for _, v45 in pairs(l_v40_FirstChild_0:GetJoints()) do
                    v45:Destroy();
                end;
                l_v40_FirstChild_0.CollisionGroup = "Ragdoll";
                l_v40_FirstChild_0.AssemblyLinearVelocity = v41 * 3;
                l_v40_FirstChild_0.AssemblyAngularVelocity = Vector3.new(math.random(-45, 45), math.random(-45, 45), math.random(-45, 45));
            end;
            v3:Ragdoll(v40);
        end
    }, 
    Pixelate = {
        Apply = function(v46, v47) --[[ Line: 247 ]] --[[ Name: Apply ]]
            -- upvalues: v4 (copy), l_SoundService_0 (copy), v6 (copy), l_RunService_0 (copy)
            local v48 = v4.new();
            local l_Ragdoll_0 = l_SoundService_0.Game.World.Character.Ragdoll;
            local l_v6_AppropriateSoundGroupNameFromPosition_1 = v6:GetAppropriateSoundGroupNameFromPosition(v46.Torso.CFrame.Position);
            if l_v6_AppropriateSoundGroupNameFromPosition_1 then
                l_Ragdoll_0 = v6:GetAppropriateSoundGroupFromAncestorSoundgroup(l_SoundService_0.Game.World.Character.Ragdoll, l_v6_AppropriateSoundGroupNameFromPosition_1);
            end;
            l_v6_AppropriateSoundGroupNameFromPosition_1 = Instance.new("Attachment");
            v48:GiveTask(l_v6_AppropriateSoundGroupNameFromPosition_1);
            l_v6_AppropriateSoundGroupNameFromPosition_1.Parent = workspace.Terrain;
            l_v6_AppropriateSoundGroupNameFromPosition_1.WorldCFrame = v46.HumanoidRootPart.CFrame;
            local v51 = l_SoundService_0.Game.World.Character.Ragdoll.KillEffects.Pixelate.Pixelate:Clone();
            v51.SoundGroup = l_Ragdoll_0;
            v51.Parent = l_v6_AppropriateSoundGroupNameFromPosition_1;
            v51:Play();
            local function v57(v52, v53) --[[ Line: 273 ]] --[[ Name: makePixelPart ]]
                -- upvalues: v47 (copy), l_SoundService_0 (ref), l_Ragdoll_0 (ref), v48 (copy), l_RunService_0 (ref)
                local l_Part_1 = Instance.new("Part");
                l_Part_1.Color = v52;
                l_Part_1.Size = Vector3.new(0.5, 0.5, 0.5, 0);
                l_Part_1.Name = "PixelatedPart";
                l_Part_1.CollisionGroup = "Ragdoll";
                l_Part_1.CFrame = v53;
                l_Part_1.AssemblyLinearVelocity = v47 * 1.15 + Random.new():NextUnitVector() * 0.25;
                l_Part_1.AssemblyAngularVelocity = Vector3.new(math.random(-45, 45), math.random(-45, 45), math.random(-45, 45));
                local v55 = l_SoundService_0.Game.World.Character.Ragdoll.KillEffects.Pixelate.PixelHit:Clone();
                v55.SoundGroup = l_Ragdoll_0;
                v55.Parent = l_Part_1;
                v48:GiveTask(l_Part_1);
                l_Part_1.Parent = workspace.Debris;
                task.defer(function() --[[ Line: 292 ]]
                    -- upvalues: l_Part_1 (copy), l_RunService_0 (ref), v55 (copy)
                    local v56 = RaycastParams.new();
                    v56.FilterDescendantsInstances = {
                        workspace.Characters, 
                        workspace.Debris
                    };
                    v56.FilterType = Enum.RaycastFilterType.Exclude;
                    while l_Part_1.AssemblyLinearVelocity.Magnitude > 0.1 and not workspace:Raycast(l_Part_1.CFrame.Position, l_Part_1.AssemblyLinearVelocity.Unit, v56) do
                        l_RunService_0.RenderStepped:Wait();
                    end;
                    v55:Play();
                end);
            end;
            local function v62(v58) --[[ Line: 311 ]] --[[ Name: doLimb ]]
                -- upvalues: v57 (copy)
                local l_Color_0 = v58.Color;
                local v60 = v58.CFrame * CFrame.new(0, 0.5, 0);
                local v61 = v58.CFrame * CFrame.new(0, -0.5, 0);
                v57(l_Color_0, v60);
                v57(l_Color_0, v61);
            end;
            for _, v64 in pairs((v46:GetChildren())) do
                if (string.find(v64.Name, "Arm") or string.find(v64.Name, "Leg")) and v64:IsA("BasePart") then
                    v62(v64);
                elseif v64.Name == "Head" then
                    v57(v64.Color, v64.CFrame);
                end;
            end;
            local l_Torso_1 = v46:FindFirstChild("Torso");
            if l_Torso_1 then
                local l_CFrame_2 = l_Torso_1.CFrame;
                local l_Color_1 = l_Torso_1.Color;
                local v68 = l_CFrame_2 * CFrame.new(0, 0.25, 0.25);
                local v69 = l_CFrame_2 * CFrame.new(0, 0.25, -25);
                local v70 = l_CFrame_2 * CFrame.new(0, -0.25, 0.25);
                local v71 = l_CFrame_2 * CFrame.new(0, -0.25, -0.25);
                v57(l_Color_1, v68);
                v57(l_Color_1, v69);
                v57(l_Color_1, v70);
                v57(l_Color_1, v71);
            end;
            v46:Destroy();
            task.delay(2.5, function() --[[ Line: 346 ]]
                -- upvalues: v48 (copy)
                v48:CleanUp();
            end);
        end
    }
};