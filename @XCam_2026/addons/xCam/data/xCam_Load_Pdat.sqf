//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
 
private ["_mode","_data"];

_mode = _this select 0;_data = [];

if(!(xCam_Unit_Selected == xCam_Logic)) then
{
	if(count xCam_Axis_Array == 0) then
	{
		if(_mode == 0) then {xCam_Axis_Move = [2,0]} else {xCam_Axis_Move = [0,2]};
		if(xCam_Asl_Mode == 0) then
		{
			//_data = call compile (xCam_Unit_Selected getvariable "xCamObjData");
			xCam_Axis_Array = (getposATL xCam_Unit_Selected);
		}
		else
		{
			xCam_Axis_Array = (getposASL xCam_Unit_Selected);
		};
		xCam_Global_Change set[5,(xCam_Cam distance xCam_Logic)];
	};
}
else
{
	if((count xCam_Axis_Move == 0) && ((xCam_Mouse_Para select 4) == 0)) then
	{
		if(_mode == 0) then {xCam_Axis_Move = [2,0]} else {xCam_Axis_Move = [0,2]};
	};
};