//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Reset random scale & pitchbank values ?"];
ctrlSetText[1504, "Press [Ok] to confirm"];
{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
}
else
{
	if(count xCam_Selected_Objects > 0) then
	{
		{
			_x setVariable ["xCamScaleVal","1",false];_x setVariable ["xCamPitchVal","[0,0,0]",false];
		}	foreach xCam_Selected_Objects;
	}
	else
	{
		if(!(isNull xCam_Mouse_Object)) then
		{
			xCam_Mouse_Object setVariable ["xCamScaleVal","1",false];xCam_Mouse_Object setVariable ["xCamPitchVal","[0,0,0]",false];
		}
		else
		{
			if(!(xCam_Unit_Selected == xCam_Logic)) then
			{
				xCam_Unit_Selected setVariable ["xCamScaleVal","1",false];xCam_Unit_Selected setVariable ["xCamPitchVal","[0,0,0]",false];
			};
		};
	};
};

ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);