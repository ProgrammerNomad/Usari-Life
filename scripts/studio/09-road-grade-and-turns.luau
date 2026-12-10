-- v0.3.2 edit-time grading: thin road skins, rounded joins, native dirt shoulders.
local w=workspace.UsariLife.World
assert(w:GetAttribute("RoadVisibilityRevision")=="0.3.1" or w:GetAttribute("RoadVisibilityRevision")=="0.3.2","Expected road revision 0.3.x")
local previousJoins=w.Roads:FindFirstChild("RoadTurnJoins");if previousJoins then previousJoins:Destroy() end
local function ground(x,z) return 10+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55)+95*math.exp(-((x+320)^2/10000+(z+260)^2/8000)) end
local gates={}
for _,home in ipairs(w.Residential:GetChildren()) do
 if home:IsA("Model") then
  for _,p in ipairs(home:GetDescendants()) do
   if p:IsA("BasePart") and p.Name=="Courtyard" then table.insert(gates,{p=p,home=home.Name}) end
  end
 end
end
local function top(x,z,highway)
 local y=ground(x,z)+(highway and 2.1 or 2.0)
 -- Keep the existing river bridge deck and gently transition along both approaches.
 if math.abs(z)<18 and x>1870 and x<2130 then
  local blend=math.clamp(math.min((x-1870)/70,(2130-x)/70),0,1)
  y=y+(1.25*blend)
 end
 if not highway then
  for _,g in ipairs(gates) do
   local q=g.p.CFrame:PointToObjectSpace(Vector3.new(x,g.p.Position.Y,z))
   local dx=math.max(0,math.abs(q.X)-g.p.Size.X/2)
   local dz=math.max(0,math.abs(q.Z)-g.p.Size.Z/2)
   local d=math.sqrt(dx*dx+dz*dz)
   if d<18 then y=math.max(y,(g.p.Position.Y+g.p.Size.Y/2-.08)*(1-d/18)+y*d/18) end
  end
 end
 return y
end
local old=w.Roads:FindFirstChild("HighwayMarkings");if old then old:Destroy() end
local joins=Instance.new("Model");joins.Name="RoadTurnJoins";joins:SetAttribute("VerificationStatus","UNVERIFIED")
local marks=Instance.new("Model");marks.Name="HighwayMarkings";marks:SetAttribute("VerificationStatus","UNVERIFIED")
local roads={} local keys={}
for _,m in ipairs(w.Roads:GetChildren()) do
 local highway=m.Name=="ROAD_MAIN_PROVISIONAL" or m.Name=="ROAD_EAST_MAIN"
 local index=0
 for _,p in ipairs(m:GetChildren()) do
  if p:IsA("BasePart") and p.Name=="Surface" then
   index+=1
   local a=p.CFrame:PointToWorldSpace(Vector3.new(0,0,-p.Size.Z/2+.4))
   local b=p.CFrame:PointToWorldSpace(Vector3.new(0,0,p.Size.Z/2-.4))
   a=Vector3.new(a.X,top(a.X,a.Z,highway),a.Z);b=Vector3.new(b.X,top(b.X,b.Z,highway),b.Z)
   local cf=CFrame.lookAt((a+b)/2,b)
   p.Size=Vector3.new(p.Size.X,.25,(b-a).Magnitude+.8);p.CFrame=cf*CFrame.new(0,-.125,0)
   table.insert(roads,{a=a,b=b,width=p.Size.X,highway=highway,p=p})
   for _,point in ipairs({a,b}) do
    local key=m.Name..":"..math.floor(point.X+.5)..":"..math.floor(point.Z+.5)
    if not keys[key] then
     keys[key]=true
     local cap=Instance.new("Part");cap.Name="RoundedJoin";cap.Shape=Enum.PartType.Cylinder
     cap.Size=Vector3.new(.22,p.Size.X,p.Size.X);cap.CFrame=CFrame.new(point-Vector3.new(0,.16,0))*CFrame.Angles(0,0,math.pi/2)
     cap.Anchored=true;cap.Material=p.Material;cap.Color=p.Color;cap:SetAttribute("VerificationStatus","UNVERIFIED");cap.Parent=joins
    end
   end
   if highway and index%2==0 then
    local stripe=Instance.new("Part");stripe.Name="CentreDash";stripe.Size=Vector3.new(.22,.035,math.min(5,p.Size.Z*.45));stripe.CFrame=cf*CFrame.new(0,.035,0);stripe.Anchored=true;stripe.CanCollide=false;stripe.CanTouch=false;stripe.CanQuery=false;stripe.CastShadow=false;stripe.Material=Enum.Material.SmoothPlastic;stripe.Color=Color3.fromRGB(224,218,184);stripe:SetAttribute("VerificationStatus","UNVERIFIED");stripe.Parent=marks
   end
  end
 end
 task.wait()
