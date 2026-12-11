local w=workspace.UsariLife.World;local school=w.Facilities.SCHOOL_01
local play=school.Playground;local top=play.Position.Y+play.Size.Y/2
local reg=Region3.new(Vector3.new(-128,-8,-208),Vector3.new(-12,40,-96)):ExpandToGrid(4)
local data=workspace.Terrain:ReadVoxelChannels(reg,4,{"SolidMaterial","SolidOccupancy","LiquidOccupancy"})
local origin=reg.CFrame.Position-reg.Size/2
for x=1,data.Size.X do for z=1,data.Size.Z do
 local wx,wz=origin.X+(x-.5)*4,origin.Z+(z-.5)*4
 local edge=math.max(math.abs(wx+70)-50,math.max(-204-wz,wz+102))
 local blend=math.clamp(edge/12,0,1)
 local native=10+3*math.sin(wx/100)*math.cos(wz/95)+2*math.sin(wz/55)
 local ht=(top-.9)*(1-blend)+native*blend
 if edge<12 then for y=1,data.Size.Y do
  local wy=origin.Y+(y-.5)*4;local occ=math.clamp((ht-wy+2)/4,0,1)
  data.SolidOccupancy[x][y][z]=occ;data.SolidMaterial[x][y][z]=occ>0 and Enum.Material.Ground or Enum.Material.Air
 end end
end end
workspace.Terrain:WriteVoxelChannels(reg,4,{SolidMaterial=data.SolidMaterial,SolidOccupancy=data.SolidOccupancy})
local sign=school.SchoolSign;sign.Position=Vector3.new(-70,27.45,-156.5)
sign.SurfaceGui.Face=Enum.NormalId.Back;sign.SurfaceGui.AlwaysOnTop=false
for _,v in ipairs(sign.SurfaceGui:GetDescendants()) do if v:IsA("TextLabel") then v.BackgroundTransparency=0;v.BackgroundColor3=Color3.fromRGB(236,222,172);v.Text="USARI PRIMARY SCHOOL";v.TextColor3=Color3.fromRGB(31,60,36);v.TextScaled=true end end
local cast=Instance.new("Folder");cast.Name="SchoolCast";cast.Parent=workspace.UsariLife.Characters
local factory=require(game.ServerStorage.UsariLifeAssets.Characters.ResidentFactory)
local home=w.Residential.HOUSE_02
for i=0,6 do
 local npc=factory.Create(home,2);npc.Name=i==0 and "TEACHER_01" or string.format("STUDENT_%02d",i)
 npc:SetAttribute("Role",i==0 and "Teacher" or "Student");npc:SetAttribute("Activity",i==0 and "Teaching" or "Learning")
 if i>0 then npc:ScaleTo(.7) end
 local bb,sz=npc:GetBoundingBox();local offset=npc:GetPivot().Position.Y-(bb.Position.Y-sz.Y/2)
 local x=i==0 and -70 or -88+(i-1)%3*13
 local z=i==0 and -157 or -146+math.floor((i-1)/3)*10
 npc:PivotTo(CFrame.new(x,top+offset,z)*CFrame.Angles(0,i==0 and 0 or math.pi,0))
 npc.Parent=cast
 npc.Torso.Color=i==0 and Color3.fromRGB(227,218,194) or Color3.fromRGB(90,133,173)
end
local function part(parent,name,size,pos,col)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.Position=pos;p.Anchored=true;p.Material=Enum.Material.Wood;p.Color=col;p:SetAttribute("VerificationStatus","UNVERIFIED");p.Parent=parent;return p
end
local tablePart=part(school,"TeacherDesk",Vector3.new(6,2.5,2.5),Vector3.new(-77,top+1.25,-157),Color3.fromRGB(114,79,45))
local delivery=part(school,"BookDelivery",Vector3.new(2,.3,1.5),Vector3.new(-77,top+2.7,-157),Color3.fromRGB(55,98,153));delivery.CanCollide=false
local counter=Instance.new("Model");counter.Name="VillageBookPickup";counter:SetAttribute("VerificationStatus","UNVERIFIED");counter.Parent=workspace.UsariLife.InteractiveObjects
part(counter,"Table",Vector3.new(5,3,3),Vector3.new(4,15,9),Color3.fromRGB(114,79,45))
part(counter,"Books",Vector3.new(2,1.2,1.5),Vector3.new(4,17.1,9),Color3.fromRGB(150,45,36))
local s=workspace.UsariLife.World.Facilities.SCHOOL_01
s.SchoolSign.SurfaceGui.ZOffset=.15
s.SchoolSign.SurfaceGui.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud
s.SchoolSign.SurfaceGui.PixelsPerStud=40
local p=s.Playground
local support=Instance.new("Part");support.Name="PlaygroundEarthFoundation";support.Anchored=true;support.Material=Enum.Material.Ground;support.Color=Color3.fromRGB(112,100,73);support.Size=Vector3.new(p.Size.X,3,p.Size.Z);support.Position=p.Position-Vector3.new(0,1.7,0);support.Parent=s
return {students=6,teacher=1,playgroundTop=top}
