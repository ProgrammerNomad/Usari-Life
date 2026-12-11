-- Original local procedural animation; no uploaded animation assets.
local M={}
local Tween=game:GetService("TweenService")
function M.Pose(part,cf,duration)
 local model=part.Parent
 local info=TweenInfo.new(duration,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
 for _,p in ipairs(model:GetChildren()) do
  if p:IsA("BasePart") and p:GetAttribute("FollowPart")==part.Name then
   Tween:Create(p,info,{CFrame=cf*part.CFrame:ToObjectSpace(p.CFrame)}):Play()
  end
 end
 local t=Tween:Create(part,info,{CFrame=cf});t:Play();t.Completed:Wait()
end
function M.Shoulder(part,base,angle,roll)
 local half=part.Size.Y*.45
 return base*CFrame.new(0,half,0)*CFrame.Angles(angle,0,roll or 0)*CFrame.new(0,-half,0)
end
function M.Capture(r)
 local data={};local root=r:GetPivot()
 for _,p in ipairs(r:GetChildren()) do if p:IsA("BasePart") then data[p]=root:ToObjectSpace(p.CFrame) end end
 return data
end
function M.Apply(r,root,data,phase,weight)
 local targets={}
 for p,base in pairs(data) do
  local cf=base
  if p.Name=="LegLeft" or p.Name=="LegRight" or p.Name=="WorkingArm" or p.Name=="LeftArm" then
   local sign=(base.X>0 and 1 or -1)
   local leg=p.Name:find("Leg")~=nil
   local swing=math.sin(phase)*sign*weight*(leg and .45 or -.3)
   cf=M.Shoulder(p,base,swing)
  end
  targets[p]=root*cf
 end
 for p,base in pairs(data) do
  local follow=p:GetAttribute("FollowPart")
  local driver=follow and r:FindFirstChild(follow)
  if driver and data[driver] then targets[p]=targets[driver]*data[driver]:ToObjectSpace(base) end
 end
 for p,cf in pairs(targets) do p.CFrame=cf end
end
return M
