//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_data","_entry","_action"];

_data = [];_entry = "";_action = true;_i = 0;

while{_action} do
{
	_entry = ["xCam\Library_Pro\_xCamProjects", format["%1",xCam_World], format["pro_%1",_i], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(_entry in _data)) then {_data pushback _entry};
		_i = _i + 1;
	}
	else
	{
		_action = false;
	};
};
_data

