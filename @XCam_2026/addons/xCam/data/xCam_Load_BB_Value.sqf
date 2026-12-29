//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_obj","_isDB","_array","_string"];

_obj = _this select 0;_array = [];_string = "";_isDB = "xCam\xCamObjects" call iniDB_exists;

if(count _this == 1) then {_string = format["%1",(typeof _obj)]} else {_string = format["%1",_obj]};

if(_isDB) then
{
	_entry = ["xCam\xCamObjects", _string, "val", "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(format["%1",(call compile _entry)] in ["<null>","any"])) then
		{
			_array = (call compile _entry);
			if(count _array == 5) then
			{
				if((_array select 3) > 0) then {if((_array select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};
			};
		};
	};
};
_array