//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode"];

_mode = 0;

if(xCam_Data_Type == 0) then
{
	{ctrlshow [_x, false];ctrlenable [_x, false]} foreach[2040,2041];
	{ctrlshow [_x, true];ctrlenable [_x, true]} foreach[2003,2004];
}
else
{
	{ctrlshow [_x, true];ctrlenable [_x, true]} foreach[2040,2041];
	{ctrlshow [_x, false];ctrlenable [_x, false]} foreach[2003,2004];
};

if(xCam_Data_Type > 0) then {[0,0,0,0,(xCam_Data_Type + 22),(xCam_Data_Type + 3024)] spawn xCam_fPressBtn};