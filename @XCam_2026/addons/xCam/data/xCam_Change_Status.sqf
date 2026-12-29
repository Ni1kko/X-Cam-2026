//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_value","_code"];

_mode = _this select 0;_code = "";_value = 0;

if(_mode == 1) then
{
	_value = ((((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 4) select 0);
	_code = (((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 5);
	if((typename _code) == "STRING") then
	{
		call compile _code;
	}
	else
	{
		call _code;
	};
}
else
{
	_value = ((((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 4) select 1);
	_code = (((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 5);
	if((typename _code) == "STRING") then
	{
		call compile _code;
	}
	else
	{
		call _code;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);