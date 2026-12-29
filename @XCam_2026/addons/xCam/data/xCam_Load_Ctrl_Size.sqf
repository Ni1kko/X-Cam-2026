//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_name","_a","_pos","_entry","_action"];

_name = _this select 0;_a = 0;_entry = [];_pos = [];_action = true;

if(count _this == 1) then
{
	while{_action} do
	{
		_entry = ["xCam\xCamWindows", _name, format["pos_%1",_a], "ARRAY"] call iniDB_read;
		if(str(inidb_errno) == "true") then
		{
			if(count _entry == 2) then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_entry select 0)) ctrlSetPosition (_entry select 1);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_entry select 0)) ctrlCommit 0;
			};
			_a = _a + 1;
		}
		else
		{
			_action = false;
		};
	};
}
else
{
	while{_action} do
	{
		_entry = ["xCam\xCamSettings", _name, format["pos_%1",_a], "ARRAY"] call iniDB_read;
		if(str(inidb_errno) == "true") then
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_entry select 0)) ctrlSetPosition (_entry select 1);
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_entry select 0)) ctrlCommit 0.3;
			_a = _a + 1;
		}
		else
		{
			_action = false;
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);