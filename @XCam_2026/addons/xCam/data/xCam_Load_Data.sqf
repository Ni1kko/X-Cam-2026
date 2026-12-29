//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_list","_index","_ctrls","_leader","_type","_c","_array","_data","_isDB","_dbDel","_action","_entry","_scr"];

xCam_Loading = true;
_i = 0;_unit = objNull;_group = grpNull;_list = [];_index = 0;_ctrls = [];_c = 0;_leader = objNull;_type = "";_data = [];_isDB = false;_dbDel = false;_action = true;_entry = "";_scr = "";
_array = [[43,44,45,46,47],[49,50,51,52],[54,55,56,57],[59,60,61,62],[64,65,66,67],[89,90,91]];
xCam_Adapt_Data = [0,"Set direction","Get direction","Set position z","Set position xy","Set position xyz","Set position xyz & dir","Set ASL","Set scale"];

_list = allGroups;;

{lbclear _x} foreach [2000,2001];
_index = lbAdd [2000, " "];lbSetData [2000, _index, " "];

for[{_i = 0},{_i < count _list},{_i = _i + 1}] do
{
	if((!(format["%1",(_list select _i)] == "<null-group>")) && ((count (units (_list select _i))) > 0)) then
	{
		if(!((_list select _i) in xCam_ALL_Groups)) then
		{
			_index = lbAdd [2000, format["%1",(_list select _i)]];
			lbSetData [2000, _index, (_list select _i)];
			lbsetcolor[2000, _index, ((cXam_Color_Array select 7) select 0)];
			xCam_ALL_Groups set [(count xCam_ALL_Groups), (_list select _i)];
			_leader = (leader (_list select _i));
			[_leader,2000,_index] call xCam_fSetLBData;
		};
	};
};
lbSetCurSel [2000, 0];

while{_c < count _array} do
{
	_ctrls = (_array select _c);_i = 0;
	while{_i < (count _ctrls)} do
	{
		if(((xCam_Visual_Val select _c) select _i) == 1) then
		{
			ctrlsettext[(_ctrls select _i), "X"];
		};
		_i = _i + 1;
	};
	_c = _c + 1;
};

_isDB = "xCam\Library_Obj\_xCamLibraryObjects" call iniDB_exists;
if(!(_isDB)) then
{
	_dbDel = ["xCam\xCamSettings", "Class_Filter"] call iniDB_deletesection;
	if(_dbDel) then
	{
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade ((cXam_Color_Array select 21) select 0)} foreach [5103,5104,5111,5113];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox ((cXam_Color_Array select 22) select 0)} foreach [5103,5104,5111,5113];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText ((cXam_Color_Array select 23) select 0)} foreach [5103,5104,5111,5113];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5103) ctrlSetTooltip "Selects / deselects all object classes in the list";
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5104) ctrlSetTooltip "Selects all XCam classes / selects all other classes";
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5111) ctrlSetTooltip "Starts generating the library";
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5113) ctrlSetTooltip "Starts the Xcam without any object library";
		xCam_Button_Action = 0;
		{ctrlshow [_x, true]}foreach [5100,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,5111,5112,5113,5114];
		{ctrlenable [_x, true]}foreach [5100,5101,5102,5106,5107,5108,5109,5110,5112];
		ctrlsettext[5102, " Please wait >>> searching classes >>>"];
		sleep 0.1;
		_scr = [0] spawn xCam_fCheckClasses;
		waituntil {scriptdone _scr};
		ctrlsettext[5102, " Detected object classes"];
		{ctrlenable [_x, true]}foreach [5103,5104,5105,5111,5113];
		waituntil{(xCam_Button_Action > 0)};
		if(xCam_Button_Action == 1) then
		{
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [5100,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,5111,5112,5113,5114];
			{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			{ctrlenable [_x, false]} foreach [1502,1503];
			_scr = [0] spawn xCam_fSaveClasses;
			waituntil {scriptdone _scr};
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			xCam_Button_Action = 0;
		}
		else
		{
			xCam_Button_Action = 0;
		};
	};
}
else
{
	_i = 0;ctrlshow [1049, false];ctrlenable [1049, false];
	while{_action} do
	{
		_entry = ["xCam\xCamSettings", "Class_Filter", format["idx_%1",_i], "STRING"] call iniDB_read;
		if(str(inidb_errno) == "true") then
		{
			if(!(_entry == "")) then
			{
				xCam_Class_Filter pushback _entry;
			};
			_i = _i + 1;
		}
		else
		{
			_action = false;
		};
	};
};

_isDB = "xCam\Library_Veh\_xCamLibraryVehicles" call iniDB_exists;
if(!(_isDB)) then
{
	_scr = [1] spawn xCam_fSaveLibrary;
	waituntil {scriptdone _scr};
};

_entry = ["xCam\xCamSettings", "Cam_Control", "set_0", "ARRAY"] call iniDB_read;
if(str(inidb_errno) == "true") then
{
	xCam_Camera_Control = _entry;
}
else
{
	xCam_Camera_Control = [0,0,0,0];
	_entry = ["xCam\xCamSettings", "Cam_Control", "set_0", xCam_Camera_Control] call iniDB_write;
};

_c = 1;
_data = [] call xCam_fLoadMapSettings;
while{_c < count (_data select 0)} do
{
	_index = lbAdd [7006, (((_data select 0) select _c) select 0)];
	if(count ((_data select 0) select _c) == 2) then {lbSetData [7006, _index, (((_data select 0) select _c) select 1)]} else {lbSetData [7006, _index, format["[""%1"",%2,""%3"",%4]",(((_data select 0) select _c) select 1),(((_data select 0) select _c) select 2),(((_data select 0) select _c) select 3),(((_data select 0) select _c) select 4)]]};
	lbsetcolor[7006, _index, ((cXam_Color_Array select 7) select 0)];
	_c = _c + 1;
};
lbSetCurSel [7006, 0];
onMapSingleClick (((_data select 0) select 1) select 1);

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Loading = false;
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1050) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1050) ctrlCommit 0.3;
sleep 0.3;
ctrlshow [1050, false];ctrlenable [1050, false];
	