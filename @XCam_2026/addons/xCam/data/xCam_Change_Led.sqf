//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_enter"];

_mode = _this select 0;_enter = _this select 1;

if(count _this == 3) then {[_this select 1,_this select 2] call xCam_fChangeBG};

if(_enter == 1) then
{
	if(_mode < 5) then
	{
		{if(xCam_nMode == _mode) then {((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1013) ctrlSetBackgroundColor [0,0,0,0.6]}};
	}
	else
	{
		{if(xCam_G_List == (_mode - 4)) then {((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1014) ctrlSetBackgroundColor [0,0,0,0.6]}};
	};
}
else
{
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1013) ctrlSetBackgroundColor ((cXam_Color_Array select 33) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1014) ctrlSetBackgroundColor ((cXam_Color_Array select 34) select 0);
};