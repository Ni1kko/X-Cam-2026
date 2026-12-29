//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_enter","_ctrl","_pos"];

_enter = _this select 0;_ctrl = _this select 1;
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl));

if(_enter == 1) then
{
	if(_ctrl in [4015,4115,4215,4315,4415]) then
	{
		if(((_pos select 2) / SafeZoneW) < 0.006) then
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2) + (0.012 * safezoneW),(_pos select 3)];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
		};
	}
	else
	{
		if(((_pos select 3) / SafeZoneH) < 0.010) then
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2),(_pos select 3) + (0.018 * safezoneH)];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
		};
	};
}
else
{
	if(_ctrl in [4015,4115,4215,4315,4415]) then
	{
		if(((_pos select 2) / SafeZoneW) > 0.006) then
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2) - (0.012 * safezoneW),(_pos select 3)];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
		};
	}
	else
	{
		if(((_pos select 3) / SafeZoneH) > 0.006) then
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2),(_pos select 3) - (0.018 * safezoneH)];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlCommit 0;
		};
	};
};
