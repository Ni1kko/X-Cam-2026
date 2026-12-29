//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_isDB","_entry","_ppc","_ppg","_i","_m","_action","_reload","_index","_scr","_ef","_dir","_posD"];

_isDB = false;showCinemaBorder false;_entry = "";_ppc = "";_ppg = "";_i = 0;_m = 0;_action = true;_reload = false;_index = 0;_scr = "";_ef = "";
if(!(isNull xCam_Action_Unit)) then {xCam_Logic setposATL [((getPosATL xCam_Action_Unit) select 0),((getPosATL xCam_Action_Unit) select 1),0]};
selectPlayer xCam_Mission_Player;xCam_Action_Unit = objNull;xCam_Unit_Selected = xCam_Logic;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;_dir = 0;_posD = [];

xCam_dialog  = createDialog "xCam_Dlg";

ASC_Ind_UIactive = false;

((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000) ctrlSetTooltipColorShade ((cXam_Color_Array select 21) select 0);
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000) ctrlSetTooltipColorBox ((cXam_Color_Array select 22) select 0);
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000) ctrlSetTooltipColorText ((cXam_Color_Array select 23) select 0);
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000) ctrlSetTooltip "Please wait ...";

[] call xCam_fGetFonts;
sleep 0.1;
if(format["%1",(xCam_Mission_Player getVariable "xcam")] in ["<null>","any"]) then {[] call xCam_fSaveCtrlPos};	

_isDB = "xCam\xCamSettings" call iniDB_exists;
if(_isDB) then
{
	if(!(xCam_DataBase select 1)) then
	{
		_entry = ["xCam\xCamSettings", "Visual_Val", "idx_0", "ARRAY"] call iniDB_read;
		if(str(inidb_errno) == "true") then
		{
			xCam_Visual_Val = _entry;xCam_Visual_Val set[6, -1];(xCam_Visual_Val select 5) set[2, 0];
		}
		else
		{
			xCam_Visual_Val =	[
									[0,1,1,1,0,5,[1,1,1],[0,1,0,1]],
									[0,0,0,0,6,[1,1,1],[0,0.5,1,1]],
									[0,0,0,0,6,[1,1,1],[1,0,0,1]],
									[0,0,0,0,4,[1,1,1],[0,0,1,1],[1,0,0,1],[1,1,0,1],[0,1,0,1]],
									[1,0,0,0,4,[1,1,1],[1,1,1,1]],
									[0,0,0,4,[1,1,1],[0,1,0,1]],
									-1,1,1
								];
		};
		xCam_DataBase set[1, true];
		[] call xCam_fLoadList;
	}
	else
	{
		xCam_Key_Move = false;xCam_Mouse_Move = false;xCam_Cam_Move = [0,0];xCam_Ctrl_Array = [];xCam_Visual_Val set[6, -1];(xCam_Visual_Val select 5) set[2, 0];
		xCam_Speed_Up = (xCam_Cam_Para select 14);xCam_nMode = 1;xCam_G_List = 1;xCam_Unit_Side = 0;xCam_Unit_Mode = 0;xCam_Old_Pos = false;
		xCam_Dialog_Size = [0];xCam_Logic_Array = [];xCam_Map_Visible = false;xCam_Searching = false;xCam_Camera_Mode = 0;
		xCam_Hline_Para = [0,0,0];xCam_Debug_String = "";xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;xCam_Action_Unit = objNull;
		xCam_Ctrl_Action = false;xCam_Button_Action = 0;xCam_Status_ID = 0;xCam_Load_ID = 0;
		_reload = true;
	};
	_entry = ["xCam\xCamSettings", "Defaultcolor", "idx_0", "STRING"] call iniDB_read;
}
else
{
	[] call xCam_fInitSettings;
	[] call xCam_fLoadList;
	_entry = ["xCam\xCamSettings", "Defaultcolor", "idx_0", "STRING"] call iniDB_read;
};

_isDB = "xCam\xCamColor" call iniDB_exists;
if(_isDB) then
{
	if(!(xCam_DataBase select 0)) then
	{
		xCam_DataBase set[0, true];
		[_entry] execVM "\xCam\xCam\data\xCam_Load_Color.sqf";
	}
	else
	{
		[] execVM "\xCam\xCam\data\xCam_Load_Color.sqf";
	};
}
else
{
	[] execVM "\xCam\xCam\data\xCam_Load_Color.sqf";
};

_isDB = "xCam\xCamPositions" call iniDB_exists;
if(_isDB) then {xCam_Positions = call xCam_fListPositions} else {[39,1,"xCam\xCamPositions.ini"] spawn xCam_fMessageBox};
_isDB = "xCam\Library_Pro\_xCamProjects" call iniDB_exists;
if(_isDB) then {xCam_All_Projects = call xCam_fListProjects} else {[39,1,"xCam\Library_Pro\_xCamProjects.ini"] spawn xCam_fMessageBox};
_isDB = "xCam\Library_Pre\_xCamPrefabs" call iniDB_exists;
if(_isDB) then {xCam_All_Prefabs = call xCam_fListPrefabs} else {[39,1,"xCam\Library_Pre\_xCamPrefabs.ini"] spawn xCam_fMessageBox};
_isDB = "xCam\Library_Fav\_xCamFavorites" call iniDB_exists;

