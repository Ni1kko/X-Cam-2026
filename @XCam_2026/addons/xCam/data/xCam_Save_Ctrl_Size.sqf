//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrls","_mode","_entry","_c","_dbDel","_idx","_string","_data"];

_ctrls = _this select 0;_mode = _this select 1;_c = 0;_entry = [];_dbDel = false;_idx = 0;_string = "";
_data = ["List_Val","Input_Val","Color_Val","Select_Val","Fav_Val","Pre_Val","Hot_Val","Sys_Val","Sea_Val","Shp_Val","Scr_Val"];

_string = (_data select (_mode - 1));

if(count _this == 2) then
{
	_dbDel = ["xCam\xCamWindows", _string] call iniDB_deletesection;

	if(_dbDel) then
	{
		while{_c < count _ctrls} do
		{
			_idx = (_ctrls select _c);
			_entry = ["xCam\xCamWindows", _string, format["pos_%1",_c], _idx] call iniDB_write;
			_c = _c + 1;
		};
	};
}
else
{
	_dbDel = ["xCam\xCamSettings", _string] call iniDB_deletesection;

	if(_dbDel) then
	{
		while{_c < count _ctrls} do
		{
			_idx = (_ctrls select _c);
			_entry = ["xCam\xCamSettings", _string, format["pos_%1",_c], _idx] call iniDB_write;
			_c = _c + 1;
		};
	};
};