//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_i","_iPos","_mode","_array","_ctrls","_valX","_valY"];

_data = _this select 0;_mode = _this select 1;_valX = 0;_valY = 03;_i = 0;_pos = [];_iPos = [];
_array = [[3500,3509,[3509],3],[3550,3559,[3559],4]];
_ctrls = (_array select _mode);

((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlCommit 0;

while{(count xCam_Ctrl_Array) > 0} do
{
	_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
	{
		if(!((_x select 0) in (_ctrls select 2))) then
		{
			_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0),(_pos select 1),(_x select 2) + ((_valX - (_pos select 0)) - (_x select 1)),(_pos select 3)];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
		}
		else
		{
			if((_x select 0) == (_ctrls select 1)) then
			{
				_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0) + ((_valX - (_pos select 0)) - (_x select 1)),(_pos select 1),(_x select 2),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
			}
			else
			{
				_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
				_iPos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 0)));
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_iPos select 0) + ((_iPos select 2) / 2),(_pos select 1),(_x select 2),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
			};
		};
	}	foreach _data;
	sleep 0.05;
};
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)));
((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlSetFade 0;
if(((_pos select 2) / SafeZoneW) > 0.004) then
{
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2) - (0.008 * safezoneW),(_pos select 3)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlCommit 0;
};
[0,0,0,0,2,(_ctrls select 3)] spawn xCam_fButtonMove;