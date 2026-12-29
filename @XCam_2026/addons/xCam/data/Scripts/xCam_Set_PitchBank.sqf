//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_c","_idx","_entry","_obj","_rad","_cdata","_array"];

_string = _this select 0;_c = 0;_idx = "";_entry = "";_rad = 0;_cdata = [];_array = [];

xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Set random pitchbank for each object ..."];
ctrlSetText[1504, "[ 0 , 0 ]"];
{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	_entry = call compile (ctrlText 1504);
	{ctrlenable [_x, false]}foreach [1502,1503];xCam_Button_Action = 0;
	if (!isNil "_entry" && {_entry isEqualType []} && {count _entry >= 2}) then {
		for "_c" from 0 to ((count xCam_Selected_Objects) - 1) do
		{
			_obj = xCam_Selected_Objects select _c;
			_array = [((-(_entry select 0)) + (random ((_entry select 0) * 2))),((-(_entry select 1)) + (random ((_entry select 1) * 2))),0];
			_obj setVariable ["xCamPitchVal",format["%1",_array],false];
			[_obj, _array select 0, _array select 1] call BIS_fnc_setPitchBank;
		};
	};
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	[74,1] spawn xCam_fMessageBox;
};
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};