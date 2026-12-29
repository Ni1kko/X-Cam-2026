//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_start","_targetS","_end","_targetE","_h1","_h2","_h3","_h4","_dur","_fov1","_fov2","_action"];

_start = (xCam_Cam_Scene select 0);_targetS = (xCam_Cam_Scene select 2);_end = (xCam_Cam_Scene select 4);_targetE = (xCam_Cam_Scene select 6);_action = true;
_h1 = (xCam_Cam_Scene select 1);_h2 = (xCam_Cam_Scene select 3);_h3 = (xCam_Cam_Scene select 5);_h4 = (xCam_Cam_Scene select 7);_dur = (xCam_Cam_Scene select 8);_fov1 = (xCam_Cam_Scene select 9);_fov2 = (xCam_Cam_Scene select 10);

if(({(count _x == 0)} count [_start,_targetS,_end]) == 0) then
{
	xCam_nMode = 5;xCam_Scene_Play = true;
	sleep 0.1;
	[0,47,0,0,0,1,0] spawn xCam_fKeyControl;
	xCam_Cam camPrepareTarget [(_targetS select 0),(_targetS select 1),_h2];
	xCam_Cam camPreparePos [(_start select 0),(_start select 1),_h1];
	xCam_Cam camPrepareFOV _fov1;
	xCam_Cam camCommitPrepared 0;
	waituntil{camPreloaded xCam_Cam};
	if(count _targetE == 0) then
	{
		xCam_Cam camPrepareTarget [(_targetS select 0),(_targetS select 1),_h2];
	}
	else
	{
		xCam_Cam camPrepareTarget [(_targetE select 0),(_targetE select 1),_h4];
	};
	xCam_Cam camPreparePos [(_end select 0),(_end select 1),_h3];
	xCam_Cam camPrepareFOV _fov2;
	xCam_Cam camCommitPrepared _dur;

	while{_action} do
	{
		if(camCommitted xCam_Cam) then {_action = false};
		if(!(xCam_Scene_Play)) then {_action = false};
		sleep 0.1;
	};
	sleep 0.1;
	[0,47,0,0,0,1,0] spawn xCam_fKeyControl;
	xCam_Scene_Play = false;xCam_nMode = 4;xCam_Cam camSetTarget xCam_Logic;
	xCam_Cam camPrepareFOV 0.7;
	_ef = ["xCam_EF_ID", "onEachFrame", xCam_fCamSetting] call BIS_fnc_addStackedEventHandler;
}
else
{
	player globalchat "missing position";
};