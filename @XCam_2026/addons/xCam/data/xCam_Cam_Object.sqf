//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
	
if((dialog) && xCam_nMode == 3) then
{
	if(((!(xCam_unit == xCam_Unit_Selected)) && (isNull xCam_Mouse_Object)) || (xCam_Speed_Up == 0)) then
	{
		if(xCam_Speed_Up > 0) then
		{
			xCam_unit = xCam_Unit_Selected;
		};
		xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
		xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + (xCam_curPos select 2)];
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
		xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + (xCam_curPos select 2)];
		xCam_Cam camsetpos xCam_p;
		xCam_Cam camCommit (xCam_Cam_Delay select 2);
	}
	else
	{
		if(isNull xCam_Mouse_Object) then
		{
			if(!(isNull xCam_Nearest_Object)) then
			{
				if((xCam_Visual_Val select 8) in [1,2]) then
				{
					if((xCam_Mouse_Para select 4) == 0) then
					{
						if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
						{
							if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Nearest_Object,[1,1,0,1],[(((xCam_Visual_Val select 4) select 5) select 0) * 1,(((xCam_Visual_Val select 4) select 5) select 1) * 1,((((xCam_Visual_Val select 4) select 5) select 2) * 1)]] call xCam_fCalcBoxNearest};
							if(!(format["%1",(xCam_Nearest_Object getvariable "xCamScaleVal")] in ["<null>","any"])) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamScaleVal")] == "1")) then {[xCam_Nearest_Object,[1,1,1,1],(call compile (xCam_Nearest_Object getvariable "xCamScaleVal"))] call xCam_fCalcBoxScale};
							};
						}
						else
						{
							if(!(xCam_Nearest_Object == xCam_unit)) then {if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Nearest_Object,[1,0,0,1],[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),((((xCam_Visual_Val select 4) select 5) select 2) * 1.3)]] call xCam_fCalcBoxNearest}};
						};
					};
				};
			};
			if((xCam_Mouse_Para select 4) == 0) then {if((xCam_Visual_Val select 8) in [1,2]) then {if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Unit_Selected,((xCam_Visual_Val select 4) select 6),[(((xCam_Visual_Val select 4) select 5) select 0),(((xCam_Visual_Val select 4) select 5) select 1),(((xCam_Visual_Val select 4) select 5) select 2)]] call xCam_fCalcBoxCurrent}}};
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_unit setdir (xCam_Key_Para select 4);
			if(count xCam_Axis_Move > 0) then
			{
				if((xCam_Axis_Move select 0) > 0) then
				{
					xCam_Break_Value = (((xCam_Global_Change select 3) / 500) * (xCam_Global_Change select 5));
					if((xCam_Mouse_Para select 4) == 1) then
					{
						if(xCam_Asl_Mode == 0) then
						{
							if(count xCam_Axis_Array > 0) then {xCam_unit setPosATL [(xCam_Axis_Array select 0) + (Sin ((direction xCam_unit) + 90) * xCam_Break_Value),(xCam_Axis_Array select 1) + (Cos ((direction xCam_unit) + 90) * xCam_Break_Value),0 + (xCam_Key_Para select 3)]};
						}
						else
						{
							if(count xCam_Axis_Array > 0) then {xCam_unit setPosASL [(xCam_Axis_Array select 0) + (Sin ((direction xCam_unit) + 90) * xCam_Break_Value),(xCam_Axis_Array select 1) + (Cos ((direction xCam_unit) + 90) * xCam_Break_Value),xCam_Asl_Value]};
						};
					};
					{drawLine3D [xCam_unit modelToWorld [-100,0,(((boundingBoxReal xCam_unit select 1) select 2) * _x)], xCam_unit modelToWorld [100,0,(((boundingBoxReal xCam_unit select 1) select 2) * _x)], [0,1,0,1]]} foreach [-1,-0.5,0,0.5,1];
				}
				else
				{
					xCam_Break_Value = (((xCam_Global_Change select 4) / 500) * (xCam_Global_Change select 5));
					if((xCam_Mouse_Para select 4) == 1) then
					{
						if(xCam_Asl_Mode == 0) then
						{
							if(count xCam_Axis_Array > 0) then {xCam_unit setPosATL [(xCam_Axis_Array select 0) + (Sin (direction xCam_unit) * xCam_Break_Value),(xCam_Axis_Array select 1) + (Cos (direction xCam_unit) * xCam_Break_Value),0 + (xCam_Key_Para select 3)]};
						}
						else
						{
							if(count xCam_Axis_Array > 0) then {xCam_unit setPosASL [(xCam_Axis_Array select 0) + (Sin (direction xCam_unit) * xCam_Break_Value),(xCam_Axis_Array select 1) + (Cos (direction xCam_unit) * xCam_Break_Value),xCam_Asl_Value]};
						};
					};
					{drawLine3D [xCam_unit modelToWorld [0,-100,(((boundingBoxReal xCam_unit select 1) select 2) * _x)], xCam_unit modelToWorld [0,100,(((boundingBoxReal xCam_unit select 1) select 2) * _x)], [0,1,0,1]]} foreach [-1,-0.5,0,0.5,1];
				};
				xCam_Axis_Value = [0,0];xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];
				if(((xCam_Visual_Val select 5) select 1) == 1) then {if(count xCam_Copied_Objects > 0) then {[xCam_unit,((xCam_Visual_Val select 4) select 6),[1,1,1],1] call xCam_fCalcDistLine}};
			}
			else
			{
				if((xCam_Key_Para select 0) == 0) then
				{
					if(xCam_Asl_Mode == 0) then
					{
						xCam_unit setPosATL [((xCam_unit modelToWorld [0,0,0]) select 0) + (Sin ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * ((xCam_Mouse_Para select 8) * ((xCam_Cam distance xCam_unit) / xCam_Micro_Speed))),((xCam_unit modelToWorld [0,0,0]) select 1) + (Cos ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * ((xCam_Mouse_Para select 8) * ((xCam_Cam distance xCam_unit) / xCam_Micro_Speed))),0 + (xCam_Key_Para select 3)];
					}
					else
					{
						xCam_unit setPosASL [(getPosASL xCam_unit select 0) + (Sin ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * ((xCam_Mouse_Para select 8) * ((xCam_Cam distance xCam_unit) / xCam_Micro_Speed))),(getPosASL xCam_unit select 1) + (Cos ((direction xCam_Logic) + (xCam_Mouse_Para select 7)) * ((xCam_Mouse_Para select 8) * ((xCam_Cam distance xCam_unit) / xCam_Micro_Speed))),xCam_Asl_Value + (xCam_Key_Para select 3)];
						if((xCam_Key_Para select 1) == 1) then {xCam_unit setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false]};
					};
					xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];
				};
			};
			if((xCam_Slo) && (xCam_Asl_Mode == 0)) then {xCam_unit setVectorUp (surfacenormal (getPosATL xCam_unit))} else {xCam_unit setVectorUp [0,0,1]};
			xCam_curPos = xCam_unit modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + (xCam_curPos select 2)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 2);
		}
		else
		{
			if(xCam_Key_Move) then
			{
				call xCam_fCamDirection;
			};
			if(xCam_Asl_Mode == 0) then
			{
				xCam_Mouse_Object setposATL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0 + (xCam_Key_Para select 3)];
			}
			else
			{
				xCam_Mouse_Object setposASL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),xCam_Asl_Value];
			};
			xCam_Mouse_Object setdir (xCam_Key_Para select 4);
			if((xCam_Slo) && (xCam_Asl_Mode == 0)) then {xCam_Mouse_Object setVectorUp (surfacenormal (getPosATL xCam_Mouse_Object))} else {xCam_Mouse_Object setVectorUp [0,0,1]};
			if(((xCam_Visual_Val select 4) select 0) == 1) then {[xCam_Mouse_Object,((xCam_Visual_Val select 4) select 6),[1,1,1]] call xCam_fCalcBoxNorth};
			if(((xCam_Visual_Val select 5) select 1) == 1) then {if(count xCam_Brush_Objects > 0) then {[xCam_Mouse_Object,((xCam_Visual_Val select 4) select 6),[1,1,1],0] call xCam_fCalcDistLine}};			
			if(count xCam_Brush_Objects > 0) then {[xCam_Brush_Objects,((xCam_Visual_Val select 4) select 6),[1,1,1]] call xCam_fCalcBoxBoth};
			xCam_Cam camSetTarget xCam_Logic;
			if((xCam_Mouse_Para select 0) == 1) then {xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a)};
			xCam_curPos = xCam_Logic modelToWorld [0,0,0];xCam_c = (call compile xCam_d);
			xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + (xCam_curPos select 2)];
			xCam_Cam camsetpos xCam_p;
			xCam_Cam camCommit (xCam_Cam_Delay select 2);
		};
	};
	if((xCam_Edit_Values select 10) == 1) then {if(count xCam_Brush_Array > 0) then {{if((!(_x in xCam_PreSelected_Objects)) && (!(_x in xCam_Pre_Vis))) then {[_x,((xCam_Visual_Val select 4) select 6),((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxObject}} foreach xCam_Brush_Array}};
	if(xCam_Brush_Typ == 0) then
	{		
		if(!(xCam_Key_Move)) then
		{
			if(count xCam_PreSelected_Objects > 0) then
			{
				if((xCam_Edit_Values select 10) == 1) then
				{
					{if(!(format["%1",(_x getvariable "xCamDeleted")] == "1")) then {[_x,[0,1,0,1],((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxBrush}} foreach xCam_PreSelected_Objects;
				}
				else
				{
					{if(!(format["%1",(_x getvariable "xCamDeleted")] == "1")) then {[_x,(xCam_Edit_Values select 6),0.02,[0,0.2,1,1]] spawn xCam_fShowBrushSel}} foreach xCam_PreSelected_Objects;
				};
			};
		};
	}
	else
	{
		if((xCam_Edit_Values select 10) == 1) then
		{
			if(!(xCam_Key_Move)) then
			{
				if(count xCam_PreSelected_Objects > 0) then
				{
					{if(!(format["%1",(_x getvariable "xCamDeleted")] == "1")) then {[_x,[0,1,0,1],((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxBrush}} foreach xCam_PreSelected_Objects;
				}
				else
				{
					if(count xCam_Pre_Vis > 0) then {{[_x,[0,1,0,1],((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxBrush} foreach xCam_Pre_Vis};
				};
			};
		};
	};
	if(!(isNull xCam_Working_Dummy)) then {if(xCam_Brush_Typ == 0) then {xCam_Working_Dummy setposATL [((getPosATL xCam_Unit_Selected) select 0),((getPosATL xCam_Unit_Selected) select 1),(xCam_Working_Height select 0)]}};
	if((xCam_Mouse_Para select 4) == 0) then {if(count xCam_Vis_Array > 0) then {if(count xCam_Coordinates == 5) then {[xCam_Coordinates,[1,1,1,1],((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxMulti}}};
	if((xCam_Mouse_Para select 4) == 0) then {if(count xCam_Selected_Objects > 1) then {if(count xCam_Coordinates == 5) then {[xCam_Coordinates,((xCam_Visual_Val select 4) select 6),((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxMulti}} else {if(count xCam_Selected_Objects > 0) then {[(xCam_Selected_Objects select 0),((xCam_Visual_Val select 4) select 6),((xCam_Visual_Val select 4) select 5)] call xCam_fCalcBoxNorth}}};
	if((xCam_Mouse_Para select 4) == 0) then {if(count xCam_Selected_Objects > 1) then {if(!(isNull xCam_Ref_Obj)) then {[xCam_Ref_Obj,[0,1,0,1],[1,1,2]] call xCam_fCalcBoxCurrent}}};
	if(((xCam_Visual_Val select 5) select 2) == 1) then {[] call xCam_fCalcTerraGrid};
	if(isNull xCam_Mouse_Object) then {if(count xCam_BB_Values > 0) then {if(!(format["[%1,%2,%3]",(xCam_BB_Values select 0),(xCam_BB_Values select 1),(xCam_BB_Values select 2)] == "[1,1,1]")) then {[xCam_Unit_Selected,[1,1,1,1],[(xCam_BB_Values select 0),(xCam_BB_Values select 1),(xCam_BB_Values select 2)]] call xCam_fCalcBoxBBV}}};
	xCam_Vector_Pos = screenToWorld xCam_Screen_Pos;xCam_Terrain_Pos setposATL xCam_Vector_Pos;
};