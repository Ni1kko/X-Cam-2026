//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_curLb"];

_mode = _this select 0;_curLb = (lbCurSel 2051);

switch (_mode) do
{
	case 0:	{
				if(_curLb < 4) then
				{
					switch (_curLb) do
					{
						case 0:	{xCam_Cam_Scene set[0,[(getPosATL xCam_Logic select 0),(getPosATL xCam_Logic select 1),0]]};
						case 1:	{xCam_Cam_Scene set[2,[(getPosATL xCam_Logic select 0),(getPosATL xCam_Logic select 1),0]]};
						case 2: {xCam_Cam_Scene set[4,[(getPosATL xCam_Logic select 0),(getPosATL xCam_Logic select 1),0]]};
						case 3:	{xCam_Cam_Scene set[6,[(getPosATL xCam_Logic select 0),(getPosATL xCam_Logic select 1),0]]};
						Default {};
					};
				};
			};
	case 1:	{
				if(_curLb < 4) then
				{
					switch (_curLb) do
					{
						case 0:	{xCam_Cam_Scene set[0,[]]};
						case 1:	{xCam_Cam_Scene set[2,[]]};
						case 2:	{xCam_Cam_Scene set[4,[]]};
						case 3:	{xCam_Cam_Scene set[6,[]]};
						Default {};
					};
				}
				else
				{
					xCam_Cam_Scene = [[],0,[],0,[],0,[],0,10,0.7,0.7];
				};
			};
	case 2:	{
				[] execVM "\xCam\xCam\data\Scripts\xCam_Scene_Save.sqf";
			};
	case 3:	{
				if(_curLb < 4) then
				{
					switch (_curLb) do
					{
						case 0:	{if(count (xCam_Cam_Scene select 0) > 0) then {xCam_Logic setposATL (xCam_Cam_Scene select 0)}};
						case 1:	{if(count (xCam_Cam_Scene select 2) > 0) then {xCam_Logic setposATL (xCam_Cam_Scene select 2)}};
						case 2:	{if(count (xCam_Cam_Scene select 4) > 0) then {xCam_Logic setposATL (xCam_Cam_Scene select 4)}};
						case 3:	{if(count (xCam_Cam_Scene select 6) > 0) then {xCam_Logic setposATL (xCam_Cam_Scene select 6)}};
						Default {};
					};
				};
			};
	Default {};
};