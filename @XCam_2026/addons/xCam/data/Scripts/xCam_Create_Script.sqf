//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_data","_pos","_dir","_asl","_array","_se","_check","_input","_i","_action","_name","_sst","_ica","_entry","_isDB","_e","_initArray","_ctrlPosC","_ctrlPosD","_database","_d","_dGroup"];

_string = "";_pos = [];_dir = 0;_asl = 0;_data = [];_array = [];_se = true;_sst = 1;_ica = [];_entry = "";_isDB = false;_e = "";_initArray = [];_database = [];_d = 0;_dGroup = "";
_i = 1;_action = true;_input = "";_check = "";_ctrlPosC = [];_ctrlPosD = [];

_name = xCam_Cur_Obj_Group call xCam_fCutName;

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create script file ..."];
ctrlSetText[1504, "enablesimulation 'true' for each object"];
{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];

if(count xCam_Active_Projects > 1) then
{
	_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) + 0.05];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) + 0.05];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetPosition [(_ctrlPosC select 0) + 0.04,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetPosition [(_ctrlPosC select 0) + 0.46,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [1499,1500,1530,1531];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
	sleep 0.2;
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1530,1531];
};

xCam_Button_Action = 0;xCam_Preload_Mode = 0;

waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	if(count xCam_Active_Projects > 1) then
	{
		_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1530,1531];
	};
	ctrlshow [2750, false];ctrlenable [2750, false];xCam_Button_Action = 0;
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
}
else
{
	if(xCam_Preload_Mode == 0) then
	{
		if((xCam_Edit_Values select 14) == "default") then {_input = format["script_%1",_name]} else {_input = format["%1\script_%2",(xCam_Edit_Values select 14),_name]};
		_database = [xCam_Cur_Obj_Group];
	}
	else
	{
		if((xCam_Edit_Values select 14) == "default") then {_input = format["script_%1_(%2 projects)",_name,count xCam_Active_Projects]} else {_input = format["%1\script_%2_(%3 projects)",(xCam_Edit_Values select 14),_name,count xCam_Active_Projects]};
		{_database set[(count _database),format["%1_%2_0",xCam_World,_x]]} foreach xCam_Active_Projects;
	};
	xCam_Button_Action = 0;
	{ctrlenable [_x, false]}foreach [1502,1503];
	_string = (ctrlText 1504);
	if(count xCam_Active_Projects > 1) then
	{
		_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1530,1531];
	};
	if(_string in ["enablesimulation 'false' for each object","enablesimulation 'true' for each object"]) then
	{
		if(_string == "enablesimulation 'false' for each object") then {_se = false};
		sleep 0.3;
					
_data = format
["private [""_obj"",""_dat"",""_cString"",""_adString""];

_obj = objNull;_dat = [];_adString = ""CAN_COLLIDE"";
_cString = {_obj = createVehicle [(_dat select 0), call compile (_dat select 1), [], 0, _adString];if((_dat select 4) == 0) then {_obj enableSimulation false};_obj setdir (_dat select 2);if((_dat select 3) == -100) then {_obj setposATL (call compile (_dat select 1))} else {_obj setposASL [((call compile (_dat select 1)) select 0),((call compile (_dat select 1)) select 1),(_dat select 3)]};if((_dat select 5) == 0) then {_obj setVectorUp [0,0,1]} else {_obj setVectorUp (surfacenormal (getPosATL _obj))};if(count (_dat select 6) > 0) then {{call _x} foreach (_dat select 6)}};
"];

formatText ["%1", _data] call KK_fnc_makeFile;

		while{_d < count _database} do
		{
			_dGroup = (_database select _d);
			{
				if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					if(!(format["%1",(_x getvariable "xCamCreated")] == "2")) then
					{
						_data = call compile (_x getvariable "xCamObjData");_ica = [];
						if(format["%1",(_x getvariable "xCamSimMode")] in ["<null>","any"]) then
						{
							if(_se) then {_sst = 1} else {_sst = 0};
						}
						else
						{
							if(_se) then
							{
								if(format["%1",(_x getvariable "xCamSimMode")] == "0") then {_sst = 0} else {_sst = 1};
							}
							else
							{
								_sst = 0;
							};
						};
						if(!(format["%1",(_x getvariable "xCamInitLine")] in ["<null>","any"])) then
						{
							_ica = (call compile (_x getvariable "xCamInitLine"));
						};
						_array = [(typeof _x),(_data select 0),(_data select 1),(call compile (_x getvariable "xCamAslVal")),_sst,(call compile (_x getvariable "xCamSlopeVal")),_ica];
						_string = format["_dat = %1;call _cString;",_array];
						ctrlSetText[1504, str(_array)];ctrlSetText[2027, " Export script file ..."];
						formatText ["%1", _string] call KK_fnc_makeFile;
					};
				};
			}	foreach (call compile _dGroup);
			_d = _d + 1;
		};
		
		_check = format["%1.sqf",_input] call KK_fnc_makeFile;
		
		if(!(_check == "OK")) then
		{
			while{_action} do
			{
				_check = format["%1(%2).sqf",_input,_i] call KK_fnc_makeFile;
				if(!(_check == "OK")) then {_i = _i + 1} else {_action = false};
				if(_i > 100) then {_action = false;[87,1] spawn xCam_fMessageBox;hintc "Output Error"};
			};
		};
		
		[] call KK_fnc_makeFile;
		
		ctrlshow [2750, false];ctrlenable [2750, false];
		sleep 0.3;
		{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		if(_check == "OK") then {[62,1] spawn xCam_fMessageBox};
	}
	else
	{
		[105,1] spawn xCam_fMessageBox;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);