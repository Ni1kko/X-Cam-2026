//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_configData","_configEntry","_i","_string"];

_i = 1;_configEntry = "";_string = "";_num = 0;
_configData = configFile >> "cfgfontfamilies";

for "_i" from 1 to ((count _configData) - 1) do
{
	_configEntry = str(_configData select _i);
	_string = [_configEntry] call xCam_fCutString;
	xCam_Font_Set set [(count xCam_Font_Set),_string];
};