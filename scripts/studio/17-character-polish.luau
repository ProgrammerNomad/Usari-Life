local u=workspace.UsariLife
for _,folder in ipairs({u.Characters.Residents,u.Characters.SchoolCast}) do
 for index,r in ipairs(folder:GetChildren()) do
  local root=r:GetPivot();local scale=r:GetScale()
  local head=r.Head;head.Size=Vector3.new(1,1.18,1)*scale
  r.Hair.Shape=Enum.PartType.Ball;r.Hair.Size=Vector3.new(1.04,.6,1.04)*scale
  for _,p in ipairs(r:GetChildren()) do if p:IsA("BasePart") then
   local x=root:PointToObjectSpace(p.Position).X
   if p.Name=="Leg" then p.Name=x<0 and "LegLeft" or "LegRight" end
   if p.Name=="Foot" then p.Name=x<0 and "FootLeft" or "FootRight";p:SetAttribute("FollowPart",x<0 and "LegLeft" or "LegRight") end
   if p.Name=="Hair" or p.Name=="Eye" then p:SetAttribute("FollowPart","Head") end
   if p.Name=="WateringCan" then p:SetAttribute("FollowPart","WorkingArm") end
  end end
  local function detail(name,size,cf,color,follow,ball)
   local p=Instance.new("Part");p.Name=name;p.Size=size*scale;p.CFrame=cf;p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.Color=color;p.Material=Enum.Material.SmoothPlastic
   if ball then p.Shape=Enum.PartType.Ball end
   p:SetAttribute("FollowPart",follow);p.Parent=r;return p
  end
  detail("Nose",Vector3.new(.17,.22,.17),head.CFrame*CFrame.new(0,-.06*scale,-.5*scale),head.Color,"Head",true)
  detail("Mouth",Vector3.new(.23,.045,.06),head.CFrame*CFrame.new(0,-.27*scale,-.47*scale),Color3.fromRGB(93,56,41),"Head")
  for _,name in ipairs({"WorkingArm","LeftArm"}) do local arm=r[name]
   detail("Sleeve_"..name,Vector3.new(.6,.7,.66),arm.CFrame*CFrame.new(0,.48*scale,0),r.Torso.Color,name)
   detail("Hand_"..name,Vector3.new(.48,.42,.5),arm.CFrame*CFrame.new(0,-.87*scale,0),head.Color,name,true)
  end
  for i=1,3 do detail("ShirtButton",Vector3.new(.07,.07,.05),r.Torso.CFrame*CFrame.new(0,(.65-i*.3)*scale,-.45*scale),Color3.fromRGB(220,212,185),"Torso",true) end
  r:SetAttribute("VisualVersion",2)
 end
end
return "13 characters detailed; connected face, sleeves, hands and feet"
