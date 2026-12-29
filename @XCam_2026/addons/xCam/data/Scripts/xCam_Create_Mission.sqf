//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_data","_pos","_dir","_asl","_array","_se","_check","_input","_i","_action","_name","_slope","_sst","_ica","_entry","_isDB","_e","_ist","_ctrlPosC","_ctrlPosD","_database","_d","_dGroup","_fi","_fc"];

_string = "";_pos = [];_dir = 0;_asl = 0;_data = [];_array = [];_se = true;_slope = "";_sst = "";_ica = [];_entry = "";_isDB = false;_e = "";_ist = "";_database = [];_d = 0;_dGroup = "";_fi = 0;_fc = 0;
_i = 1;_action = true;_input = "";_check = "";_ctrlPosC = [];_ctrlPosD = [];

_name = xCam_Cur_Obj_Group call xCam_fCutName;

if((xCam_Edit_Values select 14) == "default") then
{
	_input = format["mission_%1",_name];
}
else
{
	_input = format["%1\mission_%2",(xCam_Edit_Values select 14),_name];
};

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create mission file ..."];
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
		if((xCam_Edit_Values select 14) == "default") then {_input = format["mission_%1",_name]} else {_input = format["%1\mission_%2",(xCam_Edit_Values select 14),_name]};
		_database = [xCam_Cur_Obj_Group];_fc = (count (call compile xCam_Cur_Obj_Group));
	}
	else
	{
		if((xCam_Edit_Values select 14) == "default") then {_input = format["mission_%1_(%2 projects)",_name,count xCam_Active_Projects]} else {_input = format["%1\mission_%2_(%3 projects)",(xCam_Edit_Values select 14),_name,count xCam_Active_Projects]};
		{_database set[(count _database),format["%1_%2_0",xCam_World,_x]]} foreach xCam_Active_Projects;
		{_fc = _fc + (count (call compile _x))} foreach _database;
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
["version=12;
class Mission
{
	addOns[]=
	{
	};
	addOnsAuto[]=
	{
	};
	randomSeed=13763187;
	class Intel
	{
		timeOfChanges=0;startWeather=0;startWind=0;startWaves=0;forecastWeather=0;forecastWind=0;forecastWaves=0;forecastLightnings=0;year=2035;day=1;hour=12;minute=0;startFogDecay=0;forecastFogDecay=0;
	};
	class Vehicles
	{
		items=%1;",_fc];

formatText ["%1", _data] call KK_fnc_makeFile;

	while{_d < count _database} do
	{
		_dGroup = (_database select _d);
		{
			if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
			{
				if(!(format["%1",(_x getvariable "xCamCreated")] == "2")) then
				{
					_data = call compile (_x getvariable "xCamObjData");_ica = "";_ist = "";
					if(format["%1",(_x getvariable "xCamSimMode")] in ["<null>","any"]) then
					{
						if(_se) then {_sst = "this enableSimulation true"} else {_sst = "this enableSimulation false"};
					}
					else
					{
						if(_se) then
						{
							if(format["%1",(_x getvariable "xCamSimMode")] == "0") then {_sst = "this enableSimulation false"} else {_sst = "this enableSimulation true"};
						}
						else
						{
							_sst = "this enableSimulation false";
						};
					};
					if(!(format["%1",(_x getvariable "xCamInitLine")] in ["<null>","any"])) then
					{
						_ica = (_x getvariable "xCamInitLine");
					};
					if((call compile (_x getvariable "xCamAslVal")) == -100) then
					{
						if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_slope = "this setVectorUp [0,0,1]"} else {_slope = "this setVectorUp (surfacenormal (getPosATL this))"};
						_new = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1) + (xCam_Edit_Values select 12),((call compile (_data select 0)) select 2)];
						_array = [(typeof _x),_new call KK_fPositionToString,(_data select 1),0];
						_pos = [(_array select 1)] call xCam_fSplitPosition;
						_asl = format["this setposATL [%1,%2,%3]",(_pos select 0),(_pos select 1),(_pos select 2)];
					}
					else
					{
						_slope = "this setVectorUp [0,0,1]";
						_new = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1) + (xCam_Edit_Values select 12),((getposATL _x) select 2)];
						_array = [(typeof _x),_new call KK_fPositionToString,(_data select 1),0];
						_pos = [(_array select 1)] call xCam_fSplitPosition;
						_asl = format["this setposASL [%1,%2,%3]",(_pos select 0),(_pos select 1),(call compile (_x getvariable "xCamAslVal"))];
					};
					if(_ica == "") then
					{
_string = format
["		class Item%1{position[]={%2,%3,%4};azimut=%7;offsetY=%3;id=%5;side=""EMPTY"";vehicle=""%6"";skill=0.60000002;init=""%10;this setdir %7;%8;%9"";};",(_foreachIndex + _fi),(_pos select 0),(_pos select 2),(_pos select 1),((_foreachIndex + _fi) + 1),(_array select 0),(_array select 2),_asl,_slope,_sst];
					ctrlSetText[1504, str(_array)];ctrlSetText[2027, " Export mission file ..."];
					formatText ["%1", _string] call KK_fnc_makeFile;
					}
					else
					{
						_ist = toArray(_ica);
						{if(_x == 124) then {_ist set[_foreachIndex, 59]}} foreach _ist;
						_entry = toString(_ist);
						
_string = format
["		class Item%1{position[]={%2,%3,%4};azimut=%7;offsetY=%3;id=%5;side=""EMPTY"";vehicle=""%6"";skill=0.60000002;init=""%10;this setdir %7;%8;%9;%11"";};",(_foreachIndex + _fi),(_pos select 0),(_pos select 2),(_pos select 1),((_foreachIndex + _fi) + 1),(_array select 0),(_array select 2),_asl,_slope,_sst,_entry];
					ctrlSetText[1504, str(_array)];ctrlSetText[2027, " Export mission file ..."];
					formatText ["%1", _string] call KK_fnc_makeFile;
					};
				};
			};
		}	foreach (call compile _dGroup);
		_d = _d + 1;_fi = _fi + (count (call compile _dGroup));
	};
		
