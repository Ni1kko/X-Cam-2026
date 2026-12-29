disableSerialization;
private ["_string","_data","_pos","_dir","_asl","_array","_se","_check","_input","_i","_action","_name","_slope","_sst","_ica","_entry","_isDB","_e","_ist","_ctrlPosC","_ctrlPosD","_database","_d","_dGroup","_fi","_fc"];

_string = "";_pos = [];_dir = 0;_asl = 0;_data = [];_array = [];_se = true;_slope = "";_sst = "";_ica = [];_entry = "";_isDB = false;_e = "";_ist = "";_database = [];_d = 0;_dGroup = "";_fi = 0;_fc = 0;
_i = 1;_action = true;_input = "";_check = "";_ctrlPosC = [];_ctrlPosD = [];

_name = xCam_Cur_Obj_Group call xCam_fCutName;

private _basePath = xCam_Edit_Values select 14;
if (_basePath in ["", "default"]) then
{
	_input = format ["mission_%1", _name];
}
else
{
	_input = format ["%1\mission_%2", _basePath, _name];
};

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create Eden (v54) mission file ..."];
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
		if (_basePath in ["", "default"]) then {_input = format["mission_%1",_name]} else {_input = format["%1\mission_%2",_basePath,_name]};
		_database = [xCam_Cur_Obj_Group];
	}
	else
	{
		if (_basePath in ["", "default"]) then {_input = format["mission_%1_(%2 projects)",_name,count xCam_Active_Projects]} else {_input = format["%1\mission_%2_(%3 projects)",_basePath,_name,count xCam_Active_Projects]};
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

		private _exportObjs = [];
		private _addonSet = createHashMap;
		private _addonsList = [];

		{
			private _grpObjs = missionNamespace getVariable [_x, []];
			{
				private _rawObjData = _x getVariable "xCamObjData";
				if (!isNil "_rawObjData" && {(_x getVariable ["xCamCreated", ""]) isNotEqualTo "2"}) then {
					_exportObjs pushBack _x;
					private _srcAddons = configSourceAddonList (configFile >> "CfgVehicles" >> (typeOf _x));
					{
						if !(_x in _addonSet) then {
							_addonSet set [_x, true];
							_addonsList pushBack _x;
						};
					} forEach _srcAddons;
				};
			} forEach _grpObjs;
		} forEach _database;

		_fc = count _exportObjs;
		private _addonsSqm = (_addonsList apply { format ["\t""%1""", _x] }) joinString ("," + toString [13, 10]);

		[] call KK_fnc_makeFile;

		_data = format [
"version=54;
class EditorData
{
	moveGridStep=1;
	angleGridStep=0.2617994;
	scaleGridStep=1;
	autoGroupingDist=10;
	toggles=1;
	class ItemIDProvider
	{
		nextID=%1;
	};
};
binarizationWanted=0;
sourceName=""%2"";
addons[]=
{
%3
};
class AddonsMetaData
{
	class List
	{
		items=0;
	};
};
randomSeed=13763187;
class ScenarioData
{
	author=""X-Cam 2026"";
};
class Mission
{
	class Intel
	{
		timeOfChanges=1800.0002;
		startWeather=0;
		startWind=0;
		startWaves=0;
		forecastWeather=0;
		forecastWind=0;
		forecastWaves=0;
		forecastLightnings=0;
		year=2035;
		day=1;
		hour=12;
		minute=0;
		startFogDecay=0;
		forecastFogDecay=0;
	};
	class Entities
	{
		items=%4;",
			_fc + 1,
			_name,
			_addonsSqm,
			_fc
		];
		formatText ["%1", _data] call KK_fnc_makeFile;

		{
			private _obj = _x;
			private _idx = _forEachIndex;
			_data = call compile (_obj getVariable "xCamObjData");
			private _rawPos = call compile (_data select 0);
			private _yawDeg = _data select 1;
			private _aslVal = call compile (_obj getVariable ["xCamAslVal", "-100"]);
			private _slopeVal = call compile (_obj getVariable ["xCamSlopeVal", "0"]);
			private _scaleVal = call compile (_obj getVariable ["xCamScaleVal", "1"]);
			private _pitchArr = call compile (_obj getVariable ["xCamPitchVal", "[0,0,0]"]);
			private _simModeRaw = _obj getVariable ["xCamSimMode", "1"];

			private _simEnabled = _se;
			if (_se && {_simModeRaw isEqualTo "0"}) then { _simEnabled = false; };

			private _posX = (_rawPos select 0);
			private _posY = (_rawPos select 1) + (xCam_Edit_Values select 12);
			private _posASL = getPosASL _obj;
			private _posZ = if (_aslVal == -100) then { _posASL select 2 } else { _aslVal };

			private _pitchDeg = if (_pitchArr isEqualType [] && {count _pitchArr >= 2}) then { _pitchArr select 0 } else { 0 };
			private _bankDeg = if (_pitchArr isEqualType [] && {count _pitchArr >= 2}) then { _pitchArr select 1 } else { 0 };

			private _initParts = [];
			if (_scaleVal isEqualType 0 && {_scaleVal > 0.01} && {_scaleVal != 1}) then {
				_initParts pushBack format ["this setObjectScale %1", _scaleVal];
			};
			if (_pitchDeg != 0 || {_bankDeg != 0}) then {
				_initParts pushBack format ["[this,%1,%2] call BIS_fnc_setPitchBank", _pitchDeg, _bankDeg];
			} else {
				if (_aslVal == -100 && {_slopeVal == 1}) then {
					_initParts pushBack "this setVectorUp (surfaceNormal (getPosATL this))";
				};
			};

			private _rawInit = _obj getVariable "xCamInitLine";
			if (!isNil "_rawInit" && {_rawInit isEqualType ""} && {_rawInit isNotEqualTo ""}) then {
				private _chars = toArray _rawInit;
				{ if (_x == 124) then { _chars set [_forEachIndex, 59]; }; } forEach _chars;
				private _cleanInit = (toString _chars) splitString """" joinString """""";
				_initParts pushBack _cleanInit;
			};

			private _attrLines = [];
			if !(_simEnabled) then {
				_attrLines pushBack "				disableSimulation=1;";
			};
			if (count _initParts > 0) then {
				_attrLines pushBack format ["				init=""%1;"";", _initParts joinString ";"];
			};
			private _attrBlock = _attrLines joinString (toString [13, 10]);

			private _flags = if (_aslVal == -100 && {_slopeVal == 1}) then { 5 } else { 4 };
			private _itemStr = format [
"		class Item%1
		{
			dataType=""Object"";
			class PositionInfo
			{
				position[]={%2,%3,%4};
				angles[]={%5,%6,%7};
			};
			side=""Empty"";
			flags=%8;
			class Attributes
			{
%9
			};
			id=%10;
			type=""%11"";
		};",
				_idx,
				_posX,
				_posZ,
				_posY,
				rad _pitchDeg,
				rad _yawDeg,
				rad _bankDeg,
				_flags,
				_attrBlock,
				_idx + 1,
				typeOf _obj
			];

			ctrlSetText [1504, typeOf _obj];
			ctrlSetText [2027, format [" Export Eden v54 ... %1 / %2", _idx + 1, _fc]];
			formatText ["%1", _itemStr] call KK_fnc_makeFile;
		} forEach _exportObjs;

		formatText ["%1", "	};
};"] call KK_fnc_makeFile;

		_check = format ["%1.sqm", _input] call KK_fnc_makeFile;

		if (!(_check == "OK")) then
		{
			while {_action} do
			{
				_check = format ["%1(%2).sqm", _input, _i] call KK_fnc_makeFile;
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
		if(_check == "OK") then {[107,1] spawn xCam_fMessageBox};
	}
	else
	{
		[105,1] spawn xCam_fMessageBox;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
