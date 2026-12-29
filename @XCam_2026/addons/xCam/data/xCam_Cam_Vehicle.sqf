//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
	
if((dialog) && xCam_nMode == 2) then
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
		if(isNull xCam_Mouse_Object) then
		{
			if(xCam_Key_Move) then
			{
				call xCam_fCamDirection;
			};
			if(!(isNull xCam_Nearest_Object)) then
			{
				if((xCam_Visual_Val select 8) in [1,2]) then
				{
					if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Nearest_Object,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxObject};
				};
			};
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
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 1);
		}
		else
		{
			if(xCam_Key_Move) then
			{
				call xCam_fCamDirection;
			};
			xCam_Mouse_Object setposATL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0 + (xCam_Key_Para select 3)];
			xCam_Mouse_Object setdir (xCam_Key_Para select 4);
			xCam_Mouse_Object setVectorUp [0,0,1];
			xCam_Mouse_Object setdammage 0;
			if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Mouse_Object,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxObject};
			xCam_Cam camSetTarget xCam_Logic;
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_curPos = xCam_Logic modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 1);
		};
	}
	else
	{
		if(isNull xCam_Mouse_Object) then
		{
			if(!(isNull xCam_Nearest_Object)) then
			{
				if((xCam_Visual_Val select 8) in [1,2]) then
				{
					if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Nearest_Object,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxObject};
				};
			};
			if((xCam_Visual_Val select 8) in [1,2]) then {if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Unit_Selected,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxNorth}};
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_unit setdir (xCam_Key_Para select 4);
			if((xCam_Mouse_Para select 8) == 0) then
			{
				xCam_unit setPosATL [((xCam_unit modelToWorld [0,0,0]) select 0) + (Sin ((direction xCam_unit) + (xCam_Move_Para select 0)) * (((xCam_Move_Para select 1) * xCam_Micro_Speed) * (xCam_Cam distance xCam_unit))),((xCam_unit modelToWorld [0,0,0]) select 1) + (Cos ((direction xCam_unit) + (xCam_Move_Para select 0)) * (((xCam_Move_Para select 1) * xCam_Micro_Speed) * (xCam_Cam distance xCam_unit))),0 + (xCam_Key_Para select 3)];
			}
			else
			{
				xCam_unit setPosATL [((xCam_unit modelToWorld [0,0,0]) select 0) + (Sin ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),((xCam_unit modelToWorld [0,0,0]) select 1) + (Cos ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),0 + (xCam_Key_Para select 3)];
				xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];
			};
			xCam_unit setVectorUp [0,0,1];
			xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 1);
		}
		else
		{
			if(xCam_Key_Move) then
			{
				call xCam_fCamDirection;
			};
			xCam_Mouse_Object setposATL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0 + (xCam_Key_Para select 3)];
			xCam_Mouse_Object setdir (xCam_Key_Para select 4);
			xCam_Mouse_Object setVectorUp [0,0,1];
			xCam_Mouse_Object setdammage 0;
			if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Mouse_Object,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxObject};
			xCam_Cam camSetTarget xCam_Logic;
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_curPos = xCam_Logic modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 1);
		};
	};
	if((xCam_Visual_Val select 8) in [1,2]) then {if(((xCam_Visual_Val select 4) select 1) == 1) then {{if(!(_x in [xCam_Unit_Selected,xCam_Nearest_Object,xCam_Mouse_Object])) then {[_x,((xCam_Visual_Val select 4) select 6),((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxObject}} foreach xCam_Veh_Array}};
	xCam_Vector_Pos = screenToWorld xCam_Screen_Pos;xCam_Terrain_Pos setposATL xCam_Vector_Pos;
};