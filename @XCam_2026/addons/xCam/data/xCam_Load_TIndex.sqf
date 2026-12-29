//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_value","_code"];

_i = 0;_value = 0;_code = "";

if((lbCurSel 1518) > 0) then
{
	_i = (lbCurSel 1518);
	(xCam_Status_Index select xCam_Status_ID) set[1, _i];
	_value = call compile (lbData[1518, lbCurSel 1518]);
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