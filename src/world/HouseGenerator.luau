--!strict
-- Shared editable Indian village shell generator. Size is footprint width, wall height, depth.
local G={}
G.Attributes={Variant=1,WallColor=Color3.fromRGB(210,186,142),RoofColor=Color3.fromRGB(135,64,40)}
function G.OnGenerate(params,target)
 local s=params.Size; local w,h,d=s.X,s.Y,s.Z
 local a=params.Attributes; local v=a.Variant
 local wall=a.WallColor; local roof=a.RoofColor
 local function part(name,size,pos,color,mat,rotation)
  local p=Instance.new("Part");p.Name=name;p.Anchored=true;p.Size=size;p.CFrame=CFrame.new(pos)*(rotation or CFrame.identity);p.Color=color;p.Material=mat or Enum.Material.SmoothPlastic;p.TopSurface=Enum.SurfaceType.Smooth;p.BottomSurface=Enum.SurfaceType.Smooth;p.Parent=target;return p
 end
 local brick=v%3==0 and Enum.Material.Brick or Enum.Material.Concrete
 part("Plinth",Vector3.new(w+2,1,d+2),Vector3.new(0,.5,0),Color3.fromRGB(117,111,96),Enum.Material.Concrete)
 part("RearWall",Vector3.new(w,h,1),Vector3.new(0,h/2+1,-d/2),wall,brick)
 part("LeftWall",Vector3.new(1,h,d),Vector3.new(-w/2,h/2+1,0),wall,brick)
 part("RightWall",Vector3.new(1,h,d),Vector3.new(w/2,h/2+1,0),wall,brick)
 local door=4.5
 for _,sign in ipairs({-1,1}) do
  part("FrontWall",Vector3.new((w-door)/2,h,1),Vector3.new(sign*(w+door)/4,h/2+1,d/2),wall,brick)
  part("WindowFrame",Vector3.new(4.5,4.8,.4),Vector3.new(sign*w*.3,h*.55+1,d/2+.55),Color3.fromRGB(225,218,189),Enum.Material.Wood)
  part("Shutter",Vector3.new(3.8,4,.45),Vector3.new(sign*w*.3,h*.55+1,d/2+.85),Color3.fromRGB(42+v*3,75+v*2,68),Enum.Material.WoodPlanks)
 end
 part("DoorLintel",Vector3.new(door,h-7.5,1),Vector3.new(0,8.5+(h-7.5)/2,d/2),wall,brick)
 part("OpenDoor",Vector3.new(.5,7.5,4),Vector3.new(2.2,4.75,d/2-1),Color3.fromRGB(75,49,30),Enum.Material.WoodPlanks)
 if v%4==0 then
  part("ConcreteRoof",Vector3.new(w+2,1,d+2),Vector3.new(0,h+1,0),roof,Enum.Material.Concrete)
  for _,sign in ipairs({-1,1}) do part("Parapet",Vector3.new(w+2,2,.6),Vector3.new(0,h+2,sign*(d+1)/2),wall,Enum.Material.Concrete) end
  part("WaterTank",Vector3.new(4,4,4),Vector3.new(w*.25,h+3,d*.2),Color3.fromRGB(44,47,45),Enum.Material.SmoothPlastic).Shape=Enum.PartType.Cylinder
 else
  local angle=math.rad(23)
  for _,sign in ipairs({-1,1}) do
   part("TerracottaRoof",Vector3.new((w/2+2)/math.cos(angle),.7,d+3),Vector3.new(sign*w/4,h+2+w/4*math.tan(angle),0),roof,Enum.Material.RoofShingles,CFrame.Angles(0,0,-sign*angle))
  end
 end
 part("Veranda",Vector3.new(w+4,.7,6),Vector3.new(0,.35,d/2+3),Color3.fromRGB(160,144,116),Enum.Material.Concrete)
 for _,sign in ipairs({-1,1}) do part("VerandaPost",Vector3.new(.65,8,.65),Vector3.new(sign*(w/2),4.7,d/2+5),Color3.fromRGB(101,78,48),Enum.Material.Wood) end
 part("Awning",Vector3.new(w+4,.5,6),Vector3.new(0,9,d/2+3),roof,Enum.Material.CorrodedMetal)
 local yardD=13
 part("Courtyard",Vector3.new(w+12,.25,yardD),Vector3.new(0,.15,d/2+6+yardD/2),Color3.fromRGB(164,145,104),Enum.Material.Ground)
 for _,sign in ipairs({-1,1}) do
  part("BoundaryWall",Vector3.new(.7,3,yardD+5),Vector3.new(sign*(w/2+6),1.5,d/2+10),wall,brick)
  part("GatePier",Vector3.new(1.4,4,1.4),Vector3.new(sign*4,2,d/2+19),wall,brick)
  part("FrontBoundary",Vector3.new(w/2+2,3,.7),Vector3.new(sign*(w/4+5),1.5,d/2+19),wall,brick)
 end
 local gate=part("OpenGate",Vector3.new(.3,3.3,4),Vector3.new(4,1.65,d/2+17),Color3.fromRGB(58,69,60),Enum.Material.Metal)
 part("Charpai",Vector3.new(5,.5,2.5),Vector3.new(-w/3,1.5,d/2+10),Color3.fromRGB(138,111,66),Enum.Material.Fabric)
 for i=1,2 do
  params:Pause()
  local pot=part("ClayPot",Vector3.new(1.5,2,1.5),Vector3.new(w/3+i*1.8,1,d/2+3),Color3.fromRGB(164,88,55),Enum.Material.CeramicTiles);pot.Shape=Enum.PartType.Ball
 end
 -- Low-part-count household furnishings; clear central doorway retained.
 part("StorageTrunk",Vector3.new(4,2.5,2),Vector3.new(-w/2+3,2.25,-d/2+2),Color3.fromRGB(56,80,75),Enum.Material.Metal)
 part("SleepingCot",Vector3.new(5,.5,8),Vector3.new(w/2-4,1.8,-2),Color3.fromRGB(137,108,65),Enum.Material.Wood)
 part("CotBedding",Vector3.new(4.8,.25,7.5),Vector3.new(w/2-4,2.18,-2),Color3.fromRGB(174,82+v*2,58),Enum.Material.Fabric)
 for _,x in ipairs({w/2-6,w/2-2}) do for _,z in ipairs({-5,1}) do part("CotLeg",Vector3.new(.3,1.3,.3),Vector3.new(x,1.3,z),Color3.fromRGB(80,58,37),Enum.Material.Wood) end end
 part("KitchenShelf",Vector3.new(4,.3,1.4),Vector3.new(-w/2+3,4,-d/2+1.3),Color3.fromRGB(105,74,43),Enum.Material.Wood)
 for i=1,3 do
  local vessel=part("KitchenVessel",Vector3.new(.7,.9,.7),Vector3.new(-w/2+1.5+i,4.6,-d/2+1.3),Color3.fromRGB(156,158,151),Enum.Material.Metal);vessel.Shape=Enum.PartType.Ball
 end
 local planter=part("Planter",Vector3.new(2,1.5,2),Vector3.new(w/3,1,d/2+11),Color3.fromRGB(145,78,47),Enum.Material.Ground)
 local plant=part("Plant",Vector3.new(2,2,2),Vector3.new(w/3,2.6,d/2+11),Color3.fromRGB(62,110,41),Enum.Material.Grass);plant.Shape=Enum.PartType.Ball;plant.CanCollide=false
 part("GrainBasket",Vector3.new(2.5,.7,2.5),Vector3.new(-w/3, .7,d/2+14),Color3.fromRGB(181,146,81),Enum.Material.Wood)
end
return G
