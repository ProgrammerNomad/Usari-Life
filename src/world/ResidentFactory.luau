local F={}
function F.Create(home,index)
 local cf=home:GetPivot();local d=home.Size.Z
 local mode=({"Watering plants","Sorting grain","Resting on charpai"})[(index-1)%3+1]
 local m=Instance.new("Model");m.Name=string.format("RESIDENT_%02d",index);m:SetAttribute("HomeId",home.Name);m:SetAttribute("Activity",mode);m:SetAttribute("VerificationStatus","UNVERIFIED")
 local skin=Color3.fromRGB(163,113,76);local cloth=Color3.fromRGB(75+index*15,102,122)
 local seated=mode=="Resting on charpai"
 local sorting=mode=="Sorting grain"
 local base=cf*CFrame.new((seated or sorting) and -home.Size.X/3 or home.Size.X/3-3,seated and 1.75 or .3,d/2+(seated and 10 or (sorting and 16 or 12)))
 local function p(name,size,pos,color,rotation)
 local o=Instance.new("Part");o.Name=name;o.Size=size;o.CFrame=base*CFrame.new(pos)*(rotation or CFrame.identity);o.Anchored=true;o.CanCollide=false;o.Color=color;o.Material=Enum.Material.SmoothPlastic;o.Parent=m;return o end
 p("Torso",Vector3.new(1.7,2,.85),Vector3.new(0,seated and 1.5 or 3,0),cloth)
 local head=p("Head",Vector3.new(1.1,1.2,1.1),Vector3.new(0,seated and 3.1 or 4.6,0),skin);head.Shape=Enum.PartType.Ball
 p("Hair",Vector3.new(1.12,.35,1.12),Vector3.new(0,seated and 3.65 or 5.15,0),Color3.fromRGB(35,32,29))
 for _,sign in ipairs({-1,1}) do
 p("Eye",Vector3.new(.12,.13,.08),Vector3.new(sign*.23,seated and 3.2 or 4.7,-.53),Color3.fromRGB(25,24,20))
 p("Leg",Vector3.new(.65,seated and .65 or 2,.7),Vector3.new(sign*.48,seated and .35 or 1, seated and -.6 or 0),Color3.fromRGB(205,194,164))
 p("Foot",Vector3.new(.7,.25,1.1),Vector3.new(sign*.48,.1,-.25),Color3.fromRGB(64,47,34))
 p(sign==1 and "WorkingArm" or "LeftArm",Vector3.new(.55,1.7,.6),Vector3.new(sign*1.03,seated and 1.5 or 2.9,-.2),skin,CFrame.Angles(-.45,0,sign*.1))
 end
 if mode=="Watering plants" then
 local can=p("WateringCan",Vector3.new(.8,1,.8),Vector3.new(1.2,2,-1),Color3.fromRGB(61,113,98))
 local at=Instance.new("Attachment");at.Position=Vector3.new(0,-.5,0);at.Parent=can
 local drops=Instance.new("ParticleEmitter");drops.Name="WaterDrops";drops.Texture="";drops.Rate=0;drops.Lifetime=NumberRange.new(.35,.6);drops.Speed=NumberRange.new(1,2);drops.Acceleration=Vector3.new(0,-15,0);drops.Size=NumberSequence.new(.08);drops.Color=ColorSequence.new(Color3.fromRGB(150,201,225));drops.Parent=at
 end
 m.PrimaryPart=head
 return m
end
return F
