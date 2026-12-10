local world=workspace.UsariLife.World
local function height(x,z) return 10+3*math.sin(x/100)*math.cos(z/95)+2*math.sin(z/55)+95*math.exp(-((x+320)^2/10000+(z+260)^2/8000)) end
local function mark(o,id) o:SetAttribute("VerificationStatus","UNVERIFIED");o:SetAttribute("FeatureId",id or o.Name) end
local function part(parent,name,size,cf,color,mat)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.CFrame=cf;p.Anchored=true;p.Color=color;p.Material=mat or Enum.Material.Concrete;p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth;p.Parent=parent;return p
end
local points={{-300,20},{-205,10},{-135,24},{-65,32},{0,20},{70,35},{145,25},{200,0},{280,-12},{360,18},{440,-8},{520,12},{600,0}}
local function roadSegment(a,b,width,mat,parent)
 local length=(Vector2.new(a[1],a[2])-Vector2.new(b[1],b[2])).Magnitude
 local count=math.ceil(length/12)
 for i=1,count do
  local t0=(i-1)/count;local t1=i/count
  local x0=a[1]+(b[1]-a[1])*t0;local z0=a[2]+(b[2]-a[2])*t0
  local x1=a[1]+(b[1]-a[1])*t1;local z1=a[2]+(b[2]-a[2])*t1
  local p0=Vector3.new(x0,height(x0,z0)+.35,z0);local p1=Vector3.new(x1,height(x1,z1)+.35,z1)
  part(parent,"Surface",Vector3.new(width,.6,(p1-p0).Magnitude+.6),CFrame.lookAt((p0+p1)/2,p1),mat==Enum.Material.Asphalt and Color3.fromRGB(92,90,81) or Color3.fromRGB(159,137,96),mat)
 end
