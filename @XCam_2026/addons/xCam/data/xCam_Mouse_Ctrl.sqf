//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mL","_mX","_mO","_mY","_valX","_valY","_inc","_pos","_sx","_sy"];

_mL = _this select 0;_mX = _this select 1;_mY = _this select 2;_mO = _this select 3;
_valX = 0;_valY = 0;_inc = 5;_sx = 0;_sy = 0;_pos = [];

{
	if((xCam_List_Status select (_x select 0)) == 1) then
	{
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 0;
	}
	else
	{
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 1;
	};
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.3;
}	foreach [[0,1720],[1,1721],[2,1722],[3,1723],[4,1724],[5,1725],[6,1726],[7,1729]];

if(_mO == 0) then
{
	[_mx] spawn xCam_fResizeDlg;
	[_mX,_mY] call xCam_fWorldPos;

	_pos = screenToWorld [_mX,_mY];

	xCam_Mouse_Pos = [(_pos select 0),(_pos select 1),0];

	_sx = ((xCam_Cam_Para select 3) - _mX);
	_sy = ((xCam_Cam_Para select 4) - _mY);
	xCam_Axis_Value = [(_sx * 1000),(_sy * 1000)];
		
	if((xCam_Mouse_Para select 0) == 1) then
	{
		_valX = (((xCam_Cam_Para select 3) - _mX) * (25 * (xCam_Cam_Para select 11)));
		_valY = (((xCam_Cam_Para select 4) - _mY) * ((25 / 2) * (xCam_Cam_Para select 11)));
		if((xCam_Camera_Control select 2) == 0) then
		{
			if((((xCam_Cam_Para select 2) + _valY) >= 0.1) && (((xCam_Cam_Para select 2) + _valY) <= 140)) then {xCam_Cam_Para set [2,((xCam_Cam_Para select 2) + _valY)]};
		}
		else
		{
			if((((xCam_Cam_Para select 2) - _valY) >= 0.1) && (((xCam_Cam_Para select 2) - _valY) <= 140)) then {xCam_Cam_Para set [2,((xCam_Cam_Para select 2) - _valY)]};
		};
		if((xCam_Camera_Control select 1) == 0) then {xCam_Logic setdir (direction xCam_Logic - _valX)} else {xCam_Logic setdir (direction xCam_Logic + _valX)};
		xCam_Cam_Para set [7,direction xCam_Logic];
	};
	xCam_Cam_Para set [3,_mX];xCam_Cam_Para set [4,_mY];
	if(!(ctrlVisible 1504)) then {ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000)};
}
else
{
	if(xCam_Map_Visible) then
	{
		_pos = ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000) ctrlMapScreenToWorld [_mX,_mY];
		xCam_Map_Pos = [(_pos select 0),(_pos select 1),0];
	};
};