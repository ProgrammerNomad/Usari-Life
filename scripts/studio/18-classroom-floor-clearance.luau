local s=workspace.UsariLife.World.Facilities.SCHOOL_01
workspace.Terrain:FillBlock(CFrame.new(-70,22,-183),Vector3.new(74,20,25),Enum.Material.Air)
for _,f in ipairs(workspace.UsariLife.Characters:GetChildren()) do for _,r in ipairs(f:GetChildren()) do
 if r:FindFirstChild("Hair") then r.Hair.CFrame=r.Head.CFrame*CFrame.new(0,.4*r:GetScale(),0) end
end end
return "cleared classroom terrain intrusion and lowered hair caps"