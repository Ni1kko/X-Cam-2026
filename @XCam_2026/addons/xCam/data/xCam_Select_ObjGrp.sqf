//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_string","_data","_c","_i"];

_obj = _this select 0;_string = "";_data = [];_c = 0;_i = 0;
if(count _this == 1) then {xCam_Selected_Objects = []};

if(!(format["%1",(_obj getvariable "xCamPreId")] in ["<null>","any"])) then
{
	if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
	{
		_string = ((call compile (_obj getvariable "xCamObjData")) select 2);
		if(!(format["%1",(call compile _string)] in ["<null>","any"])) then
		{
			_data = (call compile _string);_i = (_obj getvariable "xCamPreId");
			for [{_c = 0},{_c < count _data},{_c = _c + 1}] do
			{
				if(((_data select _c) getvariable "xCamPreId") == _i) then {xCam_Selected_Objects pushback (_data select _c)};
			};
			if(count xCam_Selected_Objects > 1) then
			{
				ctrlshow [2750, true];ctrlenable [2750, true];
				xCam_Ref_Obj = _obj;
				if(((xCam_Visual_Val select 5) select 0) == 1) then
				{
					xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
					if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
				}
				else
				{
					xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
				};
				xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
				xCam_Selection_mode = 0;
				[25,1,(count xCam_Selected_Objects)] spawn xCam_fMessageBox;
				//if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
				{[_x,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel} foreach xCam_Selected_Objects;
				[_obj] call xCam_fCheckASL;
			}
			else
			{
				xCam_Selected_Objects = [];[108,1] spawn xCam_fMessageBox;
			};
		};
	};
};