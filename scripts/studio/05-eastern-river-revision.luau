-- Provisional v0.2: authored topology from director statements, never traced imagery.
local w=workspace.UsariLife.World
assert(w:GetAttribute("PrototypeVersion")=="0.1","Run only against v0.1 checkpoint")
local terrain=workspace.Terrain
local function h(x,z) return 10+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55)+95*math.exp(-((x+320)^2/10000+(z+260)^2/8000)) end
local function riverX(z) return 2000+20*math.sin(z/160) end
local cx=riverX(1000)
local function waterDistance(x,z)
 local main=math.abs(x-riverX(z))
 local t=math.clamp(((x-1100)*(cx-1100)+(z-1250)*(-250))/((cx-1100)^2+250^2),0,1)
 local branch=Vector2.new(x-(1100+(cx-1100)*t),z-(1250-250*t)).Magnitude
 return math.min(main,branch)
end
local function region(xmin,xmax,zmin,zmax,water)
 for x0=xmin,xmax-32,32 do
  local m,o={},{}
  for ix=1,8 do
   m[ix]={};o[ix]={};local x=x0+(ix-.5)*4
   for iy=1,14 do
    m[ix][iy]={};o[ix][iy]={};local y=-24+(iy-.5)*4
    for iz=1,(zmax-zmin)/4 do
     local z=zmin+(iz-.5)*4;local dist=water and waterDistance(x,z) or 9999
     local ht=dist<24 and -3 or h(x,z);local mat=dist<34 and Enum.Material.Ground or Enum.Material.Grass
     local occ=math.clamp((ht-y+2)/4,0,1)
     if occ==0 and dist<24 and y<8 then mat=Enum.Material.Water;occ=math.clamp((8-y+2)/4,0,1) end
     if occ==0 then mat=Enum.Material.Air end
     m[ix][iy][iz]=mat;o[ix][iy][iz]=occ
    end
   end
  end
  terrain:WriteVoxels(Region3.new(Vector3.new(x0,-24,zmin),Vector3.new(x0+32,32,zmax)),4,m,o)
  task.wait()
 end
end
-- Restore only the old authored river strip; retain ponds and village hill.
region(-480,800,240,360,false)
region(800,2432,-448,1408,true)
for _,v in ipairs(w.Vegetation:GetChildren()) do if v.Name:match("^BANK_BUSH_") then v:Destroy() end end
w.Landmarks.BRIDGE_PROVISIONAL:Destroy()
w.Roads.ROAD_HOME_ACCESS:Destroy()
local home=w.Residential.HOME_SEPARATE_01
local old=home:GetPivot();local new=CFrame.new(1750,h(1750,250)+3,250)*old.Rotation
local delta=new*old:Inverse();home:PivotTo(new)
home:SetAttribute("Represents","Director home / HOME-001")
local footing=w.Terrain.HOME_SEPARATE_01_Footing;footing.CFrame=delta*footing.CFrame
for _,p in ipairs(workspace.UsariLife.InteractiveObjects:GetChildren()) do
 if p.Name=="HomeEntryStep" then p.CFrame=delta*p.CFrame end
end
local function model(parent,name)
 local m=Instance.new("Model");m.Name=name;m:SetAttribute("VerificationStatus","UNVERIFIED");m.Parent=parent;return m
end
local function part(m,name,size,cf,mat,color)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.CFrame=cf;p.Anchored=true;p.Material=mat;p.Color=color;p:SetAttribute("VerificationStatus","UNVERIFIED");p.Parent=m;return p
end
local function road(name,points,width,mat)
 local m=model(w.Roads,name)
 for k=1,#points-1 do
  local a,b=points[k],points[k+1];local count=math.ceil((Vector2.new(a[1],a[2])-Vector2.new(b[1],b[2])).Magnitude/16)
  for i=1,count do
   local function pos(t) local x=a[1]+(b[1]-a[1])*t;local z=a[2]+(b[2]-a[2])*t;return Vector3.new(x,h(x,z)+1.85,z) end
   local p0,p1=pos((i-1)/count),pos(i/count)
   part(m,"Surface",Vector3.new(width,3,(p1-p0).Magnitude+.8),CFrame.lookAt((p0+p1)/2,p1),mat,mat==Enum.Material.Asphalt and Color3.fromRGB(77,76,70) or Color3.fromRGB(159,137,96))
  end
  task.wait()
 end
 return m
end
road("ROAD_EAST_MAIN",{{200,0},{750,0},{1300,0},{1800,0},{1940,0},{2060,0},{2400,0}},16,Enum.Material.Asphalt)
road("ROAD_HOME_ACCESS",{{1800,0},{1810,100},{1800,220},{1790,250},{1783.5,250}},9,Enum.Material.Ground)
local bridge=model(w.Landmarks,"BRIDGE_EAST_01")
for _,z in ipairs({-9,9}) do
 part(bridge,"Rail",Vector3.new(112,1,1),CFrame.new(2000,17,z),Enum.Material.Concrete,Color3.fromRGB(155,154,143))
 for x=1948,2052,13 do part(bridge,"Post",Vector3.new(1,4,1),CFrame.new(x,15,z),Enum.Material.Concrete,Color3.fromRGB(155,154,143)) end
end
-- Existing main road surface forms the continuous bridge deck.
w.WaterBodies.RIVER_01.WorldPivot=CFrame.new(2000,8,0)
local branch=model(w.WaterBodies,"RIVER_02");branch.WorldPivot=CFrame.new(1100,8,1250)
local junction=model(w.WaterBodies,"CONFLUENCE_01");junction.WorldPivot=CFrame.new(cx,8,1000)
for _,v in ipairs({branch,junction}) do v:SetAttribute("FeatureId",v.Name) end
-- Sparse reusable greenery along the new corridor, clear of road and water.
local tree=game.ServerStorage.UsariLifeAssets.Environment.TreeTemplate
for i=1,64 do
 local z=-300+(i%8)*200;local x=900+math.floor((i-1)/8)*180
 if waterDistance(x,z)>55 and (Vector2.new(x-1750,z-250)).Magnitude>65 then
  local t=tree:Clone();t.Name=string.format("EAST_TREE_%02d",i)
  local bb,sz=t:GetBoundingBox();local pivot=t:GetPivot();local bottom=bb.Position.Y-sz.Y/2
  t:PivotTo(CFrame.new(x,h(x,z)+pivot.Position.Y-bottom,z)*pivot.Rotation);t.Parent=w.Vegetation
 end
 if i%16==0 then task.wait() end
end
for i=1,6 do
 local f=w.Terrain.FIELD_01:Clone();f.Name="EAST_FIELD_"..i
 local x=950+math.floor((i-1)/2)*300;local z=i%2==0 and 200 or -180
 local cf,sz=f:GetBoundingBox();f:PivotTo(f:GetPivot()+Vector3.new(x-cf.X,h(x,z)+.2-(cf.Y-sz.Y/2),z-cf.Z));f.Parent=w.Terrain
end
w:SetAttribute("PrototypeVersion","0.2")
return {version="0.2",home=tostring(home:GetPivot().Position),confluence=tostring(junction:GetPivot().Position),scale=2}