end
local main=Instance.new("Model");main.Name="ROAD_MAIN_PROVISIONAL";mark(main);main.Parent=world.Roads
local access=Instance.new("Model");access.Name="ROAD_HOME_ACCESS";mark(access);access.Parent=world.Roads
for i=1,#points-1 do roadSegment(points[i],points[i+1],i<8 and 13 or 9,i<8 and Enum.Material.Asphalt or Enum.Material.Ground,i<8 and main or access) end
local data={{id="HOUSE_01",x=-150,z=-70,yaw=10,w=22,h=11,d=19,variant=1},{id="HOUSE_02",x=-104,z=-86,yaw=-8,w=24,h=12,d=21,variant=2},{id="HOUSE_03",x=-58,z=-66,yaw=15,w=26,h=13,d=23,variant=3},{id="HOUSE_04",x=-165,z=-18,yaw=30,w=28,h=11,d=19,variant=4},{id="HOUSE_05",x=-112,z=-25,yaw=-5,w=22,h=12,d=21,variant=5},{id="HOUSE_06",x=-62,z=-12,yaw=8,w=24,h=13,d=23,variant=6},{id="HOUSE_07",x=-130,z=65,yaw=175,w=26,h=11,d=19,variant=7},{id="HOUSE_08",x=-82,z=74,yaw=190,w=28,h=12,d=21,variant=8},{id="HOUSE_09",x=-34,z=90,yaw=170,w=22,h=13,d=23,variant=9},{id="HOUSE_10",x=-150,z=118,yaw=160,w=24,h=11,d=19,variant=10},{id="HOUSE_11",x=-95,z=130,yaw=182,w=26,h=12,d=21,variant=11},{id="HOUSE_12",x=-43,z=142,yaw=195,w=28,h=13,d=23,variant=12},{id="HOUSE_13",x=35,z=-65,yaw=-10,w=22,h=11,d=19,variant=13},{id="HOUSE_14",x=82,z=-75,yaw=12,w=24,h=12,d=21,variant=14},{id="HOUSE_15",x=137,z=-62,yaw=-18,w=26,h=13,d=23,variant=15},{id="HOUSE_16",x=28,z=-17,yaw=8,w=28,h=11,d=19,variant=16},{id="HOUSE_17",x=80,z=-22,yaw=-5,w=22,h=12,d=21,variant=17},{id="HOUSE_18",x=142,z=-12,yaw=18,w=24,h=13,d=23,variant=18},{id="HOUSE_19",x=30,z=76,yaw=175,w=26,h=11,d=19,variant=19},{id="HOUSE_20",x=82,z=85,yaw=190,w=28,h=12,d=21,variant=20},{id="HOUSE_21",x=137,z=65,yaw=165,w=22,h=13,d=23,variant=21},{id="HOUSE_22",x=143,z=123,yaw=182,w=24,h=11,d=19,variant=22},{id="HOME_SEPARATE_01",x=600,z=0,yaw=90,w=32,h=15,d=27,variant=24}}
local palette={Color3.fromRGB(203,182,143),Color3.fromRGB(178,104,72),Color3.fromRGB(223,211,175),Color3.fromRGB(155,182,176),Color3.fromRGB(209,172,134),Color3.fromRGB(196,198,183)}
for _,f in ipairs(data) do
 local m=world.Residential:FindFirstChild(f.id)
 if not m then m=Instance.new("ProceduralModel");m.Name=f.id;m.Parent=world.Residential end
 local y=height(f.x,f.z)+.3
 m.Size=Vector3.new(f.w,f.h,f.d);m:SetAttribute("Variant",f.variant)
 m:SetAttribute("WallColor",palette[(f.variant-1)%#palette+1]);m:SetAttribute("RoofColor",f.variant%4==0 and Color3.fromRGB(154,151,137) or Color3.fromRGB(120+f.variant%5*9,58+f.variant%3*10,39))
 mark(m,f.id);m:SetAttribute("StudsPerMetre",2)
 m.Generator=game.ServerStorage.UsariLifeAssets.Buildings.HouseGenerator
 local cf=CFrame.new(f.x,y,f.z)*CFrame.Angles(0,math.rad(f.yaw),0);m:PivotTo(cf);m:WaitForGenerationAsync()
 assert(m.GenerationError=="",m.GenerationError)
 -- Independent thin footing supports the shell without flattening all surrounding terrain.
 part(world.Terrain,f.id.."_Footing",Vector3.new(f.w+3,3,f.d+3),cf*CFrame.new(0,-1,0),Color3.fromRGB(125,115,93),Enum.Material.Concrete)
 local gate=cf:PointToWorldSpace(Vector3.new(0,0,f.d/2+20))
 local nearest=points[1];local dist=math.huge
 for _,p in ipairs(points) do local dd=(Vector2.new(gate.X,gate.Z)-Vector2.new(p[1],p[2])).Magnitude;if dd<dist then dist=dd;nearest=p end end
 local lane=Instance.new("Model");lane.Name=f.id.."_Lane";mark(lane);lane.Parent=world.Roads
 roadSegment({gate.X,gate.Z},nearest,6,Enum.Material.Ground,lane)
 task.wait()
end
local anchor=Instance.new("Part");anchor.Name="CLUSTER_EDGE_ANCHOR";anchor.Size=Vector3.one;anchor.Transparency=1;anchor.CanCollide=false;anchor.Anchored=true;anchor.Position=Vector3.new(200,height(200,0),0);mark(anchor);anchor.Parent=world.Landmarks
local school=Instance.new("Model");school.Name="SCHOOL_01";mark(school);school.Parent=world.Facilities
local sx,sz=-70,-180;local sy=height(sx,sz)+.5
local function sp(n,s,p,c,m) return part(school,n,s,CFrame.new(sx+p.X,sy+p.Y,sz+p.Z),c,m) end
sp("Foundation",Vector3.new(80,2,35),Vector3.new(0,0,0),Color3.fromRGB(155,142,115))
sp("SchoolBlock",Vector3.new(76,15,27),Vector3.new(0,8,-3),Color3.fromRGB(231,203,140))
sp("LowerPaintBand",Vector3.new(77,4,28),Vector3.new(0,3,-3),Color3.fromRGB(142,64,45))
sp("Roof",Vector3.new(82,1,35),Vector3.new(0,16,-2),Color3.fromRGB(143,149,139))
sp("Veranda",Vector3.new(82,1,10),Vector3.new(0,.5,16),Color3.fromRGB(174,159,126))
for i=-3,3 do
 sp("Column",Vector3.new(1,14,1),Vector3.new(i*12,8,20),Color3.fromRGB(232,218,172))
 if i%2==0 then sp("Door",Vector3.new(5,9,.6),Vector3.new(i*10,5.5,11),Color3.fromRGB(43,82,94)) else sp("Window",Vector3.new(6,5,.6),Vector3.new(i*10,9,11),Color3.fromRGB(61,100,106)) end
end
sp("Canopy",Vector3.new(84,1,12),Vector3.new(0,15.5,16),Color3.fromRGB(178,77,45))
local sign=sp("SchoolSign",Vector3.new(32,3,.5),Vector3.new(0,13,22),Color3.fromRGB(244,225,162))
local gui=Instance.new("SurfaceGui");gui.Face=Enum.NormalId.Front;gui.Parent=sign
local label=Instance.new("TextLabel");label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=1;label.Text="USARI LIFE PRIMARY SCHOOL";label.TextColor3=Color3.fromRGB(41,63,52);label.TextScaled=true;label.Parent=gui
sp("Playground",Vector3.new(88,.4,48),Vector3.new(0,0,48),Color3.fromRGB(169,148,98),Enum.Material.Ground)
for _,xx in ipairs({-27,27}) do
 for _,zz in ipairs({-6,6}) do sp("GoalPost",Vector3.new(.5,7,.5),Vector3.new(xx,4,48+zz),Color3.fromRGB(227,223,204),Enum.Material.Metal) end
 sp("GoalBar",Vector3.new(.5,.5,12),Vector3.new(xx,7.5,48),Color3.fromRGB(227,223,204),Enum.Material.Metal)
end
sp("Flagpole",Vector3.new(.4,25,.4),Vector3.new(-36,13,27),Color3.fromRGB(173,176,169),Enum.Material.Metal)
for i,c in ipairs({Color3.fromRGB(225,132,54),Color3.fromRGB(235,230,215),Color3.fromRGB(56,121,67)}) do sp("FlagStripe",Vector3.new(7,1.3,.15),Vector3.new(-32.5,25-i*1.3,27),c,Enum.Material.Fabric) end
local schoolroad=Instance.new("Model");schoolroad.Name="SCHOOL_ACCESS";mark(schoolroad);schoolroad.Parent=world.Roads
roadSegment({-70,-108},{-15,-100},8,Enum.Material.Ground,schoolroad);roadSegment({-15,-100},{0,20},8,Enum.Material.Ground,schoolroad)
local spawn=world:FindFirstChild("DevelopmentSpawn");if spawn then spawn.Position=Vector3.new(0,height(0,20)+1,20);spawn.Transparency=1;spawn.CanCollide=false end
return {houses=#world.Residential:GetChildren(),school=school:GetFullName(),roadParts=#world.Roads:GetDescendants()}
