//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_enter","_ctrl","_pos"];

_enter = _this select 0;_ctrl = _this select 1;
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl));

if((!(xCam_Ctrl_Action)) && ((count xCam_Ctrl_Array) == 0)) then
{
	xCam_Ctrl_Action = true;
	if(_enter == 1) then
	{
		if(_ctrl in [3509,3559]) then
		{
			if(((_pos select 2) / SafeZoneW) < 0.004) then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2) + (0.008 * safezoneW),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
			};
		}
		else
		{
			if(((_pos select 3) / SafeZoneH) < 0.006) then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0) - (0.008 * SafeZoneW),(_pos select 1),(_pos select 2) + (0.016 * safezoneW),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
			};
		};
	}
	else
	{
		if(_ctrl in [3509,3559]) then
		{
			if(((_pos select 2) / SafeZoneW) > 0.004) then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2) - (0.008 * safezoneW),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
			};
		}
		else
		{
			if(((_pos select 3) / SafeZoneH) > 0.006) then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0) + (0.008 * SafeZoneW),(_pos select 1),(_pos select 2) - (0.016 * safezoneW),(_pos select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
			};
		};
	};
	sleep 0.10;
	xCam_Ctrl_Action = false;
};