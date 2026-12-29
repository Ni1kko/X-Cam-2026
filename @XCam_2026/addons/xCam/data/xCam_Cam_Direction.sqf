//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

xCam_fact = (((xCam_Cam_Para select 14) / 100) * xCam_Speed_Up);xCam_inc = 2;
switch (format["%1%2",(xCam_Cam_Move select 0),(xCam_Cam_Move select 1)]) do
{
	case "10":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 90;xCam_dir = 1};
	case "20":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 270;xCam_dir = 1};
	case "01":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 180;xCam_dir = 1};
	case "02":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 0;xCam_dir = 1};
	case "11":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 135;xCam_dir = 1};
	case "21":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 225;xCam_dir = 1};
	case "12":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 45;xCam_dir = 1};
	case "22":	{xCam_valZ = ((xCam_Cam distance xCam_Logic) * xCam_fact);xCam_svZ = 315;xCam_dir = 1};
	default		{xCam_dir = 0};
};
if(xCam_dir == 1) then
{
	xCam_Logic setposATL [(getPosATL xCam_Logic select 0) + (Sin ((direction xCam_Logic) + xCam_svZ) * (xCam_valZ * xCam_inc)),(getPosATL xCam_Logic select 1) + (Cos ((direction xCam_Logic) + xCam_svZ) * (xCam_valZ * xCam_inc)),0];
};