if(_isDB) then
{
	xCam_All_Favorites = call xCam_fListFavorites;
}
else
{
	_entry = ["xCam\Library_Fav\_xCamFavorites", "Favorites", "fav_0", "Default"] call iniDB_write;
	_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
	_index = lbAdd [4005, "Default"];lbSetData [4005, _index, "Default"];
	lbSetPicture [4005, _index, "\a3\ui_f\data\map\markers\nato\o_unknown.paa"];
	lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
};

xCam_d = "(xCam_Cam_Para select 1)";xCam_p = [];
xCam_r = "((xCam_Cam_Para select 0) + ((xCam_Cam_Para select 7) * (xCam_Cam_Para select 5)))";
xCam_a = "((xCam_Cam_Para select 2) + ((xCam_Cam_Para select 4) * (xCam_Cam_Para select 6)))";

xCam_c = (call compile xCam_d);xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);

xCam_svZ = 0;xCam_valZ = 0;xCam_dir = 0;xCam_inc = 0;xCam_fact = 0;xCam_leader = objNull;

xCam_unit = xCam_Mission_Player;
xCam_curPos = xCam_unit modelToWorld [0,0,0];
xCam_p = [(xCam_curPos select 0) + ((Sin (call compile xCam_a)) * (Sin (call compile xCam_r)) * (call compile xCam_d)),(xCam_curPos select 1) + ((Sin (call compile xCam_a)) * (Cos (call compile xCam_r)) * (call compile xCam_d)),(cos (call compile xCam_a) * (call compile xCam_d)) + (xCam_curPos select 2)];

xCam_Cam = "camera" camCreate xCam_p;
xCam_Cam cameraEffect ["internal","back"];
xCam_Cam camPrepareTarget (vehicle xCam_Unit_Selected);
xCam_Cam camPreparePos xCam_p;
xCam_Cam camPrepareFOV (xCam_Cam_Para select 16);
xCam_Cam camCommitPrepared 0;
xCam_Cam switchCamera "External";
_ef = ["xCam_EF_ID", "onEachFrame", xCam_fCamUnit] call BIS_fnc_addStackedEventHandler;

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach	[
															7000,7001,7002,7003,7004,7005,7006,7007,7008,7009,7010,1901,107,108,
															2750,2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,95,96,97,98,99,100,101,102,103,104,105,
															70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,150,3050,3051,3052,3053,2005,2006,2007,1513,1514,1515,2020,
															1516,1517,1518,1499,1498,1500,1501,1502,1503,1504,1505,1506,1507,1508,1509,1510,1511,1512,2027,2028,
															11,12,13,14,15,16,17,18,19,20,21,22,2002,2010,2011,2012,2013,2014,2016,2018,2019,3055,3056,3057,3058,1812,1903,
															1813,1838,1839,1840,1841,1842,1843,1844,1845,1846,1847,1848,1849,1856,1857,1858,1859,1860,1861,
															2029,2030,3500,3501,3502,3503,3505,3506,3507,3508,3509,1894,3550,3551,3552,3553,3555,3556,3557,3558,3559,1895,
															2105,2106,2107,2110,2111,2112,3150,3151,3152,3153,3154,1896,1897,1898,1899,1900,1051,2040,2041,4217,
															5000,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5026,5027,5028,5019,5020,5021,5022,5023,5024,5025,5029,5030,5031,5032,5033,5034,
															5100,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,5111,5112,5113,5114,
															3650,3651,3652,3653,3655,3656,3657,3658,1908,
															600,601,602,603,1904,1905,1906,1907,5035,1530,1531,1532,1533,1534,1535
														];
{ctrlenable [_x, false]}foreach	[
									4000,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4017,4019,4021,4013,4014,4018,4020,4022,4015,4016,4100,4101,4102,4103,4104,4105,4106,4107,4108,4109,4110,4111,4112,4113,4114,4115,4116,4117,4118,
									4200,4201,4202,4203,4204,4205,4206,4207,4208,4209,4210,4211,4212,4213,4214,4215,4216,4218,4219,4220,4221,
									4300,4301,4302,4303,4304,4305,4306,4307,4308,4309,4310,4311,4312,4313,4314,4315,4316,4218,4219,
									4400,4401,4402,4403,4404,4405,4406,4407,4408,4409,4410,4411,4412,4413,4414,4415,4416,4417,4418
								];

showPad false;showCompass false;showWatch false;showCinemaBorder false;

