//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_i","_iPos","_mode","_array","_ctrls","_valX","_valY"];

_data = _this select 0;_mode = _this select 1;_valX = 0;_valY = 0;_i = 0;_pos = [];_iPos = [];
_array = [[3500,[3500,3501,3505,3507],[3503,1894],3],[3550,[3550,3551,3555,3557],[3553,1895],4]];
_ctrls = (_array select _mode);

((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlCommit 0;

while{(count xCam_Ctrl_Array) > 0} do
{
	_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
	{
		if((_x select 0) in (_ctrls select 2)) then
		{
			_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2),(_x select 5) + ((_valY - (_pos select 1)) - (_x select 1))];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
		}
		else
		{
			if((_x select 0) in (_ctrls select 3)) then
			{
				_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0),(_pos select 1) + ((_valY - (_pos select 1)) - (_x select 1)),(_pos select 2),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
			}
			else
			{
				_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
				_iPos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 0)));
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0),(_iPos select 1) + ((_iPos select 3) / 2),(_pos select 2),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
			};
		};
	}	foreach _data;
	sleep 0.05;
};
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)));
((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlSetFade 0;
if(((_pos select 3) / SafeZoneH) > 0.006) then
{
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlSetPosition [(_pos select 0) + (0.008 * SafeZoneW),(_pos select 1),(_pos select 2) - (0.016 * safezoneW),(_pos select 3) - (0.01 * safezoneH)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select 1)) ctrlCommit 0;
};
[0,0,0,0,2,(_ctrls select 4)] spawn xCam_fButtonMove;