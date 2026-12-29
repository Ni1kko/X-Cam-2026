//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_name","_string","_data","_pos","_dir","_check","_array","_mdata","_model","_new","_types","_tID","_scale","_pitch","_bank","_input","_i","_action","_se","_ctrlPosC","_ctrlPosD","_database","_d","_dGroup"];

_string = "";_pos = [];_dir = 0;_check = "";_data = [];_array = [];_mdata = "";_model = "";_new = [];_types = [];_tID = [];_database = [];_d = 0;_dGroup = "";
_scale = "1.000000";_pitch = "0.000000";_bank = "0.000000";_i = 1;_action = true;_input = "";_se = true;_ctrlPosC = [];_ctrlPosD = [];

_name = xCam_Cur_Obj_Group call xCam_fCutName;

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create terrain builder file ..."];
ctrlSetText[1504, "relative height 'true' for each object"];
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
		if((xCam_Edit_Values select 14) in ["","default"]) then {_input = _name} else {_input = format["%1\%2",(xCam_Edit_Values select 14),_name]};
		_database = [xCam_Cur_Obj_Group];
	}
	else
	{
		if((xCam_Edit_Values select 14) in ["","default"]) then {_input = format["%1_(%2 projects)",_name,count xCam_Active_Projects]} else {_input = format["%1\%2_(%3 projects)",(xCam_Edit_Values select 14),_name,count xCam_Active_Projects]};
		{_database set[(count _database),format["%1_%2_0",xCam_World,_x]]} foreach xCam_Active_Projects;
	};
	xCam_Button_Action = 0;_string = (ctrlText 1504);
	if(_string in ["relative height 'true' for each object","relative height 'false' for each object"]) then
	{
		if(_string == "relative height 'false' for each object") then {_se = false};
		if(count xCam_Active_Projects > 1) then
		{
			_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1530,1531];
		};
		{ctrlenable [_x, false]}foreach [1502,1503];
		sleep 0.1;
		while{_d < count _database} do
		{
			_dGroup = (_database select _d);
			{
				if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					if(!(format["%1",(_x getvariable "xCamCreated")] == "2")) then
					{
						_data = call compile (_x getvariable "xCamObjData");
						if((xCam_Edit_Values select 17) == 0) then
						{
							if(!((typeof _x) in _types)) then
							{
								_types pushback (typeof _x);
								_mdata = (_x getvariable "xCamModData");
								_model = [_mdata] call xCam_fGetModel;
								_tID pushback _model;
							}
							else
							{
								_model = (_tID select (_types find (typeof _x)));
							};
						}
						else
						{
							_model = [(_x getvariable "xCamModData")] call xCam_fCutModel;
						};
						if(_se) then 
						{
							_new = [((call compile (_data select 0)) select 0) + (xCam_Edit_Values select 11),((call compile (_data select 0)) select 1) + (xCam_Edit_Values select 12),((getposATL _x) select 2)];
							_array = [(typeof _x),_new call KK_fPositionToString,(_data select 1),0];
							_pos = [(_array select 1)] call xCam_fSplitPosition;
						}
						else
						{
							_new = [((call compile (_data select 0)) select 0) + (xCam_Edit_Values select 11),((call compile (_data select 0)) select 1) + (xCam_Edit_Values select 12),((getposASL _x) select 2)];
							_array = [(typeof _x),_new call KK_fPositionToString,(_data select 1),0];
							_pos = [(_array select 1)] call xCam_fSplitPosition;
						};
						if((xCam_Edit_Values select 17) == 0) then
						{
							if(!(format["%1",(_x getvariable "xCamScaleVal")] in ["<null>","any"])) then {_scale = (_x getvariable "xCamScaleVal")} else {_scale = "1"};
							if(!(format["%1",(_x getvariable "xCamPitchVal")] in ["<null>","any"])) then {_pitch = format["%1",((call compile (_x getvariable "xCamPitchVal")) select 0)];_bank = format["%1",((call compile (_x getvariable "xCamPitchVal")) select 1)]} else {_pitch = "0";_bank = "0"};
							_string = format["""%1"";%2;%3;%4;%7;%8;%6;%5",toLower(_model),(_pos select 0),(_pos select 1),(_array select 2),(_pos select 2),_scale,_pitch,_bank];
							ctrlSetText[1504, str(_array)];ctrlSetText[2027, " Export TerrainBuilder file ..."];
						}
						else
						{
							if(!(_model == "")) then
							{
								_string = format["""%1"";%2;%3;%4;%5;",toLower(_model),(_pos select 0),(_pos select 1),(_pos select 2),(_array select 2)];
								ctrlSetText[1504, str(_array)];ctrlSetText[2027, " Export TerrainBuilder file ..."];
							};
						};
						formatText ["%1", _string] call KK_fnc_makeFile;
					};
				};
			}	foreach (call compile _dGroup);
			_d = _d + 1;
		};

		_check = format["%1.txt",_input] call KK_fnc_makeFile;

		if(!(_check == "OK")) then
		{
			while{_action} do
			{
				_check = format["%1(%2).txt",_input,_i] call KK_fnc_makeFile;
				if(!(_check == "OK")) then {_i = _i + 1} else {_action = false};
				if(_i > 100) then {_action = false;[87,1] spawn xCam_fMessageBox;hintc "Output Error"};
			};
		};
		
		[] call KK_fnc_makeFile;

		ctrlshow [2750, false];ctrlenable [2750, false];
		sleep 0.1;
		{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		if(_check == "OK") then {[83,1] spawn xCam_fMessageBox};
	}
	else
	{
		[105,1] spawn xCam_fMessageBox;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);