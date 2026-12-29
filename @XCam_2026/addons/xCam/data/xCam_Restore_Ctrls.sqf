//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_id","_pos","_i","_valX","_valY","_ctrls","_ctrA","_ctrB","_res","_dif","_cArray"];

_data = _this select 0;_id = _this select 1;_i = 0;_pos = [];_cArray = [];
_ctrls = [[4000,4001,4005,4007,4016],[4100,4101,4105,4107,4116],[4200,4201,4205,4207,4217,4216],[4300,4301,4305,4307,4316],[4400,4401,4405,4407,4416]];
_res = [xCam_Ctrl_Fav_Lst,xCam_Ctrl_Pre_Lst,xCam_Ctrl_Hot_Lst,xCam_Ctrl_Sys_Lst,xCam_Ctrl_Sea_Lst];
_ctrA = ((_ctrls select _id) select 0);_ctrB = ((_res select _id) select 0);

_valX = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrA));
_valY = ((_ctrB select 0) select 3);_dif = ((_valX select 3) - _valY);

while{_i < ((count (_ctrls select _id)) -1)} do
{
	_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _id) select _i)));
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _id) select _i)) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2),(_pos select 3) - _dif];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _id) select _i)) ctrlCommit 0.1;
	_i = _i + 1;
};
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _id) select _i)));
((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _id) select _i)) ctrlSetPosition [(_pos select 0),(_pos select 1) - _dif,(_pos select 2),(_pos select 3)];
((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _id) select _i)) ctrlCommit 0.1;

[_data,(_id + 5)] call xCam_fSaveCtrlSize;
