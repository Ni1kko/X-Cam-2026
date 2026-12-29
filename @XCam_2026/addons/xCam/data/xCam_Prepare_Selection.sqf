//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
 
private ["_obj","_data"];

_obj = _this select 0;_data = [];

if(((xCam_Visual_Val select 5) select 0) == 1) then
{
	xCam_BB_Values = [_obj] call xCam_fLoadBBValue;
	if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
}
else
{
	xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
};

[_obj] call xCam_fCheckASL;

xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;

{
	if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
	{
		_x setVariable ["xCamOldData",(_x getvariable "xCamObjData"),false];
		_data = [(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))];
		_x setVariable ["xCamOldvalue",format["%1",_data],false];
	};
}	foreach xCam_Selected_Objects;

xCam_Selection_mode = 0;xCam_Nearest_Object = objNull;