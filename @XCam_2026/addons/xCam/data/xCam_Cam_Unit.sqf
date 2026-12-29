//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
	
if((dialog) && (xCam_nMode == 1) && (xCam_Camera_Mode == 0)) then
{
	if(!(isNull xCam_Action_Unit)) then
	{
		if(!((vehicle xCam_Action_Unit) == xCam_Action_Unit)) then
		{
			xCam_p = (vehicle xCam_Action_Unit) modelToWorld [0,0,0];
			xCam_Cam camSetTarget (vehicle xCam_Action_Unit);
		}
		else
		{
			xCam_p = xCam_Action_Unit modelToWorld [0,0,0];
			xCam_Cam camSetTarget xCam_Action_Unit;
		};
		xCam_Cam camsetpos xCam_p;
		xCam_Cam camCommit 0.5;
	}
	else
	{
		if((!(xCam_unit == (vehicle xCam_Unit_Selected))) && (isNull xCam_Mouse_Object)) then
		{
			xCam_unit = (vehicle xCam_Unit_Selected);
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
			if(!(isNull xCam_Nearest_Object)) then
			{
				if((xCam_Visual_Val select 8) in [1,2]) then {[0] call xCam_fDrawVisual};
			}
			else
			{
				if((xCam_Visual_Val select 8) in [1,2]) then {[1] call xCam_fDrawVisual};
				if((xCam_Mouse_Para select 4) == 1) then
				{
					if(((xCam_Cam_Para select 3) + (xCam_Cam_Para select 4)) != xCam_Cursor_Move) then
					{
						xCam_Cursor_Move = ((xCam_Cam_Para select 3) + (xCam_Cam_Para select 4));
						if((xCam_Camera_Control select 0) == 0) then
						{
							xCam_Logic setposATL [(getPosATL xCam_Logic select 0) + (Sin ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),(getPosATL xCam_Logic select 1) + (Cos ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),0];
						}
						else
						{
							xCam_Logic setposATL [(getPosATL xCam_Logic select 0) + (Sin (((direction xCam_Logic) + 180) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),(getPosATL xCam_Logic select 1) + (Cos (((direction xCam_Logic) + 180) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),0];
						};
					};
				};
			};
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 0);
		}
		else
		{
			if(isNull xCam_Mouse_Object) then
			{
				if(!(isNull xCam_Nearest_Object)) then
				{
					if((xCam_Visual_Val select 8) in [1,2]) then {[0] call xCam_fDrawVisual};
				}
				else
				{
					if((xCam_Visual_Val select 8) in [1,2]) then {[2] call xCam_fDrawVisual};
				};
				if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
				//xCam_curPos = xCam_unit modelToWorld [0,0,0];
				xCam_curPos = (visiblePosition xCam_unit);
				xCam_c = (call compile xCam_d);
				xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
				xCam_Cam camsetpos xCam_p;
				xCam_Cam camCommit (xCam_Cam_Delay select 0);
			}
			else
			{
				if(xCam_Key_Move) then
				{
					call xCam_fCamDirection;
				};
				xCam_Mouse_Object setposATL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0+(xCam_Key_Para select 3)];
				if((xCam_Visual_Val select 8) == 1) then {[3] call xCam_fDrawVisual};
				xCam_Cam camSetTarget xCam_Logic;
				if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
				xCam_curPos = xCam_Logic modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
				xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
				xCam_Cam camsetpos xCam_p;
				xCam_Cam camCommit (xCam_Cam_Delay select 0);
			};
		};
		if((xCam_Visual_Val select 8) in [1,2]) then {[] call xCam_fCalcAllGroups};
		//if((xCam_Visual_Val select 8) in [1,2]) then {if((!(xCam_Key_Move)) && ((xCam_Mouse_Para select 0) == 0)) then {if(((xCam_Visual_Val select 5) select 2) == 1) then {[] call xCam_fCalcTerraGrid}}};
		xCam_Vector_Pos = screenToWorld xCam_Screen_Pos;xCam_Terrain_Pos setposATL xCam_Vector_Pos;
	};
};