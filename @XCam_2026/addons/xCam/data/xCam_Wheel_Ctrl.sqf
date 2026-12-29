//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_wX","_wY","_x","_ref","_entry","_dist","_dir","_apos","_bpos","_cpos","_data"];

_wX = _this select 0;
_wY = _this select 1;
_x = 0;_ref = 0;_entry = "";_dir = 0;_dist = 0;_apos = [];_bpos = [];_cpos = [];_data = [];

xCam_Mouse_Para set [3,1];

if((count xCam_Selected_Objects > 0) && (((xCam_Key_Para select 0) == 1) || ((xCam_Key_Para select 5) == 1) || ((xCam_Key_Para select 6) == 1) || ((xCam_Key_Para select 1) == 1))) then
{
	if((xCam_Key_Para select 0) == 1) then
	{
		if(_wY < 0) then
		{
			xCam_Global_Change set[0,((xCam_Global_Change select 0) - (xCam_Edit_Values select 1))];
		}
		else
		{
			xCam_Global_Change set[0,((xCam_Global_Change select 0) + (xCam_Edit_Values select 1))];
		};
	}
	else
	{
		if((xCam_Key_Para select 1) == 1) then
		{
			if(!(isNull xCam_Ref_Obj)) then {_ref = (((((boundingBoxReal xCam_Ref_Obj select 1) select 2) * 2) * (xCam_BB_Values select 2)) * (xCam_Edit_Values select 2))} else {_ref = (((((boundingBoxReal (xCam_Selected_Objects select 0) select 1) select 2) * 2) * (xCam_BB_Values select 2)) * (xCam_Edit_Values select 2))};
			if((!(isNull xCam_Ref_Obj)) || (count xCam_Selected_Objects == 1)) then
			{
				if(_wY < 0) then
				{
					xCam_Global_Change set[1,((xCam_Global_Change select 1) - _ref)];
				}
				else
				{
					xCam_Global_Change set[1,((xCam_Global_Change select 1) + _ref)];
				};
			}
			else
			{
				if(_wY < 0) then
				{
					xCam_Global_Change set[1,((xCam_Global_Change select 1) - _ref)];
				}
				else
				{
					xCam_Global_Change set[1,((xCam_Global_Change select 1) + _ref)];
				};
			};
		}
		else
		{
			if((xCam_Key_Para select 5) == 1) then
			{
				if(!(xCam_Object_Refresh)) then
				{
					if(_wY < 0) then
					{
						xCam_Global_Change set[2,((xCam_Global_Change select 2) - (xCam_Edit_Values select 1))];
					}
					else
					{
						xCam_Global_Change set[2,((xCam_Global_Change select 2) + (xCam_Edit_Values select 1))];
					};
				};
			}
			else
			{
				xCam_Global_Change set[2,360];
			};
		};
	};
}
else
{
	if(((!(isNull xCam_Mouse_Object)) || (!((xCam_Unit_Selected == xCam_Logic)))) && (({_x == 1} count [(xCam_Key_Para select 0),(xCam_Key_Para select 1),(xCam_Key_Para select 2)]) > 0)) then
	{
		if(_wY < 0) then
		{
			if((xCam_Key_Para select 0) == 1) then
			{
				xCam_Key_Para set[4,((xCam_Key_Para select 4) - (xCam_Edit_Values select 1))];xCam_Basis_Dir = (xCam_Key_Para select 4);
				if(!(isNull xCam_Mouse_Object)) then
				{
					xCam_Mouse_Object setdir ((direction xCam_Mouse_Object) - (xCam_Edit_Values select 1));
				}
				else
				{
					if(count xCam_BB_Values > 0) then
					{
						if((xCam_BB_Values select 3) > 0) then
						{
							if((xCam_BB_Values select 3) == 1) then
							{
								xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),0];
								_apos = xCam_Basis_Pos call KK_fPositionToString;
								_dist = [[(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),(getPosATL xCam_Unit_Selected select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
								_dir = (((getPosATL xCam_Unit_Selected select 0) - ((call compile _apos) select 0)) atan2 ((getPosATL xCam_Unit_Selected select 1) - ((call compile _apos) select 1)));
								_bpos = [((call compile _apos) select 0) + (Sin (_dir - (xCam_Edit_Values select 1)) * _dist),((call compile _apos) select 1) + (Cos (_dir - (xCam_Edit_Values select 1)) * _dist),(getPosATL xCam_Unit_Selected select 2)];
								xCam_Unit_Selected setposATL _bpos;xCam_Unit_Selected setdir ((direction xCam_Unit_Selected) - (xCam_Edit_Values select 1));
							}
							else
							{
								xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 180) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 180) * (xCam_BB_Values select 4)),0];
								_apos = xCam_Basis_Pos call KK_fPositionToString;
								_dist = [[(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),(getPosATL xCam_Unit_Selected select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
								_dir = (((getPosATL xCam_Unit_Selected select 0) - ((call compile _apos) select 0)) atan2 ((getPosATL xCam_Unit_Selected select 1) - ((call compile _apos) select 1)));
								_bpos = [((call compile _apos) select 0) + (Sin (_dir - (xCam_Edit_Values select 1)) * _dist),((call compile _apos) select 1) + (Cos (_dir - (xCam_Edit_Values select 1)) * _dist),(getPosATL xCam_Unit_Selected select 2)];
								xCam_Unit_Selected setposATL _bpos;xCam_Unit_Selected setdir ((direction xCam_Unit_Selected) - (xCam_Edit_Values select 1));
							};
						};
					};
				};
			}
			else
			{
				if((xCam_Key_Para select 1) == 1) then
				{
					if(!(isNull xCam_Unit_Selected)) then
					{
						_ref = (((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 2) * (xCam_BB_Values select 2)) * (xCam_Edit_Values select 2));
						if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = xCam_Asl_Value - _ref} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) - _ref)]};
						if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setposATL [((getPosATL xCam_Mouse_Object) select 0),((getPosATL xCam_Mouse_Object) select 1),((getPosATL xCam_Mouse_Object) select 2) - _ref]};
					}
					else
					{
						if(!(isNull xCam_Mouse_Object)) then
						{
							_ref = (((((boundingBoxReal xCam_Mouse_Object select 1) select 2) * 2) * (xCam_BB_Values select 2)) * (xCam_Edit_Values select 2));
							if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = xCam_Asl_Value - _ref} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) - _ref)]};
							xCam_Mouse_Object setposATL [((getPosATL xCam_Mouse_Object) select 0),((getPosATL xCam_Mouse_Object) select 1),((getPosATL xCam_Mouse_Object) select 2) - _ref];
						};
					};
				}
				else
				{
					
				};
			};
		}
		else
		{
			if((xCam_Key_Para select 0) == 1) then
			{
				xCam_Key_Para set[4,((xCam_Key_Para select 4) + (xCam_Edit_Values select 1))];xCam_Basis_Dir = (xCam_Key_Para select 4);
				if(!(isNull xCam_Mouse_Object)) then
				{
					xCam_Mouse_Object setdir ((direction xCam_Mouse_Object) + (xCam_Edit_Values select 1));
				}
				else
				{
					if((xCam_BB_Values select 3) > 0) then
					{
						if((xCam_BB_Values select 3) == 1) then
						{
							xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),0];
							_apos = xCam_Basis_Pos call KK_fPositionToString;
							_dist = [[(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),(getPosATL xCam_Unit_Selected select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
							_dir = (((getPosATL xCam_Unit_Selected select 0) - ((call compile _apos) select 0)) atan2 ((getPosATL xCam_Unit_Selected select 1) - ((call compile _apos) select 1)));
							_bpos = [((call compile _apos) select 0) + (Sin (_dir + (xCam_Edit_Values select 1)) * _dist),((call compile _apos) select 1) + (Cos (_dir + (xCam_Edit_Values select 1)) * _dist),(getPosATL xCam_Unit_Selected select 2)];
							xCam_Unit_Selected setposATL _bpos;xCam_Unit_Selected setdir ((direction xCam_Unit_Selected) + (xCam_Edit_Values select 1));
						}
						else
						{
							xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 180) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 180) * (xCam_BB_Values select 4)),0];
							_apos = xCam_Basis_Pos call KK_fPositionToString;
							_dist = [[(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),(getPosATL xCam_Unit_Selected select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
							_dir = (((getPosATL xCam_Unit_Selected select 0) - ((call compile _apos) select 0)) atan2 ((getPosATL xCam_Unit_Selected select 1) - ((call compile _apos) select 1)));
							_bpos = [((call compile _apos) select 0) + (Sin (_dir + (xCam_Edit_Values select 1)) * _dist),((call compile _apos) select 1) + (Cos (_dir + (xCam_Edit_Values select 1)) * _dist),(getPosATL xCam_Unit_Selected select 2)];
							xCam_Unit_Selected setposATL _bpos;xCam_Unit_Selected setdir ((direction xCam_Unit_Selected) + (xCam_Edit_Values select 1));
						};
					};
				};
			}
			else
			{
				if((xCam_Key_Para select 1) == 1) then
				{
					if(!(isNull xCam_Unit_Selected)) then
					{
						_ref = (((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 2) * (xCam_BB_Values select 2)) * (xCam_Edit_Values select 2));
						if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = xCam_Asl_Value + _ref} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) + _ref)]};
						if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setposATL [((getPosATL xCam_Mouse_Object) select 0),((getPosATL xCam_Mouse_Object) select 1),((getPosATL xCam_Mouse_Object) select 2) + _ref]};
					}
					else
					{
						if(!(isNull xCam_Mouse_Object)) then
						{
							_ref = (((((boundingBoxReal xCam_Mouse_Object select 1) select 2) * 2) * (xCam_BB_Values select 2)) * (xCam_Edit_Values select 2));
							if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = xCam_Asl_Value + _ref} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) + _ref)]};
							if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setposATL [((getPosATL xCam_Mouse_Object) select 0),((getPosATL xCam_Mouse_Object) select 1),((getPosATL xCam_Mouse_Object) select 2) + _ref]};
						};
					};
				}
				else
				{
					
				};
			};
		};
	}
	else
	{
		if((xCam_Key_Para select 0) == 1) then
		{
			if(xCam_Brush_Typ > 0) then
			{
				if(_wY < 0) then
				{
					if((xCam_Brush_Data select 0) > 1) then {xCam_Brush_Data set[0,((xCam_Brush_Data select 0) - 1)]};
				}
				else
				{
					xCam_Brush_Data set[0,((xCam_Brush_Data select 0) + 1)];
				};
				if(xCam_Brush_Typ < 3) then {[14,1] spawn xCam_fMessageBox} else {[57,1] spawn xCam_fMessageBox};
			};
		}
		else
		{
			if((xCam_Key_Para select 1) == 1) then
			{
				if(xCam_Brush_Typ > 0) then
				{
					if(xCam_Brush_Typ < 3) then
					{
						if(_wY < 0) then
						{
							if((xCam_Brush_Data select 1) > 0) then {xCam_Brush_Data set[1,((xCam_Brush_Data select 1) - 0.5)]};
						}
						else
						{
							xCam_Brush_Data set[1,((xCam_Brush_Data select 1) + 0.5)];
						};
						[14,1] spawn xCam_fMessageBox;
					}
					else
					{
						if(_wY < 0) then
						{
							if((xCam_Brush_Data select 2) > 0) then {xCam_Brush_Data set[2,((xCam_Brush_Data select 2) - 0.5)]};
						}
						else
						{
							xCam_Brush_Data set[2,((xCam_Brush_Data select 2) + 0.5)];
						};
						[57,1] spawn xCam_fMessageBox;
					};
				};
			}
			else
			{
				if((xCam_Camera_Control select 3) == 0) then
				{
					if(_wY < 0) then
					{
						if(((xCam_Cam_Para select 1) + (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9)))) < (xCam_Cam_Para select 8)) then
						{
							xCam_Cam_Para set [1, ((xCam_Cam_Para select 1) + (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9))))];
						}
						else
						{
							xCam_Cam_Para set [1, (xCam_Cam_Para select 8)];
						};
					}
					else
					{
						if(((xCam_Cam_Para select 1) - (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9)))) > (xCam_Cam_Para select 10)) then
						{
							xCam_Cam_Para set [1, ((xCam_Cam_Para select 1) - (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9))))];
						}
						else
						{
							xCam_Cam_Para set [1, (xCam_Cam_Para select 10)];
						};
					};
				}
				else
				{
					if(_wY < 0) then
					{
						if(((xCam_Cam_Para select 1) - (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9)))) > (xCam_Cam_Para select 10)) then
						{
							xCam_Cam_Para set [1, ((xCam_Cam_Para select 1) - (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9))))];
						}
						else
						{
							xCam_Cam_Para set [1, (xCam_Cam_Para select 10)];
						};
					}
					else
					{
						if(((xCam_Cam_Para select 1) + (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9)))) < (xCam_Cam_Para select 8)) then
						{
							xCam_Cam_Para set [1, ((xCam_Cam_Para select 1) + (1 + (((xCam_Cam_Para select 1) / 200) * (xCam_Cam_Para select 9))))];
						}
						else
						{
							xCam_Cam_Para set [1, (xCam_Cam_Para select 8)];
						};
					};
				};
			};
		};
	};
};

sleep 0.1;
xCam_Mouse_Para set [3,0];