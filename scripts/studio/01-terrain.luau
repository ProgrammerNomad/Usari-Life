local world=workspace.UsariLife.World
for _,name in ipairs({"Terrain","Roads","Residential","Facilities","WaterBodies","Vegetation","Landmarks"}) do
 assert(not world:FindFirstChild(name),"Existing folder: "..name)
 local f=Instance.new("Folder");f.Name=name;f:SetAttribute("VerificationStatus","UNVERIFIED");f.Parent=world
end
world:SetAttribute("PrototypeVersion","0.1")
world:SetAttribute("VerificationStatus","UNVERIFIED")
world:SetAttribute("StudsPerMetre",2)
local terrain=workspace.Terrain
local function height(x,z)
 return 10+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55)+95*math.exp(-((x+320)^2/10000+(z+260)^2/8000))
end
for x0=-480,768,32 do
 local region=Region3.new(Vector3.new(x0,-32,-448),Vector3.new(x0+32,160,448)):ExpandToGrid(4)
 local materials,occupancies={},{}
 for ix=1,8 do
  materials[ix]={};occupancies[ix]={}
  local x=x0+(ix-.5)*4
  for iy=1,48 do
   materials[ix][iy]={};occupancies[ix][iy]={}
   local y=-32+(iy-.5)*4
   for iz=1,224 do
    local z=-448+(iz-.5)*4
    local h=height(x,z)
    local river=math.abs(z-(300+22*math.sin(x/140)))
    local p1=math.sqrt(((x-100)/46)^2+((z+145)/34)^2)
    local p2=math.sqrt(((x+180)/40)^2+((z-165)/32)^2)
    local water=river<25 or p1<1 or p2<1
    if water then h=-3 end
    local mat=Enum.Material.Grass
    if h>45 then mat=Enum.Material.Rock elseif river<33 or p1<1.17 or p2<1.18 then mat=Enum.Material.Ground end
    local occ=math.clamp((h-(y-2))/4,0,1)
    if occ==0 and water and y<8 then mat=Enum.Material.Water;occ=math.clamp((8-(y-2))/4,0,1) end
    if occ==0 then mat=Enum.Material.Air end
    materials[ix][iy][iz]=mat;occupancies[ix][iy][iz]=occ
   end
  end
 end
 terrain:WriteVoxels(region,4,materials,occupancies)
 task.wait()
end
terrain.WaterColor=Color3.fromRGB(48,105,96);terrain.WaterTransparency=.32;terrain.WaterReflectance=.22;terrain.WaterWaveSize=.15;terrain.WaterWaveSpeed=9
local l=game.Lighting;l.ClockTime=15;l.Brightness=2.5;l.Ambient=Color3.fromRGB(100,106,113);l.OutdoorAmbient=Color3.fromRGB(135,141,130)
l.Atmosphere.Density=.22;l.Atmosphere.Haze=1.1;l.Bloom.Intensity=.15
for _,v in ipairs({{"POND_01",100,8,-145},{"POND_02",-180,8,165},{"RIVER_01",100,8,300},{"MOUNTAIN_01",-320,height(-320,-260),-260}}) do
 local m=Instance.new("Model");m.Name=v[1];m.WorldPivot=CFrame.new(v[2],v[3],v[4]);m:SetAttribute("FeatureId",v[1]);m:SetAttribute("VerificationStatus","UNVERIFIED");m.Parent=v[1]=="MOUNTAIN_01" and world.Landmarks or world.WaterBodies
end
return "Bounded terrain, water and hill complete"
