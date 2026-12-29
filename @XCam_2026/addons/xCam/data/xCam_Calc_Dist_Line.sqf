//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_curObj","_lastObj","_code","_scale","_pos1","_pos2","_pos3","_pos4","_dist","_dir","_mode"];
_curObj = _this select 0;_lastObj = objNull;_code = _this select 1;_scale = _this select 2;_mode = _this select 3;
_pos1 = [];_pos2 = [];_pos3 = [];_dist = 0;_dir = 0;
_pos4 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5035));

if(_mode == 0) then {_lastObj = (xCam_Brush_Objects select ((count xCam_Brush_Objects) - 1))} else {_lastObj = (xCam_Copied_Objects select ((count xCam_Copied_Objects) - 1))};
if(!(isNull _curObj)) then
{
	_pos1 = _curObj modelToWorld [0,0,0];_pos2 = _lastObj modelToWorld [0,0,0];_dist = (_curObj distance _lastObj);
	_dir =	((_pos2 select 0) - (_pos1 select 0)) atan2 ((_pos2 select 1) - (_pos1 select 1));
	_pos3 = WorldToScreen [(_pos1 select 0) + (Sin _dir * (_dist / 2)),(_pos1 select 1) + (Cos _dir * (_dist / 2)),(_pos1 select 2)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5035) ctrlSetPosition [(_pos3 select 0) - ((_pos4 select 2) / 2),(_pos3 select 1) - ((_pos4 select 3) / 2),(_pos4 select 2),(_pos4 select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5035) ctrlCommit 0;
	ctrlSetText[5035, format["%1",((round(_dist * 100)) / 100)]];
	drawLine3D [_pos1,_pos2,_code];
};