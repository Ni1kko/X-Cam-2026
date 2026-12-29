//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_data","_mode","_entry","_action","_index","_array"];

_data = _this select 0;_mode = _this select 1;_entry = [];_action = true;_i = 0;_index = 0;_array = [];

if((xCam_List_Status select 0) == 0) then {[0,0,0,0,0,0] spawn xCam_fPressList};

ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create temporary favorite ..."];
ctrlSetText[1504, "Please wait ..."];
{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];

lbclear 4005;_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
ctrlSetText[4002, "Temp"];

if(_mode == 3) then
{
	for "_i" from 0 to ((count _data) - 1) do
	{
		_entry = (_data select _i);
		if(!((_entry select 0) in _array)) then
		{
			_index = lbAdd [4005, (_entry select 0)];lbSetData [4005, _index, format["%1",_entry]];
			lbSetPicture [4005, _index, (_entry select 1)];
			lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [4005, _index, _entry];
			lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
			_array pushback (_entry select 0);
			ctrlSetText[1504, str(_entry select 0)];
		};
	};
}
else
{
	for "_i" from 0 to ((count _data) - 1) do
	{
		_entry = (_data select _i);
		if(!((_entry select 0) in _array)) then
		{
			_index = lbAdd [4005, (_entry select 0)];lbSetData [4005, _index, format["%1",_entry]];
			lbSetPicture [4005, _index, (_entry select 1)];
			lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [4005, _index, _entry];
			lbsetcolor[4005, _index, ((cXam_Color_Array select 8) select 0)];
			_array pushback (_entry select 0);
			ctrlSetText[1504, str(_entry select 0)];
		};
	};
	if(_mode == 0) then
	{
		if((lbsize 4005) > 1) then
		{
			ctrlshow [2750, true];ctrlenable [2750, true];
			lbSetCurSel [4005, 1];
			sleep 0.3;
			xCam_Logic setposATL (getPosATL xCam_Unit_Selected);
			xCam_Mouse_Object = xCam_Unit_Selected;
			xCam_Unit_Selected = objNull;
			_type = (typeof xCam_Mouse_Object);xCam_Brush_Typ = 5;
			[_type] execVM "\xCam\xCam\data\xCam_Show_Single.sqf";xCam_Nearest_Object = objNull;
		};
	}
	else
	{
		_array = _data select (random ((count _data) - 1));
		_obj = createVehicle [(_array select 0), (getPosATL xCam_Logic), [], 0, "NONE"];
		if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
		_obj setVariable ["xCamPicData",(_array select 1),false];
		_obj setVariable ["xCamModData",(_array select 2),false];
		xCam_Temp_Created = _obj;
		_obj setVectorUp [0,0,1];
		xCam_Unit_Selected = _obj;
		xCam_Mouse_Object = objNull;
		if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
		{
			_type = (typeof xCam_Unit_Selected);xCam_Brush_Typ = 3;
			[_type] execVM "\xCam\xCam\data\xCam_Show_Multi.sqf";xCam_Nearest_Object = objNull;
		};
	};
};
if(_mode < 3) then {xCam_Select_Vis = false};
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];