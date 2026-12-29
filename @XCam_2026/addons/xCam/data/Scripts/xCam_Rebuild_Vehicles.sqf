//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_isDB","_isDel","_entry","_file","_action","_i","_scr"];

_mode = _this select 0;_entry = [];_i = 0;_action = true;_file = "";_isDB = false;_isDel = false;_scr = "";

if(_mode == 0) then
{
	[1] execVM "\xCam\xCam\data\xCam_Message_Input.sqf";
}
else
{
	_isDB = "xCam\Library_Veh\_xCamLibraryVehicles" call iniDB_exists;

	if(_isDB) then
	{
		while{_action} do
		{
			_entry = ["xCam\Library_Veh\_xCamLibraryVehicles", "_xCamLibraryVehicles", format["idx_%1",_i], "ARRAY"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_file = (_entry select 0);
				_isDel = format["xCam\Library_Veh\%1",_file] call iniDB_delete;
				ctrlSetText[1504, format["%1",_file]];
				sleep 0.1;
				_i = _i + 1;
			}
			else
			{
				_action = false;
			};
		};
		_isDel = "xCam\Library_Veh\_xCamLibraryVehicles" call iniDB_delete;
		_scr = [1,0] spawn xCam_fSaveLibrary;
		waituntil {scriptdone _scr};
		sleep 0.5;
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlenable [_x, true]}foreach [1502,1503];
	};
};