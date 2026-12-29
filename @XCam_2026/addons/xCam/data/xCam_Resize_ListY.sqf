//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_i","_iPos","_mode","_array","_ctrl","_valX","_valY"];

_data = _this select 0;_mode = _this select 1;_valX = 0;_valY = 0;_i = 0;_pos = [];_iPos = [];
_array = [[4016,5],[4116,6],[4216,7],[4316,8],[4416,9]];_ctrl = ((_array select _mode) select 0);

((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;

while{(count xCam_Ctrl_Array) > 0} do
{
	_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
	{
		if(!((_x select 0) == _ctrl)) then
		{
			_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2),(_x select 5) + ((_valY - (_pos select 1)) - (_x select 1))];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
		}
		else
		{
			_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetPosition [(_pos select 0),(_pos select 1) + ((_valY - (_pos select 1)) - (_x select 1)),(_pos select 2),(_pos select 3)];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlCommit 0;
		};
	}	foreach _data;
	sleep 0.01;
};
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl));
((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
[0,0,0,0,2,((_array select _mode) select 1)] spawn xCam_fButtonMove;