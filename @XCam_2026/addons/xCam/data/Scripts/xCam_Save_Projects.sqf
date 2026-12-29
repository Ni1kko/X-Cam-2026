//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_database","_string","_altstring","_isDB","_pos","_i","_e","_action","_entry","_array","_c","_data","_typ","_pic","_mod","_b","_r","_f","_to","_db","_pfi","_scale","_asl","_pitch","_slope","_sim","_n","_ini"];

_database = _this select 0;_string = "";_altstring = "";_pos = [];_i = 0;_c = 0;_action = true;_entry = [];_array = [];_data = [];_typ = [];_pic = [];_mod = [];_b = 0;_r = 0;_f = 0;_e = 0;_to = [];_isDB = false;_db = "";_pfi = "";_scale = "1";_asl = 0;_pitch = [0,0,0];_slope = 0;_sim = 1;_n = -1;_ini = [];

if(count _dataBase > 0) then
{
	ctrlshow [2750, true];ctrlenable [2750, true];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Saving project ..."];
	{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
	{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
	
	for "_e" from 0 to ((count _database) - 1) do
	{
		_string = format["%1_%2",xCam_World,(_database select _e)];
		_altstring = format["%1_%2_0",xCam_World,(_database select _e)];
		_action = true;_i = 0;_to = [];_c = 0;
		ctrlSetText[2027, format[" Saving project %1 ...",_string]];
		_i = 0;_typ = [];_pic = [];_mod = [];_f = 0;
		if(!((_database select _e) == "")) then
		{
			{
				if(!(format["%1",typeof _x] in _typ)) then
				{
					_typ pushback format["%1",typeof _x];
					_pic pushback format["%1",(_x getvariable "xCamPicData")];
					_mod pushback format["%1",(_x getvariable "xCamModData")];
				};
				if(!(format["%1",(_x getvariable "xCamInitLine")] in ["<null>","any"])) then
				{
					if(!(format["%1",(_x getvariable "xCamInitLine")] in _ini)) then {_ini pushback format["%1",(_x getvariable "xCamInitLine")]};
				};
			}	foreach (call compile _altstring);
			
			[format["xCam\Library_Pro\%1",_string], format["Group_%1",_c]] call iniDB_deletesection;
			
			for "_i" from 0 to ((count (call compile _altstring)) - 1) do
			{
				_obj = ((call compile _altstring) select _i);
				if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					if(!(format["%1",(_obj getvariable "xCamPreId")] in ["<null>","any"])) then {_pfi = call compile (_obj getvariable "xCamPreId")} else {_pfi = -1};
					if(!(format["%1",(_obj getvariable "xCamScaleVal")] in ["<null>","any"])) then {_scale = call compile (_obj getvariable "xCamScaleVal")} else {_scale = 1};
					if(!(format["%1",(_obj getvariable "xCamAslVal")] in ["<null>","any"])) then {_asl = call compile (_obj getvariable "xCamAslVal")} else {_asl = 0};
					if(!(format["%1",(_obj getvariable "xCamPitchVal")] in ["<null>","any"])) then {_pitch = call compile (_obj getvariable "xCamPitchVal")} else {_pitch = [0,0,0]};
					if(!(format["%1",(_obj getvariable "xCamSlopeVal")] in ["<null>","any"])) then {_slope = call compile (_obj getvariable "xCamSlopeVal")} else {_slope = 0};
					if(!(format["%1",(_obj getvariable "xCamSimMode")] in ["<null>","any"])) then {_sim = call compile (_obj getvariable "xCamSimMode")} else {_sim = 1};
					_r = (_typ find format["%1",typeof _obj]);_n = -1;
					if(!(format["%1",(_obj getvariable "xCamInitLine")] in ["<null>","any"])) then {_n = (_ini find format["%1",(_obj getvariable "xCamInitLine")])};
					_pos = call compile (_obj getvariable "xCamObjData");
					_data = [_r,(_pos select 1),_pfi,_scale,(_pos select 0),_asl,_pitch,_slope,_sim,_n];
					
					_obj setVariable ["xCamFirstData",format["%1",_pos],false];
					_obj setVariable ["xCamFirstValue",format["%1",[_scale,_asl,_pitch]],false];
					_obj setVariable ["xCamFirstType",format["%1",(typeof _obj)],false];
					
					if(count _to == (xCam_Edit_Values select 8)) then
					{
						_entry = [format["xCam\Library_Pro\%1",_string], format["Group_%1",_c], format["obj_%1",_f], _to] call iniDB_write;
						_to = [];_f = _f + 1;_i = _i - 1
					}
					else
					{
						_to pushback _data;
					};
					_b = _b + 1;
					if(_b == 50) then
					{
						ctrlSetText[1504, str(_obj)];_b = 0;
						ctrlSetText[2027, format[" Saving project ... %1",_i]];
						sleep 0.01;
					};
				};
			};
			if(count _to > 0) then
			{
				_entry = [format["xCam\Library_Pro\%1",_string], format["Group_%1",_c], format["obj_%1",_f], _to] call iniDB_write;
				_to = [];
			};
			for "_i" from 0 to ((count _typ) - 1) do
			{
				_obj = [(_typ select _i),(_pic select _i),(_mod select _i)];
				_entry = [format["xCam\Library_Pro\%1",_string], format["Group_%1",_c], format["dat_%1",_i], _obj] call iniDB_write;
			};
			for "_i" from 0 to ((count _ini) - 1) do
			{
				_obj = (_ini select _i);
				_entry = [format["xCam\Library_Pro\%1",_string], format["Group_%1",_c], format["ini_%1",_i], _obj] call iniDB_write;
			};
			_pos = format["%1",[0,[(xCam_curPos select 0),(xCam_curPos select 1),0],[(xCam_Cam_Para select 0),(xCam_Cam_Para select 1),(xCam_Cam_Para select 2),(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),(xCam_Cam_Para select 5),(xCam_Cam_Para select 6),(xCam_Cam_Para select 7)]]];
			_entry = [format["xCam\Library_Pro\%1",_string], format["Group_%1",_c], "lastpos", _pos] call iniDB_write;
			_entry = [format["xCam\Library_Pro\%1",_string], format["Group_%1",_c], "count", count (call compile xCam_Cur_Obj_Group)] call iniDB_write;
		};
	};
	ctrlshow [2750, false];ctrlenable [2750, false];
	sleep 0.3;
	{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
}
else
{
	hintc "No project found.";
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);