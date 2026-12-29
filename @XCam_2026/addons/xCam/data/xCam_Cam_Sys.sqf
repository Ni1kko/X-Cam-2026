//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
	
onEachFrame
{
	if((dialog) && (xCam_nMode == 4)) then
	{
		if(((!(xCam_unit == xCam_Unit_Selected)) && (isNull xCam_Mouse_Object)) || (xCam_Speed_Up == 0)) then
		{
			if(xCam_Speed_Up > 0) then
			{
				xCam_unit = xCam_Unit_Selected;
			};
			xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camSetTarget xCam_unit;
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit 0;
		};
		if(xCam_Unit_Selected == xCam_Logic) then
		{
			if(xCam_Key_Move) then
			{
				call xCam_fCamDirection;
			};
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 3);
		}
	};
};