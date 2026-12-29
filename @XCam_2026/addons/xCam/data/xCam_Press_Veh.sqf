//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_btn","_xcord","_ycord","_mode","_id"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_ycord = _this select 3;_mode = _this select 4;_id = _this select 5;

if(_mode < 5) then
{
	[_mode,_btn] spawn xCam_fExecBtn4;
}
else
{

};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);