//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_caption","_value"];

_caption = (ctrlText 1508);_value = (lbText[1511, lbCurSel 1511]);

if(_caption in [" Load saved project"," Delete saved project"]) then
{
	if(_value in xCam_Preload_Pro) then
	{
		xCam_Preload_Pro = xCam_Preload_Pro - [_value];
	}
	else
	{
		xCam_Preload_Pro pushback _value;
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);