{
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0
}	foreach	[
				95,96,97,98,99,100,101,102,103,104,105,93,94,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,150,
				1513,1514,1515,1516,1517,1518,2019,3024,3025,3026,3027,3028,3029,3030,3031,3032,3019,3004,3005,3006,3007,
				3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023,1014,2002,3054,3059,
				1803,3033,1804,1805,1806,1808,1809,1810,1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,
				1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837,2063,1860,1861,3500,3501,3502,3503,3505,3506,3507,3508,3509,1894,
				4000,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4017,4019,4021,4013,4014,4018,4020,4022,4015,4016,
				4100,4101,4102,4103,4104,4105,4106,4107,4108,4109,4110,4111,4112,4113,4114,4115,4116,4117,4118,
				4200,4201,4202,4203,4204,4205,4206,4207,4208,4209,4210,4211,4212,4213,4214,4215,4216,4218,4219,4220,4221,
				4300,4301,4302,4303,4304,4305,4306,4307,4308,4309,4310,4311,4312,4313,4314,4315,4316,
				4400,4401,4402,4403,4404,4405,4406,4407,4408,4409,4410,4411,4412,4413,4414,4415,4416,4417,4418,
				3550,3551,3552,3553,3555,3556,3557,3558,3559,1895,
				3650,3651,3652,3653,3655,3656,3657,3658,1908,
				1720,1721,1722,1723,1724,1725,1726,1729,1703,
				5031,5032,5033,5034
			];
		
{xCam_List_Status set[_x, 0]} foreach [5,6,7];
{lbclear _x} foreach [2000,2001,2002,2040];
{ctrlenable [_x, false]} foreach [1704,1706,1708,1710,1712,1714,1716,1727];
{sliderSetspeed [_x, 0.1, 0.1];sliderSetRange [_x, 0, 1]} foreach [97,99,101,108];

{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetAutoScrollDelay 0} foreach [2000,2001,2002,2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,4005,4105,4205,4305,2040,4217,5029,5031];
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetAutoScrollRewind false} foreach [2000,2001,2002,2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,4005,4105,4205,4305,2040,4217,5029,5031];
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetAutoScrollSpeed -1} foreach [2000,2001,2002,2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,4005,4105,4205,4305,2040,4217,5029,5031];

ctrlshow [1049, false];ctrlenable [1049, false];

[] call xCam_fLoadAllDef;
[] call xCam_fLoadAllStat;
[] spawn xCam_fCamUnit;
[] call xCam_fGetIcons;

execVM "\xCam\xCam\data\xCam_Show_Selected.sqf";
execVM "\xCam\xCam\data\xCam_Check_Groups.sqf";
execVM "\xCam\xCam\data\xCam_Check_Units.sqf";
execVM "\xCam\xCam\data\xCam_Info_Box.sqf";
execVM "\xCam\xCam\data\xCam_Load_Data.sqf";
execVM "\xCam\xCam\data\xCam_Load_allGroups.sqf";

if(_reload) then
{
	ctrlshow [2750, true];ctrlenable [2750, true];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Refresh project data ..."];
	{ctrlenable [_x, false]} foreach [1512,1513,1504];
	sleep 0.1;
	_scr = [] spawn xCam_fLoadUserData;
	waituntil {scriptdone _scr};
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlenable [_x, true]} foreach [1512,1513,1504];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	{[0,0,0,0,_x,2] spawn xCam_fPressList} foreach [0,1,2,3];
	sliderSetRange [600, 0, 10];
	if((xCam_Working_Height select 2) == 1) then {ctrlsettext[601, "AS"]} else {ctrlsettext[601, "AT"]};
	if((xCam_Working_Height select 3) == 1) then {ctrlsettext[602, "1"];sliderSetspeed [600, 0.1, 0.001]} else {ctrlsettext[602, "10"];sliderSetspeed [600, 0.1, 0.01]};
	sliderSetPosition [600, ((100 - (xCam_Working_Height select 0)) / 10)];
}
else
{
	sliderSetspeed [600, 0.1, 0.01];sliderSetRange [600, 0, 10];sliderSetPosition [600, 100];
	_entry = ["xCam\xCamSettings", "UI_Controls", "uic", "ARRAY"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		xCam_All_UI_Elements = _entry;
	}
	else
	{
		private _disp = uiNamespace getVariable ["xCam_Ctrls", displayNull];
		for "_i" from 0 to 7100 do
		{
			if (!isNull (_disp displayCtrl _i) && {_i != 1000}) then
			{
				xCam_All_UI_Elements pushBack _i;
			};
		};
		_entry = ["xCam\xCamSettings", "UI_Controls", "uic", xCam_All_UI_Elements] call iniDB_write;
	};
	while {(_m < 36)} do
	{
		private _arrow = "Sign_Arrow_Direction_Green_F" createVehicleLocal (position player);
		xCam_Brush_Arrows pushBack _arrow;
		_dir = _dir + 10;_m = _m + 1;
	};
	{_x hideObject true} foreach xCam_Brush_Arrows;
};

sleep 0.1;
[] spawn xCam_fDetectUnit;
ctrlSetText[2003, "No Data"];
execVM "\xCam\xCam\data\xCam_Load_ToolTip.sqf";

if (!isNil "BIS_DeathBlur") then {
	BIS_DeathBlur ppEffectAdjust [0.0];
	BIS_DeathBlur ppEffectCommit 0.0;
};

((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2000) ctrlSetActiveColor [1, 0, 0, 1];