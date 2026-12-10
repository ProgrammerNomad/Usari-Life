-- Set dirt junction surfaces just below the asphalt where their footprints overlap.
local w=workspace.UsariLife.World
local highways={}
for _,name in ipairs({"ROAD_MAIN_PROVISIONAL","ROAD_EAST_MAIN"}) do
 for _,p in ipairs(w.Roads[name]:GetChildren()) do if p:IsA("BasePart") and p.Name=="Surface" then table.insert(highways,p) end end
end
local adjusted=0
for _,p in ipairs(w.Roads:GetDescendants()) do
 if p:IsA("BasePart") and p.Name=="Surface" and p.Material==Enum.Material.Ground then
  local lower=0
  for _,a in ipairs(highways) do
   if (p.Position-a.Position).Magnitude<(p.Size.Magnitude+a.Size.Magnitude)/2 then
    for ix=-2,2 do for iz=-2,2 do
     local point=p.CFrame:PointToWorldSpace(Vector3.new(ix*p.Size.X/4,p.Size.Y/2,iz*p.Size.Z/4))
     local q=a.CFrame:PointToObjectSpace(point)
     if math.abs(q.X)<=a.Size.X/2 and math.abs(q.Z)<=a.Size.Z/2 then
      lower=math.max(lower,(q.Y-a.Size.Y/2+.1)/a.CFrame.UpVector.Y)
     end
    end end
   end
  end
  if lower>.01 then p.CFrame+=Vector3.new(0,-lower,0);adjusted+=1 end
 end
end
return {junctionSegmentsAdjusted=adjusted}
