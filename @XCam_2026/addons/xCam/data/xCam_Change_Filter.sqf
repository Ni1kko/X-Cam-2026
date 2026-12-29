//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_enter"];

if((ctrlText 4402) == "Class filter") then
{
	if(format["%1",(lbData[4405, lbCurSel 4405])] in xCam_Class_Filter) then {xCam_Class_Filter = xCam_Class_Filter - [(lbData[4405, lbCurSel 4405])]} else {xCam_Class_Filter pushback (lbData[4405, lbCurSel 4405])};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);