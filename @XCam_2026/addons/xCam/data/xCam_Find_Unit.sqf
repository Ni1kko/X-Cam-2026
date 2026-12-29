//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_lGroup","_lUnit","_a","_s","_index"];

_unit = objNull;_i = 1;_lGroup = grpNull;_lUnit = objNull;_a = 0;_s = 0;_index = 0;
if(!(xCam_G_List == 6)) then
{
	if(!(isNull (gunner (_this select 0)))) then {_unit = (gunner (_this select 0))} else {_unit = (driver (_this select 0))};
	_group = (group _unit);
	while{_i < (lbsize 2000)} do
	{
		_lGroup = (xCam_ALL_Groups select (_i - 1));
		if(_lGroup == _group) then
		{
			if(!(_i == (lbCurSel 2000))) then
			{
				lbSetCurSel [2000, _i];
				sleep 0.1;
			};
			xCam_Searching = true;_s = 0;
			xCam_Group_Selected = _lGroup;xCam_Group_Temp = _lGroup;
			if(!(_lGroup in xCam_Debug_Group)) then {xCam_Debug_Group = [_lGroup]};
			while{_s < count (units _lGroup)} do
			{
				_lUnit = ((units _lGroup) select _s);
				if(_lUnit == _unit) then
				{
					xCam_Nearest_Object = objNull;
					xCam_Unit_Selected = _lUnit;
					lbSetCurSel [2001, _s];
				};
				_s = _s + 1;
			};
			_i = (lbsize 2000);
		}
		else
		{
			_i = _i + 1;
		};
	};
}
else
{
	while{_i < (lbsize 2000)} do
	{
		_lGroup = (xCam_Vehicle_Types select (_i - 1));
		if(_lGroup == typeof (_this select 0)) then
		{
			lbSetCurSel [2000, _i];_s = 0;
			sleep 0.1;
			xCam_Searching = true;
			while{_s < count (xCam_Vehicle_Units select (_i - 1))} do
			{
				if(((xCam_Vehicle_Units select (_i - 1)) select _s) == (_this select 0)) then
				{
					xCam_Nearest_Object = objNull;
					xCam_Unit_Selected = (_this select 0);
					lbSetCurSel [2001, _s];
					_s = count (xCam_Vehicle_Units select (_i - 1));
					_i = (lbsize 2000);
				};
				_s = _s + 1;
			};
			_i = _i + 1;
		}
		else
		{
			_i = _i + 1;
		};
	};
};
sleep 0.3;
xCam_Searching = false;