end
joins.Parent=w.Roads;marks.Parent=w.Roads
-- Grade only authored route corridors, retaining water channels and all unrelated terrain.
local chunks={}
for _,r in ipairs(roads) do
 local pad=r.width/2+10
 for x=math.floor((math.min(r.a.X,r.b.X)-pad)/32)*32,math.floor((math.max(r.a.X,r.b.X)+pad)/32)*32,32 do
  for z=math.floor((math.min(r.a.Z,r.b.Z)-pad)/32)*32,math.floor((math.max(r.a.Z,r.b.Z)+pad)/32)*32,32 do
   local key=x..":"..z;local ch=chunks[key]
   if not ch then ch={x=x,z=z,roads={}};chunks[key]=ch end
   table.insert(ch.roads,r)
  end
 end
end
local modified=0
for _,ch in pairs(chunks) do
 local region=Region3.new(Vector3.new(ch.x,-8,ch.z),Vector3.new(ch.x+32,48,ch.z+32))
 local data=workspace.Terrain:ReadVoxelChannels(region,4,{"SolidMaterial","SolidOccupancy","LiquidOccupancy"})
 local dirty=false
 for ix=1,8 do for iz=1,8 do
  local x,z=ch.x+(ix-.5)*4,ch.z+(iz-.5)*4
  local target=nil local nearest=math.huge local hard=false
  for _,r in ipairs(ch.roads) do
   local a,b=Vector2.new(r.a.X,r.a.Z),Vector2.new(r.b.X,r.b.Z);local v=b-a
   local t=math.clamp((Vector2.new(x,z)-a):Dot(v)/v:Dot(v),0,1)
   local dist=(Vector2.new(x,z)-(a+v*t)).Magnitude;local edge=dist-r.width/2
   if edge<10 and edge<nearest then
    nearest=edge;local roadY=r.a.Y+(r.b.Y-r.a.Y)*t
    local blend=math.clamp(edge/10,0,1);blend=blend*blend*(3-2*blend)
    target=(roadY-2.35)*(1-blend)+ground(x,z)*blend;hard=edge<4
   end
  end
  local wet=false
  for iy=1,14 do if data.LiquidOccupancy[ix][iy][iz]>0 then wet=true end end
  if target and not wet then
   for iy=1,14 do
    local y=-8+(iy-.5)*4
    local occ=math.clamp((target-y+2)/4,0,1)
    data.SolidOccupancy[ix][iy][iz]=occ
    data.SolidMaterial[ix][iy][iz]=occ==0 and Enum.Material.Air or (hard and Enum.Material.Ground or data.SolidMaterial[ix][iy][iz])
    if occ>0 and data.SolidMaterial[ix][iy][iz]==Enum.Material.Air then data.SolidMaterial[ix][iy][iz]=Enum.Material.Ground end
   end
   dirty=true;modified+=1
  end
 end end
 if dirty then workspace.Terrain:WriteVoxelChannels(region,4,{SolidMaterial=data.SolidMaterial,SolidOccupancy=data.SolidOccupancy}) end
 task.wait()
end
w:SetAttribute("RoadVisibilityRevision","0.3.2")
return {roadSegments=#roads,roundedJoins=#joins:GetChildren(),gradedColumns=modified}
