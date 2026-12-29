//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_pos","_i","_unit","_group","_fObj","_s","_mode"];

_pos = _this select 0;_mode = _this select 1;_unit = objNull;_i = 1;_fObj = [];_s = 0;

if(xCam_nMode == 1) then
{
	///WIP
	sleep 0.3;
	xCam_Searching = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);