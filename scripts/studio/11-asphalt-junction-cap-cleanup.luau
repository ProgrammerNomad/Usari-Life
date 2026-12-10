local w=workspace.UsariLife.World local count=0
for _,cap in ipairs(w.Roads.RoadTurnJoins:GetChildren()) do
 if cap.Material==Enum.Material.Ground then
  local overlap=false
  for _,name in ipairs({"ROAD_MAIN_PROVISIONAL","ROAD_EAST_MAIN"}) do for _,p in ipairs(w.Roads[name]:GetChildren()) do
   if p:IsA("BasePart") and p.Name=="Surface" then local q=p.CFrame:PointToObjectSpace(cap.Position);if math.abs(q.X)<p.Size.X/2+cap.Size.Y/2 and math.abs(q.Z)<p.Size.Z/2+cap.Size.Y/2 then overlap=true end end
  end end
  if overlap then cap:Destroy();count+=1 end
 end
end
return {removedDirtCapsAtAsphalt=count}
