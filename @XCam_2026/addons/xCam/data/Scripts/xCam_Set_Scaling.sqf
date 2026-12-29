//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_c","_idx","_entry","_obj","_rad","_cdata"];

_string = _this select 0;_c = 0;_idx = "";_entry = "";_rad = 0;_cdata = [];

xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Set random scaling for each object ..."];
ctrlSetText[1504, "[ 1 , 1 ]"];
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
		private _minS = (_entry select 0) max 0.05;
		private _maxS = ((_entry select 1) max _minS) min 25;
		for "_c" from 0 to ((count xCam_Selected_Objects) - 1) do
		{
			_obj = xCam_Selected_Objects select _c;
			_rad = (_minS + (random (_maxS - _minS))) max 0.05 min 25;
			_obj setVariable ["xCamScaleVal",format["%1",_rad],false];
			_obj setObjectScale _rad;
		};
	};
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	[69,1] spawn xCam_fMessageBox;
};
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};