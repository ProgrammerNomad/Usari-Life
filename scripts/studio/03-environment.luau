local world=workspace.UsariLife.World
local function height(x,z) return 12+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55)+95*math.exp(-((x+320)^2/10000+(z+260)^2/8000)) end
local function part(parent,name,size,cf,color,mat,shape)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.CFrame=cf;p.Anchored=true;p.Material=mat or Enum.Material.Grass;p.Color=color;p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth;if shape then p.Shape=shape end;p.Parent=parent;return p
end
local function model(parent,name) local m=Instance.new("Model");m.Name=name;m:SetAttribute("VerificationStatus","UNVERIFIED");m:SetAttribute("FeatureId",name);m.Parent=parent;return m end
for _,p in ipairs(world.Roads:GetDescendants()) do if p:IsA("BasePart") then p.Size+=Vector3.new(0,2.4,0);p.Position+=Vector3.new(0,1.5,0) end end
for _,m in ipairs(world.Residential:GetChildren()) do m:PivotTo(m:GetPivot()+Vector3.new(0,3,0)) end
for _,p in ipairs(world.Terrain:GetChildren()) do if p:IsA("BasePart") then p.Size+=Vector3.new(0,3,0);p.Position+=Vector3.new(0,1.5,0) end end
world.Facilities.SCHOOL_01:PivotTo(world.Facilities.SCHOOL_01:GetPivot()+Vector3.new(0,3,0))
local fields={{-300,110,100,100},{-320,-75,95,100},{-170,-275,100,90},{-35,-290,120,100},{140,-275,115,95},{285,-200,110,105},{425,-200,100,110},{565,-180,120,100},{710,-130,95,110},{300,145,110,110},{445,155,110,100},{590,155,100,100},{720,150,90,110},{-65,220,95,45}}
local colors={Color3.fromRGB(91,111,44),Color3.fromRGB(122,136,54),Color3.fromRGB(153,139,69),Color3.fromRGB(68,103,47)}
for i,f in ipairs(fields) do
 local m=model(world.Terrain,string.format("FIELD_%02d",i))
 local x,z,w,d=table.unpack(f)
 for row=1,math.floor(w/6) do
  local xx=x-w/2+row*6
  for col=1,math.ceil(d/20) do
   local zz=z-d/2+(col-.5)*20
   local pp=part(m,"CropRow",Vector3.new(4.5,.8,19),CFrame.new(xx,height(xx,zz)+.5,zz),colors[(i-1)%4+1],i%4==0 and Enum.Material.Ground or Enum.Material.Grass)
   pp.CanCollide=false
  end
 end
 task.wait()
end
local rng=Random.new(310)
local trunks=Color3.fromRGB(102,78,48)
local trees=0
for i=1,240 do
 local x=rng:NextNumber(-430,760);local z=rng:NextNumber(-390,390)
 local river=math.abs(z-(300+22*math.sin(x/140)))
 local p1=((x-100)/56)^2+((z+145)/44)^2
 local p2=((x+180)/50)^2+((z-165)/42)^2
 local clear=river>35 and p1>1 and p2>1
 for _,m in ipairs(world.Residential:GetChildren()) do local p=m:GetPivot().Position;if (Vector2.new(x,z)-Vector2.new(p.X,p.Z)).Magnitude<38 then clear=false;break end end
 if math.abs(x+70)<65 and math.abs(z+165)<70 then clear=false end
 for _,p in ipairs(world.Roads:GetDescendants()) do if p:IsA("BasePart") and (Vector2.new(x,z)-Vector2.new(p.Position.X,p.Position.Z)).Magnitude<13 then clear=false;break end end
 for _,f in ipairs(fields) do if math.abs(x-f[1])<f[3]/2 and math.abs(z-f[2])<f[4]/2 then clear=false;break end end
 if clear then
  trees+=1;local m=model(world.Vegetation,string.format("TREE_%03d",trees));local y=height(x,z);local ht=rng:NextNumber(12,23)
  part(m,"Trunk",Vector3.new(2,ht,2),CFrame.new(x,y+ht/2,z),trunks,Enum.Material.Wood)
  for j=1,4 do
   local size=rng:NextNumber(10,17)
   local leaf=part(m,"Crown",Vector3.new(size,size*.8,size),CFrame.new(x+rng:NextNumber(-5,5),y+ht+rng:NextNumber(-2,5),z+rng:NextNumber(-5,5)),Color3.fromRGB(rng:NextInteger(54,82),rng:NextInteger(95,126),rng:NextInteger(38,60)),Enum.Material.Grass,Enum.PartType.Ball);leaf.CanCollide=false
  end
 end
 if i%30==0 then task.wait() end
end
-- Riverbank and pond-edge shrubs, never in lanes.
for i=1,65 do
 local x=-420+i*18;local z=300+22*math.sin(x/140)+(i%2==0 and 36 or -36)
 local m=model(world.Vegetation,string.format("BANK_BUSH_%02d",i))
 local p=part(m,"Foliage",Vector3.new(6,4,5),CFrame.new(x,height(x,z)+1.5,z),Color3.fromRGB(79,112,49),Enum.Material.Grass,Enum.PartType.Ball);p.CanCollide=false
end
for i=1,20 do
 local angle=i*2.399;local radius=35+i%5*9;local x=-320+math.cos(angle)*radius;local z=-260+math.sin(angle)*radius
 local p=part(world.Landmarks.MOUNTAIN_01,"Rock",Vector3.new(12+i%4,8+i%3,13),CFrame.new(x,height(x,z),z)*CFrame.Angles(i*.3,i,0),Color3.fromRGB(117,119,109),Enum.Material.Rock,Enum.PartType.Ball)
end
-- Small riverside footbridge, clear of the village road network.
local bridge=model(world.Landmarks,"BRIDGE_PROVISIONAL")
local bx,bz=-240,300+22*math.sin(-240/140)
part(bridge,"Deck",Vector3.new(9,1,68),CFrame.new(bx,16,bz),Color3.fromRGB(128,105,74),Enum.Material.WoodPlanks)
for _,xx in ipairs({bx-4.5,bx+4.5}) do
 part(bridge,"Rail",Vector3.new(.5,.6,68),CFrame.new(xx,20,bz),Color3.fromRGB(102,86,62),Enum.Material.Wood)
 for j=-3,3 do part(bridge,"Post",Vector3.new(.7,4,.7),CFrame.new(xx,18,bz+j*10),Color3.fromRGB(102,86,62),Enum.Material.Wood) end
end
local spawn=world:FindFirstChild("DevelopmentSpawn");if spawn then spawn.Position=Vector3.new(0,height(0,20)+2,20) end
-- Mark every generated instance; the prototype never claims geographic verification.
for _,o in ipairs(world:GetDescendants()) do if o~=spawn then o:SetAttribute("VerificationStatus","UNVERIFIED") end end
return {trees=trees,fields=#fields,parts=(function() local n=0 for _,o in ipairs(world:GetDescendants()) do if o:IsA("BasePart") then n+=1 end end return n end)()}
