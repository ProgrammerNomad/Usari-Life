-- Explicit edit-time v0.2 -> v0.3 migration. Fictional geometry, director-reported topology.
local w=workspace.UsariLife.World
assert(w:GetAttribute("PrototypeVersion")=="0.2","Expected v0.2")
local function base(x,z) return 10+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55) end
local function rx(z) return 2000+20*math.sin(z/160) end
local cx=rx(1000)
local function branchDist(x,z)
 local t=math.clamp(((x-1100)*(cx-1100)+(z-1250)*(-250))/((cx-1100)^2+250^2),0,1)
local branch=Vector2.new(x-(1100+(cx-1100)*t),z-(1250-250*t)).Magnitude
 -- Broad open outlet overlaps the reservoir interior and the tributary channel.
 local u=math.clamp(((x-950)*200+(z-1200)*36)/(200^2+36^2),0,1)
 local outlet=Vector2.new(x-(950+200*u),z-(1200+36*u)).Magnitude
 return math.min(branch,outlet)
end
local function writeRegion(xmin,xmax,zmin,zmax,ymax,sample)
 for x0=xmin,xmax-32,32 do
  local m,o={},{}
  for ix=1,8 do
   m[ix]={};o[ix]={};local x=x0+(ix-.5)*4
   for iy=1,(ymax+24)/4 do
    m[ix][iy]={};o[ix][iy]={};local y=-24+(iy-.5)*4
    for iz=1,(zmax-zmin)/4 do
     local z=zmin+(iz-.5)*4;local ground,water,mat=sample(x,z)
     local occ=math.clamp((ground-y+2)/4,0,1)
     if occ==0 and water and y<water+2 then mat=Enum.Material.Water;occ=math.clamp((water-y+2)/4,0,1) end
     if occ==0 then mat=Enum.Material.Air end
     m[ix][iy][iz]=mat;o[ix][iy][iz]=occ
    end
   end
  end
  local region=Region3.new(Vector3.new(x0,-24,zmin),Vector3.new(x0+32,ymax,zmax))
  -- Explicitly remove prior solid occupancy before replacing it with liquid.
  workspace.Terrain:FillBlock(region.CFrame,region.Size,Enum.Material.Air)
  workspace.Terrain:WriteVoxels(region,4,m,o)
  task.wait()
 end
end
-- Large open reservoir with an unobstructed outlet into the existing side tributary.
writeRegion(640,1248,960,1472,32,function(x,z)
 local d=math.sqrt(((x-900)/220)^2+((z-1200)/150)^2)
 local channel=branchDist(x,z)
 local wet=d<1 or channel<24
 return wet and -4 or base(x,z),wet and 8 or nil,(d<1.12 or channel<34) and Enum.Material.Ground or Enum.Material.Grass
end)
local function mountainHeight(x,z)
 return base(x,z)+125*math.exp(-((x-2190)^2/23000+(z+850)^2/26000))+45*math.exp(-((x-2320)^2/13000+(z+680)^2/16000))
end
-- Source valley descends to existing river water elevation at z=-448.
writeRegion(1696,2432,-1120,-448,176,function(x,z)
 local y=mountainHeight(x,z);local progress=math.clamp((-z-448)/492,0,1)
 local waterLevel=8+28*progress
 local dist=math.abs(x-rx(z));local width=24-12*progress
 local spring=((x-rx(-940))/24)^2+((z+940)/26)^2<1
 local wet=(z>=-940 and dist<width) or spring
 if wet then y=waterLevel-8 end
 return y,wet and waterLevel or nil,(y>42 and Enum.Material.Rock) or (dist<width+9 and Enum.Material.Ground or Enum.Material.Grass)
end)
local function marker(parent,name,pos,role)
 local m=Instance.new("Model");m.Name=name;m.WorldPivot=CFrame.new(pos);m:SetAttribute("FeatureId",name);m:SetAttribute("VerificationStatus","UNVERIFIED");m:SetAttribute("Role",role);m.Parent=parent;return m
