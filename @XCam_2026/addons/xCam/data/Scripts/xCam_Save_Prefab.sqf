//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////
disableSerialization;

private ["_string","_pos","_obj","_type","_i","_c","_data","_index","_selection","_dir","_asl","_scale","_pitch","_pic","_model","_temp","_entry","_rPos","_nPos","_rDir","_rDist","_pref","_arrayA","_arrayB","_arrayC","_io","_b","_terR","_sim","_slope"];

_string = _this select 0;_pos = [];_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;_dir = 0;_pic = "";_model = "";_temp = objNull;_io = 0;_rDir = 0;_rDist = 0;_b = 0;_asl = 0;_scale = 1;_terR = 0;
_selection = xCam_Selected_Objects;xCam_Selected_Objects = [];xCam_Coordinates = [];_entry = "";_rPos = [];_pref = [];_arrayA = [];_arrayB = [];_arrayC = [];_c = 0;_nPos = "";_pitch = [0,0,0];_sim = 1;_slope = 0;

	_data = call compile (xCam_Ref_Obj getvariable "xCamObjData");
	_type = typeof xCam_Ref_Obj;_dir = (_data select 1);
	_pos = (_data select 0);_pref = (call compile (_data select 0));
	_pic = (xCam_Ref_Obj getvariable "xCamPicData");
	_model = (xCam_Ref_Obj getvariable "xCamModData");
	_asl = (call compile (xCam_Ref_Obj getvariable "xCamAslVal"));_scale = (call compile (xCam_Ref_Obj getvariable "xCamScaleVal"));
	_sim = (call compile (xCam_Ref_Obj getvariable "xCamSimMode"));_slope = (call compile (xCam_Ref_Obj getvariable "xCamSlopeVal"));
	_pitch = (call compile (xCam_Ref_Obj getvariable "xCamPitchVal"));
	_arrayA pushback _type;
	{_arrayB pushback _x} foreach [[_type,_pic,_model]];
	_arrayC pushback [_io,_pos,_dir,_scale,_asl,_pitch,_sim,_slope];
	_terR = ((getPosASL xCam_Ref_Obj) select 2);

for "_i" from 0 to ((count _selection) - 1) do
{
	_obj = (_selection select _i);_type = (typeof _obj);_b = _b + 1;
	if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
	{
		_data = call compile (_obj getvariable "xCamObjData");
		if(!(_obj == xCam_Ref_Obj)) then
		{
			_type = typeof _obj;
			_dir = (_data select 1);
			_pos = (call compile (_data select 0));
			_pic = (_obj getvariable "xCamPicData");
			_model = (_obj getvariable "xCamModData");
			if((call compile (_obj getvariable "xCamAslVal")) == -100) then {_asl = -100} else {_asl = (((getPosASL _obj) select 2) - _terR)};
			_scale = (call compile (_obj getvariable "xCamScaleVal"));_pitch = (call compile (_obj getvariable "xCamPitchVal"));
			_sim = (call compile (_obj getvariable "xCamSimMode"));_slope = (call compile (_obj getvariable "xCamSlopeVal"));
			_rPos = [((_pos select 0) - (_pref select 0)),((_pos select 1) - (_pref select 1)),(_pos select 2)];
			_rDir =	((_pos select 0) - (_pref select 0)) atan2 ((_pos select 1) - (_pref select 1));
			_rDist = [_pos,_pref] call BIS_fnc_distance2D;
			_nPos = format["%1",_rPos];
			if(!(_type in _arrayA)) then {_arrayA pushback _type;{_arrayB pushback _x} foreach [[_type,_pic,_model]]};
			_io = (_arrayA find _type);
			if(count _arrayC < 5) then
			{
				_arrayC pushback [_io,_nPos,_dir,_scale,_asl,_pitch,_sim,_slope];
			}
			else
			{
				_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], format["obj_%1",_c], str(_arrayC)] call iniDB_write;
				_i = _i - 1;_c = _c + 1;_arrayC = [];
			};
			if(_b == 50) then
			{
				ctrlSetText[1504, str([_io,_nPos,_dir,_scale,_asl,_pitch,_sim])];_b = 0;
				ctrlSetText[2027, format[" Saving prefab ... %1",_i]];
			};
		};
	};
};

if(count _arrayC > 0) then {_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], format["obj_%1",_c], str(_arrayC)] call iniDB_write};

if(count _arrayB > 0) then
{
	for "_i" from 0 to ((count _arrayB) - 1) do
	{
		_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], format["dat_%1",_i], str(_arrayB select _i)] call iniDB_write;
	};
};
_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], "count", format["%1",(count _selection)]] call iniDB_write;
ctrlshow [2750, false];ctrlenable [2750, false];xCam_Ref_Obj = objNull;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);