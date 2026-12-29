//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
 
private ["_mode","_value","_index","_i","_action"];

_mode = _this select 0;_value = [];_index = 0;_i = 0;_action = true;xCam_Library_Filter = [];

while{_action} do
{
	_value = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_i], "ARRAY"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		xCam_Library_Filter pushback (_value select 0);
		_i = _i + 1;
	}
	else
	{
		_action = false;
	};
};