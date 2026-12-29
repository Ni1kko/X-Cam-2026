//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_string","_dbDel","_c","_idx","_entry","_data","_i","_e","_isA","_cdata","_sText","_action","_d","_f","_ctrlPosC","_ctrlPosD","_scr"];

_mode = _this select 0;_c = 0;_string = "";_dbDel = false;_idx = 0;_entry = "";_data = [];_i = 0;_e = 0;_isA = 0;_cdata = [];_sText = "";_action = true;_d = 0;_f = 0;_ctrlPosC = [];_ctrlPosD = [];_scr = "";

if(_mode < 3) then
{
	if((ctrlText 4402) in ["Class filter","Filter type"]) then
	{
		lbclear (4405);_index = lbAdd [4405, ""];lbSetData [4405, _index, ""];
	};
	xCam_Button_Action = 0;ctrlSetText[4402, "Search result"];xCam_Search_Mode = 0;
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
	ctrlshow [2750, true];ctrlenable [2750, true];ctrlSetText[4402, " Search result"];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	
	_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) + 0.05];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) + 0.05];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetPosition [(_ctrlPosC select 0) + 0.03,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetPosition [(_ctrlPosC select 0) + 0.42,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [1499,1500,1532,1533];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
	sleep 0.2;
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1532,1533];

	switch (_mode) do
	{
		case 0:	{ctrlSetText[2027, " Search library by display name ..."];_sText = "display name"};
		case 1:	{ctrlSetText[2027, " Search library by class name ..."];_sText = "class name"};
		case 2:	{ctrlSetText[2027, " Search library by model name ..."];_sText = "model name"};
		default	{};
	};

	ctrlSetText[1504, "Please enter a search string"];
	{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	if(!(xCam_Unit_Selected == xCam_Logic)) then {[0,57,0,0,0,1,0] spawn xCam_fKeyControl};
	waituntil{(xCam_Button_Action > 0)};

	if(xCam_Button_Action == 1) then
	{
		xCam_Button_Action = 0;
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1532,1533];
	}
	else
	{
		_string = (ctrlText 1504);xCam_Button_Action = 0;
		{ctrlenable [_x, false]}foreach [1502,1503,1504];
		_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1532,1533];
		ctrlSetText[1504, " Please wait ..."];
		ctrlshow [1051, true];ctrlenable [1051, true];
		sleep 0.1;
		if([_string,1] call xCam_fAllowedName) then
		{
			lbclear (4405);xCam_File_Load = true;
			_index = lbAdd [4405, ""];lbSetData [4405, _index, ""];
			ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1051);
			if(xCam_Search_Mode == 0) then
			{
				[_mode,_string] call xCam_fSearchClasses;
			}
			else
			{
				[_mode,_string] call xCam_fSearchLibrary;
			};
		};
		lbSetCurSel [4405, 0];xCam_File_Load = false;
		ctrlshow [2750, false];ctrlenable [2750, false];ctrlshow [1051, false];ctrlenable [1051, false];ctrlenable [1504, true];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	};
	ctrlSetText[4402, format[" Search result for '%1' within '%2'",_string,_sText]];
	if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
}
else
{
	if(_mode in [3,4]) then
	{
		lbSetCurSel [2105, 0];
		if(_mode == 3) then {ctrlSetText[4402, "Class filter"]};
		_dbDel = ["xCam\xCamSettings", "Class_Filter"] call iniDB_deletesection;
		if(_dbDel) then
		{
			sleep 0.1;
			lbclear (2105);_action = true;
			_index = lbAdd [2105, ""];lbSetData [2105, _index, ""];
			while{_action} do
			{
				_string = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_i], "ARRAY"] call iniDB_read;_f = 0;
				if(str(inidb_errno) == "true") then
				{
					if(xCam_Filter_ID == 0) then {_f = 1} else {if(xCam_Filter_ID == 1) then {if((_string select 0) in xCam_Class_Filter) then {_f = 1}} else {if(!((_string select 0) in xCam_Class_Filter)) then {_f = 1}}};
					if(_f == 1) then
					{
						_index = lbAdd [2105, format["%1 - %2",(_string select 0),(_string select 1)]];
						lbSetData [2105, _index, (_string select 0)];
						lbsetcolor[2105, _index, ((cXam_Color_Array select 7) select 0)];
						lbSetTooltip [2105, _index, format["%1",(_string select 0)]];
						lbSetPicture [2105, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
						lbSetPictureColor [2105, _index, ((cXam_Color_Array select 36) select 0)];
						_entry = ["xCam\xCamSettings", "Class_Filter", format["idx_%1",_d], (_string select 0)] call iniDB_write;
						_d = _d + 1;
					};
					_i = _i + 1;
				}
				else
				{
					_action = false;
				};
			};
			if(_mode == 3) then
			{
				lbclear (4405);_action = true;_i = 0;
				_index = lbAdd [4405, ""];lbSetData [4405, _index, ""];
				while{_action} do
				{
					_string = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_i], "ARRAY"] call iniDB_read;
					if(str(inidb_errno) == "true") then
					{
						_index = lbAdd [4405, format["%1 - %2",(_string select 0),(_string select 1)]];
						lbSetData [4405, _index, (_string select 0)];
						if((_string select 0) in xCam_Class_Filter) then {lbsetcolor[4405, _index, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[4405, _index, ((cXam_Color_Array select 7) select 0)]};
						lbSetTooltip [4405, _index, format["%1",(_string select 0)]];
						lbSetPicture [4405, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
						lbSetPictureColor [4405, _index, ((cXam_Color_Array select 36) select 0)];
						_i = _i + 1;
					}
					else
					{
						_action = false;
					};
				};
			};
		};
	}
	else
	{
		ctrlSetText[4402, "Filter type"];
		lbclear (4405);_index = lbAdd [4405, ""];lbSetData [4405, _index, ""];lbSetCurSel [4405, 0];
		_index = lbAdd [4405, "Load all objects"];lbSetData [4405, _index, "0"];lbsetcolor[4405, _index, ((cXam_Color_Array select 7) select 0)];lbSetPicture [4405, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4405, _index, [0, 1, 0, 1]];
		_index = lbAdd [4405, "Load filer objects"];lbSetData [4405, _index, "1"];lbsetcolor[4405, _index, ((cXam_Color_Array select 7) select 0)];lbSetPicture [4405, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4405, _index, [0, 1, 0, 1]];
		_index = lbAdd [4405, "Load non filter objects"];	lbSetData [4405, _index, "2"];lbsetcolor[4405, _index, ((cXam_Color_Array select 7) select 0)];lbSetPicture [4405, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4405, _index, [0, 1, 0, 1]];	
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);