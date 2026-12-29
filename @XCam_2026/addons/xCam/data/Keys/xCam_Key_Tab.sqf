//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_obj","_data","_cdata","_apos","_bpos","_cpos","_dpos","_epos","_dir","_refObj","_list"];

_i = 0;_obj = objNull;_data = [];_apos = [];_bpos = [];_cpos = [];_dpos = [];_epos = [];_dir = 0;_cdata = [];_refObj = objNull;_list = 4205;
if(xCam_Info_Status == 0) then {_list = 4217};

if(count xCam_Selected_Objects > 0) then
{
	if((count xCam_Selected_Objects > 0) && ((xCam_Key_Para select 0) == 0) && ((xCam_Mouse_Para select 4) == 0)) then
	{
		if(count xCam_Selected_Objects == 1) then {_refObj = (xCam_Selected_Objects select 0)} else {_refObj = xCam_Ref_Obj};
		if((ctrlText 4202) == "Adaptation") then
		{
			switch (lbCurSel _list) do
			{
				case 0:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								switch (xCam_Adapt_Dir) do
								{
									case 0:	{
												xCam_Adapt_Dir = 1;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + ((direction xCam_Nearest_Object) - (direction _refObj)))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
											};
									case 1:	{
												xCam_Adapt_Dir = 2;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (((direction xCam_Nearest_Object) - (direction _refObj)) + 90))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
											};
									case 2:	{
												xCam_Adapt_Dir = 3;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (((direction xCam_Nearest_Object) - (direction _refObj)) + 180))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
											};
									case 3:	{
												xCam_Adapt_Dir = 0;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (((direction xCam_Nearest_Object) - (direction _refObj)) + 270))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
											};
									Default {};
								};
							};
						};
				case 1:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								_dir =	(((xCam_Nearest_Object modelToWorld [0,0,0]) select 0) - ((_refObj modelToWorld [0,0,0]) select 0)) atan2 (((xCam_Nearest_Object modelToWorld [0,0,0]) select 1) - ((_refObj modelToWorld [0,0,0]) select 1));
							}
							else
							{
								_dir =	((xCam_Mouse_Pos select 0) - ((_refObj modelToWorld [0,0,0]) select 0)) atan2 ((xCam_Mouse_Pos select 1) - ((_refObj modelToWorld [0,0,0]) select 1));
							};
							if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + ((_dir - ((xCam_Box_Dir select 0) * 90)) - (direction _refObj)))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
						};
				case 2:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_cdata = call compile (xCam_Nearest_Object getvariable "xCamObjData");
									_apos = ((call compile (_cdata select 0)) select 2);
								}
								else
								{
									_apos = ((getPosATL xCam_Nearest_Objec) select 2);
								};
								_data = call compile (_refObj getvariable "xCamObjData");
								_cpos = ((call compile (_data select 0)) select 2);
								if((xCam_Global_Change select 1) == 0) then {xCam_Global_Change set[1,((xCam_Global_Change select 1) + (_apos - _cpos))]};
								{
									_data = call compile (_x getvariable "xCamObjData");
									_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2) + (xCam_Global_Change select 1)];
									if((call compile (_x getvariable "xCamAslVal")) == -100) then
									{
										_x setposATL _bpos;
									}
									else
									{
										_x setposASL [(_bpos select 0),(_bpos select 1),((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)];
										_x setVariable ["xCamAslVal",format["%1",((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)],false];
									};
									_x setdir (_data select 1);
								}	foreach xCam_Selected_Objects;
							};
						};
				case 3:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
								_cpos = [((xCam_Nearest_Object modelToWorld [0,0,0]) select 0),((xCam_Nearest_Object modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
								{
									if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_data = call compile (_x getvariable "xCamObjData");
										_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
										_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];
										_x setdir (_data select 1);
									};
								}	foreach xCam_Selected_Objects;
							};
						};
				case 4:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_cdata = call compile (xCam_Nearest_Object getvariable "xCamObjData");
									_dpos = ((call compile (_cdata select 0)) select 2);
								}
								else
								{
									_dpos = ((getPosATL xCam_Nearest_Objec) select 2);
								};
								_data = call compile (_refObj getvariable "xCamObjData");
								_epos = ((call compile (_data select 0)) select 2);
								_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
								_cpos = [((xCam_Nearest_Object modelToWorld [0,0,0]) select 0),((xCam_Nearest_Object modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
								{
									if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_data = call compile (_x getvariable "xCamObjData");
										_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
										if((call compile (_x getvariable "xCamAslVal")) == -100) then
										{
											_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(((call compile (_data select 0)) select 2) + (_dpos - _epos))];
										}
										else
										{
											_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)];
											_x setVariable ["xCamAslVal",format["%1",((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)],false];
										};
										_x setdir (_data select 1);
									};
								}	foreach xCam_Selected_Objects;
							};
						};
				case 5:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if((xCam_Global_Change select 0) == 0) then
								{
									xCam_Global_Change set[0,((xCam_Global_Change select 0) + ((direction xCam_Nearest_Object) - (direction _refObj)))];
									[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup;
								};
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_cdata = call compile (xCam_Nearest_Object getvariable "xCamObjData");
									_dpos = ((call compile (_cdata select 0)) select 2);
								}
								else
								{
									_dpos = ((getPosATL xCam_Nearest_Objec) select 2);
								};
								_data = call compile (_refObj getvariable "xCamObjData");
								_epos = ((call compile (_data select 0)) select 2);
								_apos = [((_refObj modelToWorld [0,0,0]) select 0),((_refObj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
								_cpos = [((xCam_Nearest_Object modelToWorld [0,0,0]) select 0),((xCam_Nearest_Object modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
								{
									if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_data = call compile (_x getvariable "xCamObjData");
										_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
										if((call compile (_x getvariable "xCamAslVal")) == -100) then
										{
											_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(((call compile (_data select 0)) select 2) + (_dpos - _epos))];
										}
										else
										{
											_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)];
											_x setVariable ["xCamAslVal",format["%1",((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)],false];
										};
										_x setdir (_data select 1);
									};
								}	foreach xCam_Selected_Objects;
							};
						};
				Default  {[44,1] spawn xCam_fMessageBox};
			};
			if((lbCurSel _list) in [2,3,4,5]) then
			{
				{
					_data = call compile (_x getvariable "xCamObjData");
					_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
					_x setVariable ["xCamObjData",format["%1",_cdata],false];
				}	foreach xCam_Selected_Objects;
			};
		}
		else
		{
			switch (xCam_Adapt_Dir) do
			{
				case 0:	{
							xCam_Adapt_Dir = 1;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + ((direction xCam_Nearest_Object) - (direction _refObj)))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
						};
				case 1:	{
							xCam_Adapt_Dir = 2;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (((direction xCam_Nearest_Object) - (direction _refObj)) + 90))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
						};
				case 2:	{
							xCam_Adapt_Dir = 3;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (((direction xCam_Nearest_Object) - (direction _refObj)) + 180))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
						};
				case 3:	{
							xCam_Adapt_Dir = 0;if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (((direction xCam_Nearest_Object) - (direction _refObj)) + 270))];[(getPosATL _refObj select 0),(getPosATL _refObj select 1)] call xCam_fRotateGroup};
						};
				Default {};
			};
		};
	};
}
else
{
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		_refObj = xCam_Unit_Selected;
		if((ctrlText 4202) == "Adaptation") then
		{
			switch (lbCurSel _list) do
			{
				case 0:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								player globalchat str(xCam_Adapt_Dir);
								switch (xCam_Adapt_Dir) do
								{
									case 0:	{
												xCam_Adapt_Dir = 1;xCam_Key_Para set[4,(direction xCam_Nearest_Object)];xCam_Basis_Dir = (xCam_Key_Para select 4);
											};
									case 1:	{
												xCam_Adapt_Dir = 2;xCam_Key_Para set[4,((direction xCam_Nearest_Object) + 90)];xCam_Basis_Dir = (xCam_Key_Para select 4);
											};
									case 2:	{
												xCam_Adapt_Dir = 3;xCam_Key_Para set[4,((direction xCam_Nearest_Object) + 180)];xCam_Basis_Dir = (xCam_Key_Para select 4);
											};
									case 3:	{
												xCam_Adapt_Dir = 0;xCam_Key_Para set[4,((direction xCam_Nearest_Object) + 270)];xCam_Basis_Dir = (xCam_Key_Para select 4);
											};
									Default {};
								};
							};
						};
				case 1:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								_dir = (((xCam_Nearest_Object modelToWorld [0,0,0]) select 0) - ((_refObj modelToWorld [0,0,0]) select 0)) atan2 (((xCam_Nearest_Object modelToWorld [0,0,0]) select 1) - ((_refObj modelToWorld [0,0,0]) select 1));
							}
							else
							{
								_dir = ((xCam_Mouse_Pos select 0) - ((_refObj modelToWorld [0,0,0]) select 0)) atan2 ((xCam_Mouse_Pos select 1) - ((_refObj modelToWorld [0,0,0]) select 1));
							};
							xCam_Key_Para set[4,(xCam_Key_Para select 4) + ((_dir - ((xCam_Box_Dir select 0) * 90)) - (direction _refObj))];xCam_Basis_Dir = (xCam_Key_Para select 4);
						};
				case 2:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)} else {_apos = ((getPosATL xCam_Nearest_Object) select 2);xCam_Key_Para set[3, _apos]};
							};
						};
				case 3:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_cdata = call compile (xCam_Nearest_Object getvariable "xCamObjData");
									//xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
									xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
								}
								else
								{
									xCam_Unit_Selected setposATL [((getPosATL xCam_Nearest_Object) select 0),((getPosATL xCam_Nearest_Object) select 1),(xCam_Key_Para select 3)];xCam_Unit_Selected setposATL [((getPosATL xCam_Nearest_Object) select 0),((getPosATL xCam_Nearest_Object) select 1),(xCam_Key_Para select 3)];
								};
							};
						};
				case 4:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_cdata = call compile (xCam_Nearest_Object getvariable "xCamObjData");
									_data = call compile (_refObj getvariable "xCamObjData");
									_apos = ((call compile (_cdata select 0)) select 2);
									if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)} else {xCam_Key_Para set[3, _apos]};
									//xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
									xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
								}
								else
								{
									if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)} else {_apos = ((getPosATL xCam_Nearest_Object) select 2);xCam_Key_Para set[3, _apos]};
									xCam_Unit_Selected setposATL [((getPosATL xCam_Nearest_Object) select 0),((getPosATL xCam_Nearest_Object) select 1),(xCam_Key_Para select 3)];xCam_Unit_Selected setposATL [((getPosATL xCam_Nearest_Object) select 0),((getPosATL xCam_Nearest_Object) select 1),(xCam_Key_Para select 3)];
								};
							};
						};
				case 5:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								xCam_Key_Para set[4,(direction xCam_Nearest_Object)];xCam_Basis_Dir = (xCam_Key_Para select 4);
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_cdata = call compile (xCam_Nearest_Object getvariable "xCamObjData");
									_data = call compile (_refObj getvariable "xCamObjData");
									_apos = ((call compile (_cdata select 0)) select 2);
									if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = ((ATLtoASL (getPosATL _refObj)) select 2)} else {xCam_Key_Para set[3, _apos]};
									//xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
									xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
								}
								else
								{
									if(xCam_Asl_Mode > 0) then {xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2)} else {_apos = ((getPosATL xCam_Nearest_Object) select 2);xCam_Key_Para set[3, _apos]};
									xCam_Unit_Selected setposATL [((getPosATL xCam_Nearest_Object) select 0),((getPosATL xCam_Nearest_Object) select 1),(xCam_Key_Para select 3)];xCam_Unit_Selected setposATL [((getPosATL xCam_Nearest_Object) select 0),((getPosATL xCam_Nearest_Object) select 1),(xCam_Key_Para select 3)];
								};
							};
						};
				case 6:	{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(xCam_Asl_Mode > 0) then
								{
									xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2);
								} 
								else 
								{
									_apos = (((getPosASL xCam_Nearest_Object) select 2) - (getTerrainHeightASL (getPosATL xCam_Unit_Selected)));xCam_Key_Para set[3, _apos];
								};
							};
						};
				Default  {[44,1] spawn xCam_fMessageBox};
			};
		}
		else
		{
			switch (xCam_Adapt_Dir) do
			{
				case 0:	{
							xCam_Adapt_Dir = 1;if(!(isNull xCam_Nearest_Object)) then {xCam_Key_Para set[4,(direction xCam_Nearest_Object)];xCam_Basis_Dir = (xCam_Key_Para select 4)};
						};
				case 1:	{
							xCam_Adapt_Dir = 2;if(!(isNull xCam_Nearest_Object)) then {xCam_Key_Para set[4,((direction xCam_Nearest_Object) + 90)];xCam_Basis_Dir = (xCam_Key_Para select 4)};
						};
				case 2:	{
							xCam_Adapt_Dir = 3;if(!(isNull xCam_Nearest_Object)) then {xCam_Key_Para set[4,((direction xCam_Nearest_Object) + 180)];xCam_Basis_Dir = (xCam_Key_Para select 4)};
						};
				case 3:	{
							xCam_Adapt_Dir = 0;if(!(isNull xCam_Nearest_Object)) then {xCam_Key_Para set[4,((direction xCam_Nearest_Object) + 270)];xCam_Basis_Dir = (xCam_Key_Para select 4)};
						};
				Default {};
			};
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);