//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_id","_pos","_apos","_bpos","_cpos","_data","_refObj","_cdata","_obj","_size"];

_id = _this select 0;_pos = [];_apos = [];_bpos = [];_cpos = [];_data = [];_refObj = objNull;_cdata = [];_obj = objNull;_size = 0;

if((count xCam_Selected_Objects > 0) || (!(xCam_Unit_Selected == xCam_Logic))) then
{
	if((xCam_Key_Repeat == 0) && (!(xCam_Searching)))then
	{
		xCam_Key_Repeat = 1;xCam_Searching = true;
		if(count xCam_Selected_Objects > 0) then {if(count xCam_Selected_Objects == 1) then {_refObj = (xCam_Selected_Objects select 0)} else {_refObj = xCam_Ref_Obj}};
		if((xCam_nMode == 3) && ((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 1) == 0)) then
		{
			switch (_id) do
			{
				case 71:	{
								if((!(xCam_Unit_Selected == xCam_Logic)) || (!(isNull xCam_Mouse_Object))) then
								{
									if(isNull xCam_Mouse_Object) then {_obj = xCam_Unit_Selected} else {_obj = xCam_Mouse_Object};
									if((xCam_Key_Para select 5) == 0) then {_size = ((((boundingBoxReal _obj select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))} else {_size = (xCam_Edit_Values select 19)};
									if(xCam_Asl_Mode > 0) then 
									{
										xCam_Asl_Value = xCam_Asl_Value  + _size;
									}
									else
									{
										xCam_Key_Para set[3,((xCam_Key_Para select 3) + _size)];
									};
								}
								else
								{
									if(xCam_Brush_Typ == 0) then
									{
										if((xCam_Key_Para select 5) == 0) then {_size = ((((boundingBoxReal _refObj select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))} else {_size = (xCam_Edit_Values select 19)};
										if((xCam_Global_Change select 1) == 0) then {xCam_Global_Change set[1,((xCam_Global_Change select 1) + _size)]};
										{
											_data = call compile (_x getvariable "xCamObjData");
											_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2) + (xCam_Global_Change select 1)];
											if((call compile (_x getvariable "xCamAslVal")) == -100) then
											{
												_x setposATL _bpos;_x setdir (_data select 1);
											}
											else
											{
												_x setVariable ["xCamAslVal",format["%1",(call compile (_x getvariable "xCamAslVal")) + (xCam_Global_Change select 1)],false];
												_x setposASL [(_bpos select 0),(_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
											};
										}	foreach xCam_Selected_Objects;
										{
											_data = call compile (_x getvariable "xCamObjData");
											_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
											_x setVariable ["xCamObjData",format["%1",_cdata],false];
										}	foreach xCam_Selected_Objects;
									};
								};
							};
				case 72:	{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									_data = direction xCam_Unit_Selected;
									_pos = [((xCam_Unit_Selected modelToWorld [0,((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((xCam_Unit_Selected modelToWorld [0,((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),0 + (xCam_Key_Para select 3)];
									xCam_Logic setPosATL _pos;
									if(!(format["%1",(xCam_Unit_Selected getvariable "xCamAslVal")] in ["<null>","any"])) then
									{
										if((call compile (xCam_Unit_Selected getvariable "xCamAslVal")) == -100) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),(call compile (xCam_Unit_Selected getvariable "xCamAslVal"))];
										};
									}
									else
									{
										if(xCam_Asl_Mode == 0) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),xCam_Asl_Value];
										};
									};
									xCam_Unit_Selected setdir _data;
								}
								else
								{
									if(xCam_Brush_Typ == 0) then
									{
										if((xCam_Key_Para select 0) == 1) then
										{
											
										}
										else
										{
											_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
											_cpos = [((_refObj modelToWorld [0,((((boundingBoxReal _refObj select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((_refObj modelToWorld [0,((((boundingBoxReal _refObj select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),0] call KK_fPositionToString;
											{
												if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
												{
													_data = call compile (_x getvariable "xCamObjData");
													_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
													if((call compile (_x getvariable "xCamAslVal")) == -100) then
													{
														_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];
													}
													else
													{
														_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
													};
													_x setdir (_data select 1);
												};
											}	foreach xCam_Selected_Objects;
										};
										{
											_data = call compile (_x getvariable "xCamObjData");
											_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
											_x setVariable ["xCamObjData",format["%1",_cdata],false];
										}	foreach xCam_Selected_Objects;
									};
								};
							};
				case 77:	{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									_data = direction xCam_Unit_Selected;
									_pos = [((xCam_Unit_Selected modelToWorld [((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((xCam_Unit_Selected modelToWorld [((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),0 + (xCam_Key_Para select 3)];
									xCam_Logic setPosATL _pos;
									if(!(format["%1",(xCam_Unit_Selected getvariable "xCamAslVal")] in ["<null>","any"])) then
									{
										if((call compile (xCam_Unit_Selected getvariable "xCamAslVal")) == -100) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),(call compile (xCam_Unit_Selected getvariable "xCamAslVal"))];
										};
									}
									else
									{
										if(xCam_Asl_Mode == 0) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),xCam_Asl_Value];
										};
									};
									xCam_Unit_Selected setdir _data;
								}
								else
								{
									if(xCam_Brush_Typ == 0) then
									{
										if((xCam_Key_Para select 0) == 1) then
										{
										
										}
										else
										{
											_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
											_cpos = [((_refObj modelToWorld [((((boundingBoxReal _refObj select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((_refObj modelToWorld [((((boundingBoxReal _refObj select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),0] call KK_fPositionToString;
											{
												if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
												{
													_data = call compile (_x getvariable "xCamObjData");
													_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
													if((call compile (_x getvariable "xCamAslVal")) == -100) then
													{
														_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];
													}
													else
													{
														_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
													};
													_x setdir (_data select 1);
												};
											}	foreach xCam_Selected_Objects;
										};
										{
											_data = call compile (_x getvariable "xCamObjData");
											_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
											_x setVariable ["xCamObjData",format["%1",_cdata],false];
										}	foreach xCam_Selected_Objects;
									};
								};
							};
				case 80:	{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									_data = direction xCam_Unit_Selected;
									_pos = [((xCam_Unit_Selected modelToWorld [0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((xCam_Unit_Selected modelToWorld [0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),0 + (xCam_Key_Para select 3)];
									xCam_Logic setPosATL _pos;
									if(!(format["%1",(xCam_Unit_Selected getvariable "xCamAslVal")] in ["<null>","any"])) then
									{
										if((call compile (xCam_Unit_Selected getvariable "xCamAslVal")) == -100) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),(call compile (xCam_Unit_Selected getvariable "xCamAslVal"))];
										};
									}
									else
									{
										if(xCam_Asl_Mode == 0) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),xCam_Asl_Value];
										};
									};
									xCam_Unit_Selected setdir _data;
								}
								else
								{
									if(xCam_Brush_Typ == 0) then
									{
										if((xCam_Key_Para select 0) == 1) then
										{
										
										}
										else
										{
											_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
											_cpos = [((_refObj modelToWorld [0,-((((boundingBoxReal _refObj select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((_refObj modelToWorld [0,-((((boundingBoxReal _refObj select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),0] call KK_fPositionToString;
											{
												if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
												{
													_data = call compile (_x getvariable "xCamObjData");
													_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
													if((call compile (_x getvariable "xCamAslVal")) == -100) then
													{
														_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];
													}
													else
													{
														_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
													};
													_x setdir (_data select 1);
												};
											}	foreach xCam_Selected_Objects;
										};
										{
											_data = call compile (_x getvariable "xCamObjData");
											_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
											_x setVariable ["xCamObjData",format["%1",_cdata],false];
										}	foreach xCam_Selected_Objects;
									};
								};
							};
				case 75:	{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									_data = direction xCam_Unit_Selected;
									_pos = [((xCam_Unit_Selected modelToWorld [-((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((xCam_Unit_Selected modelToWorld [-((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),0 + (xCam_Key_Para select 3)];
									xCam_Logic setPosATL _pos;
									if(!(format["%1",(xCam_Unit_Selected getvariable "xCamAslVal")] in ["<null>","any"])) then
									{
										if((call compile (xCam_Unit_Selected getvariable "xCamAslVal")) == -100) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),(call compile (xCam_Unit_Selected getvariable "xCamAslVal"))];
										};
									}
									else
									{
										if(xCam_Asl_Mode == 0) then
										{
											xCam_Unit_Selected setPosATL _pos;
										}
										else
										{
											xCam_Unit_Selected setPosASL [(_pos select 0),(_pos select 1),xCam_Asl_Value];
										};
									};
									xCam_Unit_Selected setdir _data;
								}
								else
								{
									if(xCam_Brush_Typ == 0) then
									{
										if((xCam_Key_Para select 0) == 1) then
										{
										
										}
										else
										{
											_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
											_cpos = [((_refObj modelToWorld [-((((boundingBoxReal _refObj select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((_refObj modelToWorld [-((((boundingBoxReal _refObj select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),0] call KK_fPositionToString;
											{
												if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
												{
													_data = call compile (_x getvariable "xCamObjData");
													_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
													if((call compile (_x getvariable "xCamAslVal")) == -100) then
													{
														_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];
													}
													else
													{
														_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
													};
													_x setdir (_data select 1);
												};
											}	foreach xCam_Selected_Objects;
										};
										{
											_data = call compile (_x getvariable "xCamObjData");
											_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
											_x setVariable ["xCamObjData",format["%1",_cdata],false];
										}	foreach xCam_Selected_Objects;
									};
								};
							};
				case 79:	{
								if((!(xCam_Unit_Selected == xCam_Logic)) || (!(isNull xCam_Mouse_Object))) then
								{
									if(isNull xCam_Mouse_Object) then {_obj = xCam_Unit_Selected} else {_obj = xCam_Mouse_Object};
									if((xCam_Key_Para select 5) == 0) then {_size = ((((boundingBoxReal _obj select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))} else {_size = (xCam_Edit_Values select 19)};
									if(xCam_Asl_Mode > 0) then 
									{
										xCam_Asl_Value = xCam_Asl_Value  - _size;
									}
									else
									{
										xCam_Key_Para set[3,((xCam_Key_Para select 3) - _size)];
									};
								}
								else
								{
									if(xCam_Brush_Typ == 0) then
									{
										if((xCam_Key_Para select 5) == 0) then {_size = ((((boundingBoxReal _refObj select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))} else {_size = (xCam_Edit_Values select 19)};
										if((xCam_Global_Change select 1) == 0) then {xCam_Global_Change set[1,((xCam_Global_Change select 1) + _size)]};
										{
											_data = call compile (_x getvariable "xCamObjData");
											_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2) - (xCam_Global_Change select 1)];
											if((call compile (_x getvariable "xCamAslVal")) == -100) then
											{
												_x setposATL _bpos;_x setdir (_data select 1);
											}
											else
											{
												_x setVariable ["xCamAslVal",format["%1",(call compile (_x getvariable "xCamAslVal")) - (xCam_Global_Change select 1)],false];
												_x setposASL [(_bpos select 0),(_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
											};
										}	foreach xCam_Selected_Objects;
										{
											_data = call compile (_x getvariable "xCamObjData");
											_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
											_x setVariable ["xCamObjData",format["%1",_cdata],false];
										}	foreach xCam_Selected_Objects;
									};
								};
							};
				Default {};
			};
		};
		sleep 0.1;
		xCam_Searching = false;
	};
};
xCam_Global_Change = [0,0,0,0,0];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);