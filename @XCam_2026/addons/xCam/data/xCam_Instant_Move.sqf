//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_apos","_bpos","_cpos","_i","_group","_obj","_data","_s","_dist","_dir","_aslDif"];

_apos = [];_bpos = [];_cpos = [];_i = 0;_obj = objNull;_s = 0;_data = [];_dist = 0;_dir = 0;_aslDif = 0;

if(!(xCam_Loading)) then
{
	xCam_Loading = true;
	
	ctrlshow [2750, true];ctrlenable [2750, true];
	if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then
	{
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		ctrlSetText[2027, " Please wait ..."];ctrlSetText[1504, format[" Saving %1 objects",(count xCam_Selected_Objects)]];
		{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
	};
	if(!(isNull xCam_Ref_Obj)) then
	{
		_apos = [((xCam_Ref_Obj modelToWorld [0,0,0]) select 0),((xCam_Ref_Obj modelToWorld [0,0,0]) select 1),0] call KK_fPositionToString;
		_cpos = [(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),0] call KK_fPositionToString;
		_aslDif = ((getTerrainHeightASL [((xCam_Ref_Obj modelToWorld [0,0,0]) select 0),((xCam_Ref_Obj modelToWorld [0,0,0]) select 1)]) - (getTerrainHeightASL (xCam_Mouse_Pos)));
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
					_x setVariable ["xCamAslVal",format["%1",((call compile (_x getvariable "xCamAslVal")) - _aslDif)],false];
					_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
				};
				_x setdir (_data select 1);
				if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
			};
		}	foreach xCam_Selected_Objects;
		
		_cpos = [(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),0] call KK_fPositionToString;
		{
			_data = call compile (_x getvariable "xCamObjData");
			_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
			if((call compile (_x getvariable "xCamAslVal")) == -100) then
			{
				_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];_x setdir (_data select 1);
			}
			else
			{
				_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
			};
			if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
			_data set[0,[((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)] call KK_fPositionToString];
			_x setVariable ["xCamObjData",format["%1",_data],false];
		}	foreach xCam_Selected_Objects;
	};

	ctrlshow [1051, true];ctrlenable [1051, true];
	xCam_Axis_Value = [0,0];xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];xCam_Mouse_Para set [9,0];
	xCam_Loading = false;
};

if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then {{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030]};
ctrlshow [2750, false];ctrlenable [2750, false];ctrlshow [1051, false];ctrlenable [1051, false];
xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);