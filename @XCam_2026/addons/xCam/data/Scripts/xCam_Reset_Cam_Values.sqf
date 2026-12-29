//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

switch (lbText [2051, (lbCurSel 2051)]) do
{
	case "CameraSpeed":		{
								xCam_Cam_Para set[13,4];xCam_Cam_Para set[14,1];
								sliderSetPosition [2054, (xCam_Cam_Para select 14)];sliderSetPosition [2056, (xCam_Cam_Para select 13)];
							};
	case "CameraZoom":		{
								xCam_Cam_Para set[8,3000];xCam_Cam_Para set[9,50];xCam_Cam_Para set[10,1];
								sliderSetPosition [2054, (xCam_Cam_Para select 8)];sliderSetPosition [2056, (xCam_Cam_Para select 10)];sliderSetPosition [2058, (xCam_Cam_Para select 9)];
							};
	case "CameraRotation":	{
								xCam_Cam_Para set[11,5];
								sliderSetPosition [2054, (xCam_Cam_Para select 11)];
							};
	case "CameraDelay":		{
								xCam_Cam_Delay set[0,0.1];xCam_Cam_Delay set[1,0.1];xCam_Cam_Delay set[2,0.1];xCam_Cam_Delay set[3,0.1];
								sliderSetPosition [2054, (xCam_Cam_Delay select 0)];sliderSetPosition [2056, (xCam_Cam_Delay select 1)];sliderSetPosition [2058, (xCam_Cam_Delay select 2)];sliderSetPosition [2060, (xCam_Cam_Delay select 3)];
							};
	Default {};
};

[] spawn xCam_fLoadSysVal;