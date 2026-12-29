disableSerialization;
private ["_string","_data","_pos","_dir","_asl","_array","_se","_check","_input","_i","_action","_name","_sst","_ica","_entry","_isDB","_e","_initArray","_ctrlPosC","_ctrlPosD","_database","_d","_dGroup"];

_string = "";_pos = [];_dir = 0;_asl = 0;_data = [];_array = [];_se = true;_sst = 1;_ica = [];_entry = "";_isDB = false;_e = "";_initArray = [];_database = [];_d = 0;_dGroup = "";
_i = 1;_action = true;_input = "";_check = "";_ctrlPosC = [];_ctrlPosD = [];

_name = xCam_Cur_Obj_Group call xCam_fCutName;
private _basePath = xCam_Edit_Values select 14;

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create Arma 3 2.22 script file ..."];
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
		if (_basePath in ["", "default"]) then {_input = format["script_%1",_name]} else {_input = format["%1\script_%2",_basePath,_name]};
		_database = [xCam_Cur_Obj_Group];
	}
	else
	{
		if (_basePath in ["", "default"]) then {_input = format["script_%1_(%2 projects)",_name,count xCam_Active_Projects]} else {_input = format["%1\script_%2_(%3 projects)",_basePath,_name,count xCam_Active_Projects]};
		{_database pushBack format["%1_%2_0",xCam_World,_x]} foreach xCam_Active_Projects;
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
		sleep 0.2;

		[] call KK_fnc_makeFile;

		private _header = "if (!isServer) exitWith {};
private _xCamObjects = [";
		formatText ["%1", _header] call KK_fnc_makeFile;

		private _rows = [];
		while {_d < count _database} do
		{
			_dGroup = (_database select _d);
			{
				private _rawObjData = _x getVariable "xCamObjData";
				if (!isNil "_rawObjData" && {(_x getVariable ["xCamCreated", ""]) isNotEqualTo "2"}) then
				{
					_data = call compile _rawObjData;
					private _rawPos = call compile (_data select 0);
					private _aslVal = call compile (_x getVariable ["xCamAslVal", "-100"]);
					private _slopeVal = call compile (_x getVariable ["xCamSlopeVal", "0"]);
					private _scaleVal = call compile (_x getVariable ["xCamScaleVal", "1"]);
					private _pitchArr = call compile (_x getVariable ["xCamPitchVal", "[0,0,0]"]);
					private _simModeRaw = _x getVariable ["xCamSimMode", "1"];

					if (_se && {_simModeRaw isNotEqualTo "0"}) then { _sst = 1 } else { _sst = 0 };

					_ica = [];
					private _rawInit = _x getVariable "xCamInitLine";
					if (!isNil "_rawInit" && {_rawInit isEqualType ""} && {_rawInit isNotEqualTo ""}) then
					{
						_ica = call compile _rawInit;
						if (isNil "_ica" || {!(_ica isEqualType [])}) then { _ica = []; };
					};

					private _pitchPair = if (_pitchArr isEqualType [] && {count _pitchArr >= 2}) then { [_pitchArr select 0, _pitchArr select 1] } else { [0, 0] };
					_array = [typeOf _x, _rawPos, _data select 1, _aslVal, _sst, _slopeVal, _scaleVal, _pitchPair, _ica];
					_rows pushBack (format ["    %1", _array]);
					ctrlSetText [1504, typeOf _x];
					ctrlSetText [2027, format [" Export 2.22 SQF ... %1", count _rows]];
				};
			} forEach (missionNamespace getVariable [_dGroup, []]);
			_d = _d + 1;
		};

		private _rowCount = count _rows;
		{
			private _sep = if (_forEachIndex < (_rowCount - 1)) then { "," } else { "" };
			formatText ["%1%2", _x, _sep] call KK_fnc_makeFile;
		} forEach _rows;

		private _footer = "];

{
    _x params [""_type"", ""_pos"", ""_dir"", ""_asl"", ""_sim"", ""_slope"", ""_scale"", ""_pb"", ""_inits""];
    private _obj = createVehicle [_type, _pos, [], 0, ""CAN_COLLIDE""];
    _obj setDir _dir;
    if (_asl == -100) then {
        _obj setPosATL _pos;
    } else {
        _obj setPosASL [_pos select 0, _pos select 1, _asl];
    };
    if ((_pb select 0) != 0 || {(_pb select 1) != 0}) then {
        [_obj, _pb select 0, _pb select 1] call BIS_fnc_setPitchBank;
    } else {
        if (_slope == 0) then {
            _obj setVectorUp [0, 0, 1];
        } else {
            _obj setVectorUp (surfaceNormal (getPosATL _obj));
        };
    };
    if (_scale > 0.01 && {_scale != 1}) then {
        _obj setObjectScale _scale;
    };
    if (_sim == 0) then {
        _obj enableSimulationGlobal false;
    };
    if (count _inits > 0) then {
        { _obj call _x; } forEach _inits;
    };
} forEach _xCamObjects;";
		formatText ["%1", _footer] call KK_fnc_makeFile;

		_check = format ["%1.sqf", _input] call KK_fnc_makeFile;

		if (!(_check == "OK")) then
		{
			while {_action} do
			{
				_check = format ["%1(%2).sqf", _input, _i] call KK_fnc_makeFile;
				if (!(_check == "OK")) then {_i = _i + 1} else {_action = false};
				if (_i > 100) then {_action = false;[87,1] spawn xCam_fMessageBox;hintc "Output Error"};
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
