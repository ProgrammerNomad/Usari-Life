-- Original reusable inspection motorcycle; no external assets.
local Factory={}
function Factory.Create(cf)
 local bike=Instance.new("Model");bike.Name="BIKE_INSPECTION_01"
 bike:SetAttribute("VerificationStatus","UNVERIFIED");bike:SetAttribute("CruiseSpeed",40);bike:SetAttribute("FastSpeed",64)
 local dark=Color3.fromRGB(32,35,39);local red=Color3.fromRGB(172,43,31);local chrome=Color3.fromRGB(153,163,172)
 local function part(name,size,offset,color,shape)
  local p=Instance.new("Part");p.Name=name;p.Size=size;p.CFrame=cf*offset;p.Color=color;p.Material=Enum.Material.Metal
  p.Shape=shape or Enum.PartType.Block;p.CanCollide=false;p.Massless=true;p.Parent=bike;return p
 end
 local root=part("Chassis",Vector3.new(1.25,.7,4.2),CFrame.new(),dark);root.Massless=false;root.CanCollide=true;root.Anchored=true;root.RootPriority=127
 root.CustomPhysicalProperties=PhysicalProperties.new(2,.25,0)
 bike.PrimaryPart=root
 local function weld(p,target) local w=Instance.new("WeldConstraint");w.Part0=target or root;w.Part1=p;w.Parent=p end
 local seat=Instance.new("VehicleSeat");seat.Name="DriverSeat";seat.Size=Vector3.new(1.7,.5,1.9);seat.CFrame=cf*CFrame.new(0,.75,.6);seat.Color=dark;seat.Material=Enum.Material.Leather;seat.Massless=true;seat.CanCollide=false;seat.HeadsUpDisplay=false;seat.MaxSpeed=0;seat.Torque=0;seat.TurnSpeed=0;seat.Parent=bike;weld(seat)
 local function detail(name,size,offset,color,shape) local p=part(name,size,offset,color,shape);weld(p);return p end
 detail("FuelTank",Vector3.new(1.6,1.1,1.8),CFrame.new(0,.7,-1),red)
 detail("Engine",Vector3.new(1.7,.9,1.8),CFrame.new(0,-.35,0),chrome)
 for _,x in ipairs({-.8,.8}) do detail("FrontFork",Vector3.new(.18,2.3,.18),CFrame.new(x,.15,-2.6)*CFrame.Angles(-.12,0,0),chrome) end
 detail("Handlebar",Vector3.new(3.4,.18,.18),CFrame.new(0,1.65,-2.3),chrome)
 for _,x in ipairs({-1.5,1.5}) do detail("Grip",Vector3.new(.65,.25,.3),CFrame.new(x,1.65,-2.3),dark) end
 detail("Headlight",Vector3.new(.85,.85,.35),CFrame.new(0,1.05,-2.9),Color3.fromRGB(255,234,177))
 detail("TailLight",Vector3.new(.8,.25,.2),CFrame.new(0,.5,2.5),Color3.fromRGB(230,34,23))
 detail("RearMudguard",Vector3.new(1.3,.2,2),CFrame.new(0,.15,2.4),red)
 detail("FrontMudguard",Vector3.new(1.2,.15,1.8),CFrame.new(0,.15,-2.6),red)
 detail("Exhaust",Vector3.new(.35,.35,2.8),CFrame.new(.95,-.6,1.1),chrome,Enum.PartType.Cylinder)
 detail("Footrests",Vector3.new(3,.15,.3),CFrame.new(0,-.5,.3),dark)
 for _,z in ipairs({-2.6,2.6}) do
  local wheel=part(z<0 and "FrontWheel" or "RearWheel",Vector3.new(.8,2.6,2.6),CFrame.new(0,-1,z),dark,Enum.PartType.Cylinder)
  wheel.Material=Enum.Material.Rubber;wheel.Massless=false;wheel.CanCollide=true;wheel.CustomPhysicalProperties=PhysicalProperties.new(.8,.5,0)
  local a=Instance.new("Attachment");a.Position=Vector3.new(0,-1,z);a.Parent=root
  local b=Instance.new("Attachment");b.Parent=wheel
  local hinge=Instance.new("HingeConstraint");hinge.Name="WheelMotor";hinge.Attachment0=a;hinge.Attachment1=b;hinge.ActuatorType=Enum.ActuatorType.Motor;hinge.MotorMaxTorque=1000;hinge.MotorMaxAcceleration=50;hinge.Parent=root
  for _,x in ipairs({-.42,.42}) do local hub=part("WheelHub",Vector3.new(.06,1.7,1.7),CFrame.new(x,-1,z),chrome,Enum.PartType.Cylinder);weld(hub,wheel) end
  local nc=Instance.new("NoCollisionConstraint");nc.Part0=root;nc.Part1=wheel;nc.Parent=root
 end
 local att=Instance.new("Attachment");att.Name="DriveAttachment";att.Parent=root
 local drive=Instance.new("LinearVelocity");drive.Name="Drive";drive.Attachment0=att;drive.RelativeTo=Enum.ActuatorRelativeTo.World;drive.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane;drive.PrimaryTangentAxis=Vector3.xAxis;drive.SecondaryTangentAxis=Vector3.zAxis;drive.ForceLimitsEnabled=true;drive.ForceLimitMode=Enum.ForceLimitMode.Magnitude;drive.MaxForce=20000;drive.Parent=root
 local upright=Instance.new("AlignOrientation");upright.Name="Balance";upright.Mode=Enum.OrientationAlignmentMode.OneAttachment;upright.Attachment0=att;upright.CFrame=cf.Rotation;upright.MaxTorque=100000;upright.MaxAngularVelocity=3;upright.Responsiveness=12;upright.Parent=root
 local prompt=Instance.new("ProximityPrompt");prompt.Name="RidePrompt";prompt.ActionText="Ride / Baithen";prompt.ObjectText="Inspection Bike";prompt.KeyboardKeyCode=Enum.KeyCode.E;prompt.MaxActivationDistance=12;prompt.RequiresLineOfSight=false;prompt.HoldDuration=0;prompt.Parent=seat
 return bike
end
return Factory
