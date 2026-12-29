//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_i","_c","_a","_isDB","_entry","_dbDel","_idx","_database","_pro"];

_string = _this select 0;_i = 0;_c = 0;_a = 0;_isDB = false;_dbDel = false;_entry = "";_idx = 0;_database = [];_pro = "";

if(count xCam_Preload_Pro > 0) then {_database = xCam_Preload_Pro} else {_database = [_string]};

if(({_x in xCam_Active_Projects} count _database) == 0) then
{
	xCam_Button_Action = 0;
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
	ctrlshow [2750, true];ctrlenable [2750, true];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Delete project(s) ?"];
	if(count _database == 0) then
	{
		ctrlSetText[1504, format["xCam\Library_Pro\%1_%2",xCam_World,(_database select 0)]];
	}
	else
	{
		ctrlSetText[1504, format["%1",_database]];
	};
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
	
	waituntil{(xCam_Button_Action > 0)};

	if(xCam_Button_Action == 1) then
	{
		xCam_Button_Action = 0;xCam_Preload_Pro = [];
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	}
	else
	{
		xCam_Button_Action = 0;{ctrlenable [_x, false]}foreach [1502,1503];
		while{_a < count _database} do
		{
			_pro = (_database select _a);
			_isDB = format["xCam\Library_Pro\%1_%2",xCam_World,_pro] call iniDB_exists;
			if(_isDB) then
			{
				xCam_All_Projects = xCam_All_Projects - [_pro];
				ctrlSetText[1504, format["Deleting %1 ...",_pro]];
				_dbDel = format["xCam\Library_Pro\%1_%2",xCam_World,_pro] call iniDB_delete;
				sleep 0.5;
			}
			else
			{
				player globalchat format["database '%1' not found.",_pro];
				[7,1,_pro] spawn xCam_fMessageBox;
			};
			_a = _a + 1;
		};
		_dbDel = ["xCam\Library_Pro\_xCamProjects", xCam_World] call iniDB_deletesection;
		if(_dbDel) then
		{
			for "_c" from 0 to ((count xCam_All_Projects) - 1) do
			{
				_idx = (xCam_All_Projects select _c);
				_entry = ["xCam\Library_Pro\_xCamProjects", xCam_World, format["pro_%1",_c], _idx] call iniDB_write;
			};
		};
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		xCam_Preload_Pro = [];
	};
}
else
{
	player globalchat "At least one project is still active. Please unload all projects first";
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);