_string = format
["	};
};
class Intro
{
	addOns[]=
	{
	};
	addOnsAuto[]=
	{
	};
	randomSeed=13763187;
	class Intel
	{
		timeOfChanges=0;startWeather=0;startWind=0;startWaves=0;forecastWeather=0;forecastWind=0;forecastWaves=0;forecastLightnings=0;year=2035;day=1;hour=12;minute=0;startFogDecay=0;forecastFogDecay=0;
	};
};
class OutroWin
{
	addOns[]=
	{
	};
	addOnsAuto[]=
	{
	};
	randomSeed=13763187;
	class Intel
	{
		timeOfChanges=0;startWeather=0;startWind=0;startWaves=0;forecastWeather=0;forecastWind=0;forecastWaves=0;forecastLightnings=0;year=2035;day=1;hour=12;minute=0;startFogDecay=0;forecastFogDecay=0;
	};
};
class OutroLoose
{
	addOns[]=
	{
	};
	addOnsAuto[]=
	{
	};
	randomSeed=13763187;
	class Intel
	{
		timeOfChanges=0;startWeather=0;startWind=0;startWaves=0;forecastWeather=0;forecastWind=0;forecastWaves=0;forecastLightnings=0;year=2035;day=1;hour=12;minute=0;startFogDecay=0;forecastFogDecay=0;
	};
};
"];

formatText ["%1", _string] call KK_fnc_makeFile;	
		
		_check = format["%1.sqm",_input] call KK_fnc_makeFile;
		
		if(!(_check == "OK")) then
		{
			while{_action} do
			{
				_check = format["%1(%2).sqm",_input,_i] call KK_fnc_makeFile;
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
		if(_check == "OK") then {[107,1] spawn xCam_fMessageBox};
	}
	else
	{
		[105,1] spawn xCam_fMessageBox;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);