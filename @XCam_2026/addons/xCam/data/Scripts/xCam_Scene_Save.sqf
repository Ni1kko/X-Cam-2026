//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_start","_targetS","_end","_targetE"];

#define conFile(_msg) "debug_console" callExtension (_msg + "~0000")
#define conFileTime(_msg) "debug_console" callExtension (_msg + "~0001")

_targetE = [];
_start = [((xCam_Cam_Scene select 0) select 0),((xCam_Cam_Scene select 0) select 1),(xCam_Cam_Scene select 1)];
_targetS = [((xCam_Cam_Scene select 2) select 0),((xCam_Cam_Scene select 2) select 1),(xCam_Cam_Scene select 3)];
_end = [((xCam_Cam_Scene select 4) select 0),((xCam_Cam_Scene select 4) select 1),(xCam_Cam_Scene select 5)];
if(count (xCam_Cam_Scene select 6) == 0) then
{
	_targetE = _targetS;
}
else
{
	_targetE = [((xCam_Cam_Scene select 6) select 0),((xCam_Cam_Scene select 6) select 1),(xCam_Cam_Scene select 7)];
};

_data = format
["
_camera camPrepareTarget %1;
_camera camPreparePos %2;
_camera camPrepareFOV %3;
_camera camCommitPrepared 0;

_camera camPrepareTarget %4;
_camera camPreparePos %5;
_camera camPrepareFOV %6;
_camera camCommitPrepared %7;

sleep %7;
titleCut ["""", ""black out"", 2];
waitUntil { camCommitted _camera; };
titleCut ["""", ""black in"", 2];
",_targetS,_start,(xCam_Cam_Scene select 9),_targetE,_end,(xCam_Cam_Scene select 10),(xCam_Cam_Scene select 8)];
conFile(_data);