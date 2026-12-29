//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
 
private ["_obj","_data"];

_obj = _this select 0;_data = [];

if(!(format["%1",(_obj getvariable "xCamAslVal")] in ["<null>","any"])) then 
{
	if((call compile (_obj getvariable "xCamAslVal")) == -100) then 
	{	
		xCam_Asl_Value = -100;xCam_Asl_Mode = 0;[72,1] spawn xCam_fMessageBox;
		xCam_List_Status set[5,0];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
	} 
	else 
	{
		xCam_Asl_Value = ((ATLtoASL (getPosATL _obj)) select 2);xCam_Asl_Mode = 1;[71,1] spawn xCam_fMessageBox;
		xCam_List_Status set[5,1];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
	};
} 
else 
{
	xCam_Asl_Value = -100;xCam_Asl_Mode = 0;[72,1] spawn xCam_fMessageBox;
};