end
marker(w.WaterBodies,"RESERVOIR_01",Vector3.new(900,8,1200),"Director-reported open talab/bandha source; shape and size fictional")
marker(w.WaterBodies,"RIVER_SOURCE_01",Vector3.new(rx(-940),36,-940),"Mountain-side source, provisional")
local mountain=marker(w.Landmarks,"MOUNTAIN_SOURCE_01",Vector3.new(2190,mountainHeight(2190,-850),-850),"Upstream source mountain; existing village hill retained")
local rockTemplate=w.Landmarks.MOUNTAIN_01:FindFirstChildWhichIsA("BasePart")
for i=1,18 do
 local angle=i*2.399;local x=2190+math.cos(angle)*(35+i*4);local z=-850+math.sin(angle)*(35+i*3)
 local p=rockTemplate:Clone();p.Name="SourceRock";p.CFrame=CFrame.new(x,mountainHeight(x,z),z)*CFrame.Angles(i*.3,i,0);p.Parent=mountain
end
w.WaterBodies.RIVER_01:SetAttribute("SourceFeatureId","RIVER_SOURCE_01")
w.WaterBodies.RIVER_02:SetAttribute("SourceFeatureId","RESERVOIR_01")
-- Bank-following approach then three deliberate bends to the home gate.
local points={}
for z=0,700,50 do table.insert(points,{rx(z)-60,z}) end
local bankEnd=points[#points]
table.insert(points,{1830,700}) -- Turn 1: away from river
table.insert(points,{1830,850}) -- Turn 2
table.insert(points,{1783.5,850}) -- Turn 3: towards east-facing home gate
local road=Instance.new("Model");road.Name="ROAD_HOME_ACCESS";road:SetAttribute("VerificationStatus","UNVERIFIED");road:SetAttribute("BendsAfterBankSegment",3)
for k=1,#points-1 do
 local a,b=points[k],points[k+1];local count=math.ceil((Vector2.new(a[1],a[2])-Vector2.new(b[1],b[2])).Magnitude/12)
 for i=1,count do
  local function pos(t) local x=a[1]+(b[1]-a[1])*t;local z=a[2]+(b[2]-a[2])*t;return Vector3.new(x,base(x,z)+1.85,z) end
  local p0,p1=pos((i-1)/count),pos(i/count)
  local p=Instance.new("Part");p.Name="Surface";p.Size=Vector3.new(9,3,(p1-p0).Magnitude+1);p.CFrame=CFrame.lookAt((p0+p1)/2,p1);p.Anchored=true;p.Material=Enum.Material.Ground;p.Color=Color3.fromRGB(159,137,96);p:SetAttribute("VerificationStatus","UNVERIFIED");p.Parent=road
 end
end
w.Roads.ROAD_HOME_ACCESS:Destroy();road.Parent=w.Roads
local home=w.Residential.HOME_SEPARATE_01;local old=home:GetPivot();local new=CFrame.new(1750,base(1750,850)+3,850)*old.Rotation
local delta=new*old:Inverse();home:PivotTo(new)
local footing=w.Terrain.HOME_SEPARATE_01_Footing;footing.CFrame=delta*footing.CFrame
for _,p in ipairs(workspace.UsariLife.InteractiveObjects:GetChildren()) do if p.Name=="HomeEntryStep" then p.CFrame=delta*p.CFrame end end
-- Relocate only generated trees that now collide with the new home or route.
local moved=0
for _,tree in ipairs(w.Vegetation:GetChildren()) do
 if tree.Name:match("^EAST_TREE_") then
  local pos=tree:GetPivot().Position;local bad=(Vector2.new(pos.X-1750,pos.Z-850)).Magnitude<60
  for _,point in ipairs(points) do if (Vector2.new(pos.X-point[1],pos.Z-point[2])).Magnitude<28 then bad=true end end
  if bad then moved+=1;local x,z=1580+moved*22,650;local bb,sz=tree:GetBoundingBox();local offset=tree:GetPivot().Y-(bb.Y-sz.Y/2);tree:PivotTo(CFrame.new(x,base(x,z)+offset,z)*tree:GetPivot().Rotation) end
 end
end
-- Remove shoreline collisions by relocating generated trees onto dry land.
for _,tree in ipairs(w.Vegetation:GetChildren()) do
 if tree.Name:match("^EAST_TREE_") then
  local p=tree:GetPivot().Position
  if ((p.X-900)/245)^2+((p.Z-1200)/175)^2<1 or branchDist(p.X,p.Z)<38 then
   local bb,sz=tree:GetBoundingBox();local offset=tree:GetPivot().Y-(bb.Y-sz.Y/2)
   tree:PivotTo(CFrame.new(p.X,base(p.X,900)+offset,900)*tree:GetPivot().Rotation)
  end
 end
end
w:SetAttribute("PrototypeVersion","0.3")
return {version="0.3",home=tostring(new.Position),bankEnd=bankEnd,points=points,relocatedTrees=moved}
