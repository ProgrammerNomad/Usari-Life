local w=workspace.UsariLife.World
local roads={}
for _,m in ipairs(w.Roads:GetChildren()) do for _,p in ipairs(m:GetChildren()) do if p:IsA("BasePart") and p.Name=="Surface" then table.insert(roads,p) end end end
local removed,kept=0,0
for _,cap in ipairs(w.Roads.RoadTurnJoins:GetChildren()) do
 local matches={}
 for _,p in ipairs(roads) do
  if p.Material==cap.Material and math.abs(p.Size.X-cap.Size.Y)<.1 then
   local q=p.CFrame:PointToObjectSpace(cap.Position)
   if math.abs(q.X)<.7 and math.abs(math.abs(q.Z)-(p.Size.Z/2-.4))<1 then table.insert(matches,p) end
  end
 end
 local turn=false
 for i=1,#matches do for j=i+1,#matches do
  if math.abs(matches[i].CFrame.LookVector:Dot(matches[j].CFrame.LookVector))<.996 then turn=true end
 end end
 if not turn then cap:Destroy();removed+=1
 else
  local normal=Vector3.zero
  for _,p in ipairs(matches) do normal+=p.CFrame.UpVector end
  normal=normal.Unit
  local tangent=Vector3.new(0,0,1);tangent=(tangent-normal*tangent:Dot(normal)).Unit
  cap.CFrame=CFrame.fromMatrix(cap.Position,normal,tangent,normal:Cross(tangent))
  kept+=1
 end
end
return {removedStraightJoinCaps=removed,cornerCaps=kept}
