-- Small fixed-station ambient cast; no walking AI or per-frame script.
local TweenService=game:GetService("TweenService")
local cast=workspace:WaitForChild("UsariLife"):WaitForChild("Characters"):WaitForChild("Residents")
for _,resident in ipairs(cast:GetChildren()) do
 task.spawn(function()
  local arm=resident:WaitForChild("WorkingArm");local original=arm.CFrame;local cycle=0
  while resident.Parent do
   cycle+=1;resident:SetAttribute("RoutineCycles",cycle);resident:SetAttribute("RoutineState","Working")
   local drops=resident:FindFirstChild("WaterDrops",true);if drops then drops.Rate=12 end
   local tween=TweenService:Create(arm,TweenInfo.new(1.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,3,true),{CFrame=original*CFrame.Angles(-.45,0,.15)})
   tween:Play();tween.Completed:Wait()
   if drops then drops.Rate=0 end
   resident:SetAttribute("RoutineState","Resting");task.wait(3+cycle%3)
  end
 end)
end
