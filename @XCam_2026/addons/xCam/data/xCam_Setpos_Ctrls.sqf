//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_i","_valX","_valY"];

_data = _this select 0;_i = 0;_pos = [];

while{(count xCam_Ctrl_Array) > 0} do
{
	_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
	{
		_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_valX - (_x select 1)),(_valY - (_x select 2)),(_pos select 2),(_pos select 3)];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
	}	foreach _data;
	sleep 0.01;
};