//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_wx","_wy","_apos","_bpos","_cpos","_i","_group","_obj","_data","_s","_dist","_dir","_code"];

_wX = _this select 0;_wY = _this select 1;_apos = [];_bpos = [];_cpos = [];_i = 0;_obj = objNull;_s = 0;_data = [];_dist = 0;_dir = 0;_code = "";

if(!(xCam_Loading)) then
{
	xCam_Loading = true;
	switch (lbText[5031, lbCurSel 5031]) do
	{
		case "X-Axis scattering":	{
										if((ctrlText 5033) == "BoundingBoxSize") then {_dist = ((boundingBoxReal xCam_Ref_Obj select 1) select 0)} else {_dist = (call compile (ctrlText 5033))};
										if(_wY < 0) then {_code = {(_x modelToWorldVisual [0 - (_dist * _foreachIndex),0,0])}} else {_code = {(_x modelToWorldVisual [0 + (_dist * _foreachIndex),0,0])}};
									};
		case "Y-Axis scattering":	{
										if((ctrlText 5033) == "BoundingBoxSize") then {_dist = ((boundingBoxReal xCam_Ref_Obj select 1) select 1)} else {_dist = (call compile (ctrlText 5033))};
										if(_wY < 0) then {_code = {(_x modelToWorldVisual [0,0 - (_dist * _foreachIndex),0])}} else {_code = {(_x modelToWorldVisual [0,0 + (_dist * _foreachIndex),0])}};
									};
		case "Z-Axis scattering":	{
										if((ctrlText 5033) == "BoundingBoxSize") then {_dist = ((boundingBoxReal xCam_Ref_Obj select 1) select 2)} else {_dist = (call compile (ctrlText 5033))};
										if(_wY < 0) then {_code = {(0 - (_dist * _foreachIndex))}} else {_code = {(0 + (_dist * _foreachIndex))}};
									};
		Default {};
	};
	
	if(_dist > 0) then
	{
		if((lbText[5031, lbCurSel 5031]) == "Z-Axis scattering") then
		{
			{
				if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					_data = call compile (_x getvariable "xCamObjData");
					if((call compile (_x getvariable "xCamAslVal")) == -100) then
					{
						_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(((call compile (_data select 0)) select 2) + (call _code))];
						_x setVariable ["xCamPosData",_bpos call KK_fPositionToString,false];
						_x setposATL _bpos;_x setdir (_data select 1);
					}
					else
					{
						_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)];
						_x setVariable ["xCamPosData",_bpos call KK_fPositionToString,false];
						_x setposASL [(_bpos select 0),(_bpos select 1),((call compile (_x getvariable "xCamAslVal")) + (call _code))];_x setdir (_data select 1);
					};
				};
			}	foreach xCam_Selected_Objects;
			{
				_data = call compile (_x getvariable "xCamObjData");
				_data set[0,(call compile (_x getvariable "xCamPosData")) call KK_fPositionToString];
				if(!((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVariable ["xCamAslVal",format["%1",((call compile (_x getvariable "xCamAslVal")) + (call _code))],false]};
				_x setVariable ["xCamObjData",format["%1",_data],false];
			}	foreach xCam_Selected_Objects;
		}
		else
		{
			{
				if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					_cpos = (call _code) call KK_fPositionToString;
					_data = call compile (_x getvariable "xCamObjData");
					if((call compile (_x getvariable "xCamAslVal")) == -100) then
					{
						_x setPosATL [((call compile _cpos) select 0),((call compile _cpos) select 1),((call compile (_data select 0)) select 2)];
					}
					else
					{
						_x setPosASL [((call compile _cpos) select 0),((call compile _cpos) select 1),(call compile (_x getvariable "xCamAslVal"))];
					};
					_x setdir (_data select 1);
					if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
				};
			}	foreach xCam_Selected_Objects;
			/*
			{
				_data = call compile (_x getvariable "xCamObjData");
				_data set[0,[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString];
				_x setVariable ["xCamObjData",format["%1",_data],false];
			}	foreach xCam_Selected_Objects;
			*/
		};
	};
	xCam_Loading = false;
};

xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);