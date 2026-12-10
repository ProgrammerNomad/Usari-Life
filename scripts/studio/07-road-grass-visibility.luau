-- Edit-time road visibility repair. Repaint only grass under authored transport/hardscape footprints.
local w=workspace.UsariLife.World
local terrain=workspace.Terrain
local surfaces={}
for _,p in ipairs(w.Roads:GetDescendants()) do
 if p:IsA("BasePart") and p.Name=="Surface" then table.insert(surfaces,p) end
end
for _,p in ipairs(w.Residential:GetDescendants()) do
 if p:IsA("BasePart") and (p.Name=="Courtyard" or p.Name=="Veranda" or p.Name=="Plinth") then table.insert(surfaces,p) end
end
local changed=0
for n,p in ipairs(surfaces) do
 local cf,size=p.CFrame,p.Size
 local min,max=Vector3.new(math.huge,math.huge,math.huge),Vector3.new(-math.huge,-math.huge,-math.huge)
 for _,sx in ipairs({-1,1}) do for _,sz in ipairs({-1,1}) do
  local v=cf:PointToWorldSpace(Vector3.new(sx*(size.X/2+5),0,sz*(size.Z/2+5)))
  min=Vector3.new(math.min(min.X,v.X),p.Position.Y-12,math.min(min.Z,v.Z))
  max=Vector3.new(math.max(max.X,v.X),p.Position.Y+6,math.max(max.Z,v.Z))
 end end
 local region=Region3.new(min,max):ExpandToGrid(4)
 local data=terrain:ReadVoxelChannels(region,4,{"SolidMaterial"})
 local origin=region.CFrame.Position-region.Size/2
 local dirty=false
 for x=1,data.Size.X do for z=1,data.Size.Z do
  local world=origin+Vector3.new((x-.5)*4,0,(z-.5)*4)
  local q=cf:PointToObjectSpace(Vector3.new(world.X,p.Position.Y,world.Z))
  if math.abs(q.X)<=size.X/2+4 and math.abs(q.Z)<=size.Z/2+4 then
   for y=1,data.Size.Y do
    local mat=data.SolidMaterial[x][y][z]
    if mat==Enum.Material.Grass or mat==Enum.Material.LeafyGrass then
     data.SolidMaterial[x][y][z]=Enum.Material.Ground;changed+=1;dirty=true
    end
   end
  end
 end end
 -- Material-only write preserves solid and liquid occupancy and terrain height.
 if dirty then terrain:WriteVoxelChannels(region,4,{SolidMaterial=data.SolidMaterial}) end
 if n%20==0 then task.wait() end
end
local old=w.Roads:FindFirstChild("HighwayMarkings");if old then old:Destroy() end
local marks=Instance.new("Model");marks.Name="HighwayMarkings";marks:SetAttribute("VerificationStatus","UNVERIFIED")
local roadCount=0
for _,m in ipairs(w.Roads:GetChildren()) do
 local highway=m.Name=="ROAD_MAIN_PROVISIONAL" or m.Name=="ROAD_EAST_MAIN"
 local index=0
 for _,p in ipairs(m:GetChildren()) do
  if p:IsA("BasePart") and p.Name=="Surface" then
   index+=1;roadCount+=1
   p.Material=highway and Enum.Material.Asphalt or Enum.Material.Ground
   p.Color=highway and Color3.fromRGB(55,57,57) or Color3.fromRGB(155,125,81)
   if highway and index%2==0 then
    local stripe=Instance.new("Part");stripe.Name="CentreDash";stripe.Size=Vector3.new(.22,.04,math.min(5,p.Size.Z*.45))
    stripe.CFrame=p.CFrame*CFrame.new(0,p.Size.Y/2+.035,0);stripe.Anchored=true;stripe.CanCollide=false;stripe.CanTouch=false;stripe.CanQuery=false;stripe.CastShadow=false;stripe.Material=Enum.Material.SmoothPlastic;stripe.Color=Color3.fromRGB(224,218,184);stripe:SetAttribute("VerificationStatus","UNVERIFIED");stripe.Parent=marks
   end
  end
 end
end
marks.Parent=w.Roads
w:SetAttribute("RoadVisibilityRevision","0.3.1")
return {footprints=#surfaces,roadSegments=roadCount,repaintedVoxels=changed,markings=#marks:GetChildren(),terrainDecoration=terrain.Decoration}
