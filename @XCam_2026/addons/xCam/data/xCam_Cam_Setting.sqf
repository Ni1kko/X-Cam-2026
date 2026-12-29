//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
	
if((dialog) && xCam_nMode == 4) then
{
	if(xCam_Unit_Selected == xCam_Logic) then
	{
		if(xCam_Key_Move) then
		{
			call xCam_fCamDirection;
		};
		if(!(isNull xCam_Nearest_Object)) then
		{
			if((xCam_Visual_Val select 8) in [1,2]) then
			{
				if((xCam_Mouse_Para select 4) == 0) then
				{
					if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
					{
						if(((xCam_Visual_Val select 4) select 0) == 1) then
						{
							if(xCam_Nearest_Object in xCam_Selected_Objects) then
							{
								[xCam_Nearest_Object,[0,1,0,1],[(((xCam_Visual_Val select 4) select 5) select 0) * 1,(((xCam_Visual_Val select 4) select 5) select 1) * 1,((((xCam_Visual_Val select 4) select 5) select 2) * 1)]] call xCam_fCalcBoxNearest;
							}
							else
							{
								[xCam_Nearest_Object,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0) * 1,(((xCam_Visual_Val select 4) select 5) select 1) * 1,((((xCam_Visual_Val select 4) select 5) select 2) * 1)]] call xCam_fCalcBoxNearest;
							};
						};
						if(!(format["%1",(xCam_Nearest_Object getvariable "xCamScaleVal")] in ["<null>","any"])) then
						{
							if(!(format["%1",(xCam_Nearest_Object getvariable "xCamScaleVal")] == "1")) then {[xCam_Nearest_Object,[1,1,1,1],(call compile (xCam_Nearest_Object getvariable "xCamScaleVal"))] call xCam_fCalcBoxScale};
						};
					}
					else
					{
						if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Nearest_Object,[1,0,0,1],[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxNearest};
					};
				};
			};
		};
		if(((xCam_Mouse_Para select 4) == 1) && (xCam_Brush_Typ == 0) && xCam_Mouse_Move) then
		{
			if(((xCam_Cam_Para select 3) + (xCam_Cam_Para select 4)) != xCam_Cursor_Move) then
			{
				xCam_Cursor_Move = ((xCam_Cam_Para select 3) + (xCam_Cam_Para select 4));
			};
			if((xCam_Camera_Control select 0) == 0) then
			{
				xCam_Logic setposATL [(getPosATL xCam_Logic select 0) + (Sin ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),(getPosATL xCam_Logic select 1) + (Cos ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),0];
			}
			else
			{
				xCam_Logic setposATL [(getPosATL xCam_Logic select 0) + (Sin (((direction xCam_Logic) + 180) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),(getPosATL xCam_Logic select 1) + (Cos (((direction xCam_Logic) + 180) + (xCam_Mouse_Para select 7)) * (((xCam_Mouse_Para select 8) * xCam_Speed_Up) * (xCam_Cam distance xCam_unit))),0];
			};
		};
		if(count xCam_Axis_Move > 0) then
		{
			if((xCam_Axis_Move select 0) > 0) then
			{
				{drawLine3D [xCam_Ref_Obj modelToWorld [-100,0,(((boundingBoxReal xCam_Ref_Obj select 1) select 2) * _x)], xCam_Ref_Obj modelToWorld [100,0,(((boundingBoxReal xCam_Ref_Obj select 1) select 2) * _x)], [0,1,0,1]]} foreach [-1,-0.5,0,0.5,1];
			}
			else
			{
				{drawLine3D [xCam_Ref_Obj modelToWorld [0,-100,(((boundingBoxReal xCam_Ref_Obj select 1) select 2) * _x)], xCam_Ref_Obj modelToWorld [0,100,(((boundingBoxReal xCam_Ref_Obj select 1) select 2) * _x)], [0,1,0,1]]} foreach [-1,-0.5,0,0.5,1];
			};
		};
		if((xCam_Edit_Values select 13) > 0) then {if(count xCam_Brush_Objects > 0) then {[xCam_Brush_Objects,((xCam_Visual_Val select 4) select 6),[1,1,1]] call xCam_fCalcBoxBoth}};
		if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
		xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
		xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
		xCam_Cam camsetpos xCam_p;
		xCam_Cam camCommit (xCam_Cam_Delay select 2);
	};
	xCam_Vector_Pos = screenToWorld xCam_Screen_Pos;xCam_Terrain_Pos setposATL xCam_Vector_Pos;
};