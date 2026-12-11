-- One-time classroom retrofit; previous shell preserved in ServerStorage.
local u=workspace.UsariLife
local school=u.World.Facilities.SCHOOL_01
local archive=Instance.new("Folder");archive.Name="SchoolShellBeforeClassroom";archive.Parent=game.ServerStorage.UsariLifeAssets
for _,p in ipairs(school:GetChildren()) do
 if p.Name=="SchoolBlock" or p.Name=="LowerPaintBand" or p.Name=="Window" or p.Name=="Door" or p.Name=="TeacherDesk" or p.Name=="BookDelivery" then p.Parent=archive end
end
local room=Instance.new("Model");room.Name="Classroom";room:SetAttribute("VerificationStatus","UNVERIFIED");room.Parent=school
local floor=15.459094
local function part(name,size,pos,col,mat)
 local p=Instance.new("Part");p.Name=name;p.Size=size;p.Position=pos;p.Anchored=true;p.Color=col;p.Material=mat or Enum.Material.Wood;p.Parent=room;return p
end
local cream=Color3.fromRGB(216,210,182);local wood=Color3.fromRGB(113,77,46);local dark=Color3.fromRGB(49,57,53)
part("Floor",Vector3.new(76,.3,27),Vector3.new(-70,floor-.15,-183),Color3.fromRGB(166,161,143),Enum.Material.Concrete)
part("BackWall",Vector3.new(76,14,.7),Vector3.new(-70,floor+7,-196.15),cream,Enum.Material.Plaster)
for _,x in ipairs({-107.65,-32.35}) do
 part("SideWallBase",Vector3.new(.7,4,27),Vector3.new(x,floor+2,-183),cream,Enum.Material.Plaster)
 part("SideWallTop",Vector3.new(.7,4,27),Vector3.new(x,floor+12,-183),cream,Enum.Material.Plaster)
 for _,z in ipairs({-194,-183,-172}) do part("WindowPier",Vector3.new(.7,6,3),Vector3.new(x,floor+7,z),cream,Enum.Material.Plaster) end
end
for _,x in ipairs({-92,-48}) do
 part("FrontWall",Vector3.new(32,14,.7),Vector3.new(x,floor+7,-169.7),cream,Enum.Material.Plaster)
end
part("DoorLintel",Vector3.new(12,3,.7),Vector3.new(-70,floor+12.5,-169.7),cream,Enum.Material.Plaster)
local board=part("Blackboard",Vector3.new(25,6,.3),Vector3.new(-70,floor+7,-195.6),Color3.fromRGB(33,62,48))
local gui=Instance.new("SurfaceGui");gui.Face=Enum.NormalId.Back;gui.PixelsPerStud=40;gui.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud;gui.ZOffset=.1;gui.Parent=board
local label=Instance.new("TextLabel");label.Name="Lesson";label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=1;label.TextColor3=Color3.fromRGB(236,235,210);label.TextScaled=true;label.Font=Enum.Font.Gotham;label.Text="TODAY'S LESSON\n2 + 3 = 5\nRead • Learn • Grow";label.Parent=gui
part("ChalkTray",Vector3.new(25,.25,1),Vector3.new(-70,floor+3.8,-195.2),wood)
local function book(x,y,z,i)
 part("BookCover",Vector3.new(1.7,.16,1.2),Vector3.new(x,y,z),Color3.fromRGB(70+i*18,91,135))
 part("Pages",Vector3.new(1.5,.12,1.05),Vector3.new(x,y+.13,z),Color3.fromRGB(233,224,195))
end
for i=1,6 do
 local x=({-94,-82,-50})[(i-1)%3+1];local z=-188+math.floor((i-1)/3)*9
 part("DeskTop_"..i,Vector3.new(7,.35,2.6),Vector3.new(x,floor+2.3,z-1.6),wood)
 for _,dx in ipairs({-2.7,2.7}) do part("DeskLeg",Vector3.new(.25,2.1,2),Vector3.new(x+dx,floor+1.05,z-1.6),dark,Enum.Material.Metal) end
 part("Bench_"..i,Vector3.new(7,.3,1.6),Vector3.new(x,floor+1.15,z+1.1),wood)
 for _,dx in ipairs({-2.7,2.7}) do part("BenchLeg",Vector3.new(.3,1,1.2),Vector3.new(x+dx,floor+.5,z+1.1),dark,Enum.Material.Metal) end
 book(x,floor+2.56,z-1.6,i)
 local npc=u.Characters.SchoolCast[string.format("STUDENT_%02d",i)]
 local bb,sz=npc:GetBoundingBox();local offset=npc:GetPivot().Y-(bb.Y-sz.Y/2)
 npc:PivotTo(CFrame.new(x,floor+offset,z+1.1))
 npc:SetAttribute("DeskIndex",i);npc:SetAttribute("ClassroomHome",npc:GetPivot())
end
local teacher=u.Characters.SchoolCast.TEACHER_01
local bb,sz=teacher:GetBoundingBox();local offset=teacher:GetPivot().Y-(bb.Y-sz.Y/2)
teacher:PivotTo(CFrame.new(-70,floor+offset,-191)*CFrame.Angles(0,math.pi,0))
part("TeacherDesk",Vector3.new(7,2.6,3),Vector3.new(-57,floor+1.3,-191),wood)
for i=1,4 do book(-57,floor+2.75+i*.3,-191,i) end
part("Bookshelf",Vector3.new(12,6,1.5),Vector3.new(-96,floor+3,-195),wood)
for i=1,10 do part("LibraryBook",Vector3.new(.6,1.8,1),Vector3.new(-101+i,floor+4,-194),Color3.fromHSV(i/12,.4,.7)) end
-- Tiny emissive fittings and local light for readable interior, without global lighting changes.
for _,x in ipairs({-91,-49}) do
 local lamp=part("CeilingLight",Vector3.new(5,.15,1),Vector3.new(x,29.5,-183),Color3.fromRGB(255,240,203),Enum.Material.Neon)
 local light=Instance.new("PointLight");light.Brightness=.7;light.Range=23;light.Color=Color3.fromRGB(255,236,205);light.Parent=lamp
end
return "Classroom shell, 6 bench desks, books and blackboard installed"
