//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////
disableSerialization;

private ["_string","_pos","_obj","_type","_i","_c","_data","_isDB","_selection","_dir","_pic","_model","_index","_entry","_rPos","_nPos","_rDir","_rDist","_pref","_arrayA","_arrayB","_arrayC","_io","_b","_asl","_scale","_pitch","_terR","_sim","_slope"];

_string = _this select 0;_pos = [];_obj = objNull;_type = "";_data = [];_isDB = false;_i = 0;_dir = 0;_pic = "";_model = "";_index = 0;_io = 0;_rDir = 0;_rDist = 0;_b = 0;_asl = 0;_scale = 0;_sim = 1;_slope = 0;
_selection = xCam_Prefab_Data;xCam_Selected_Objects = [];xCam_Coordinates = [];_entry = "";_rPos = [];_pref = [];_arrayA = [];_arrayB = [];_arrayC = [];_c = 0;_nPos = "";_pitch = 0;_terR = 0;

ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, format[" Change prefab %1 ...",_string]];
{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];

lbclear 2107;

_dbDel = [format["xCam\Library_Pre\%1",_string], format["%1",_string]] call iniDB_deletesection;
if(_dbDel) then
{							
	for "_i" from 0 to ((count _selection) - 1) do
	{
		_obj = (_selection select _i);_type = (typeof _obj);_b = _b + 1;
		if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_data = call compile (_obj getvariable "xCamObjData");
			if(_i == 0) then
			{
				_type = typeof _obj;_dir = (_data select 1);
				_pos = format["%1",(getPosATL _obj)];_pref = (getPosASL _obj);
				_terR = ((getPosASL _obj) select 2);_scale = (call compile (_obj getvariable "xCamScaleVal"));_pitch = (call compile (_obj getvariable "xCamPitchVal"));
				_sim = (call compile (_obj getvariable "xCamSimMode"));_slope = (call compile (_obj getvariable "xCamSlopeVal"));
				_pic = (_obj getvariable "xCamPicData");_model = (_obj getvariable "xCamModData");
				_arrayA pushback _type;
				{_arrayB pushback _x} foreach [[_type,_pic,_model]];
				_arrayC pushback [_io,_pos,_dir,_scale,_terR,_pitch,_sim,_slope];
			}
			else
			{
				_type = typeof _obj;_dir = (_data select 1);
				_pos = (getPosATL _obj);
				if((call compile (_obj getvariable "xCamAslVal")) == -100) then {_asl = -100} else {_asl = (((getPosASL _obj) select 2) - _terR)};
				_scale = (call compile (_obj getvariable "xCamScaleVal"));_pitch = (call compile (_obj getvariable "xCamPitchVal"));
				_sim = (call compile (_obj getvariable "xCamSimMode"));_slope = (call compile (_obj getvariable "xCamSlopeVal"));
				_pic = (_obj getvariable "xCamPicData");_model = (_obj getvariable "xCamModData");
				_rPos = [((_pos select 0) - (_pref select 0)),((_pos select 1) - (_pref select 1)),(_pos select 2)];
				_rDir =	((_pos select 0) - (_pref select 0)) atan2 ((_pos select 1) - (_pref select 1));
				_rDist = [_pos,_pref] call BIS_fnc_distance2D;
				_nPos = format["%1",_rPos];
				if(!(_type in _arrayA)) then {_arrayA set [(count _arrayA),_type];{_arrayB set [(count _arrayB),_x]} foreach [[_type,_pic,_model]]};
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
					ctrlSetText[1504, str([_io,_nPos,_dir])];_b = 0;
					ctrlSetText[2027, format[" Saving prefab ... %1",_i]];
					sleep 0.01;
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
};

xCam_Prefab_Objects = false;
xCam_Cur_Obj_Group = xCam_Old_Obj_Group;
xCam_Cur_Pro_Name = xCam_Old_Pro_Name;
ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};

{deletevehicle _x} foreach xCam_Prefab_Data;

for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
{
	_obj = ((call compile xCam_Cur_Obj_Group) select _i);
	if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_obj getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
	_index = lbAdd [2107, format["%1",(typeof _obj)]];
	lbSetData [2107, _index, (typeof _obj)];
	lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
	lbSetPicture [2107, _index, _data];
	lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
	lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
	ctrlSetText[1504, str(_obj)];
};

ctrlshow [2750, false];ctrlenable [2750, false];xCam_Ref_Obj = objNull;xCam_Prefab_Data = [];
{ctrlenable [_x, true]} foreach [4105,3150,3151,3152,3153,3154];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
ctrlSetText[4102, "Prefabs"];xCam_Prefab_Edit = "";
[32,1] spawn xCam_fMessageBox;