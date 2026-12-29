//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_data","_cdata","_apos","_bpos","_cpos","_dpos","_epos","_dir","_refObj"];

_obj = objNull;_data = [];_apos = [];_bpos = [];_cpos = [];_dpos = [];_epos = [];_dir = 0;_cdata = [];_refObj = objNull;

if(xCam_nMode in [3,4]) then
{
	if(xCam_nMode == 4) then
	{
		if((lbtext[2050, (lbCurSel 2050)]) == "Color Settings") then
		{
			if(!((ctrlText 2059) == "Not defined")) then
			{
				if(count xCam_Color_Copy_Paste > 0) then
				{
					sliderSetPosition [2054, (xCam_Color_Copy_Paste select 0)];sliderSetPosition [2056, (xCam_Color_Copy_Paste select 1)];
					sliderSetPosition [2058, (xCam_Color_Copy_Paste select 2)];sliderSetPosition [2060, (xCam_Color_Copy_Paste select 3)];
					[(xCam_Color_Copy_Paste select 0),2054,0] spawn xCam_fChangeSetting;[(xCam_Color_Copy_Paste select 1),2056,0] spawn xCam_fChangeSetting;
					[(xCam_Color_Copy_Paste select 2),2058,0] spawn xCam_fChangeSetting;[(xCam_Color_Copy_Paste select 3),2060,0] spawn xCam_fChangeSetting;
					sleep 0.2;
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetBackGroundColor xCam_Color_Copy_Paste;
				}
				else
				{
					hintc "No color value copied";
				};
			}
			else
			{
				hintc "This is not a color value.";
			};
		};
	}
	else
	{
		if(count xCam_Selected_Objects > 0) then
		{
			if((count xCam_Selected_Objects > 0) && ((xCam_Key_Para select 0) == 0) && ((xCam_Mouse_Para select 4) == 0)) then
			{
				if(count xCam_Selected_Objects == 1) then {_refObj = (xCam_Selected_Objects select 0)} else {_refObj = xCam_Ref_Obj};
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
				{
					_data = call compile (_x getvariable "xCamObjData");
					_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
					_x setVariable ["xCamObjData",format["%1",_cdata],false];
				}	foreach xCam_Selected_Objects;
			};
		}
		else
		{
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
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);