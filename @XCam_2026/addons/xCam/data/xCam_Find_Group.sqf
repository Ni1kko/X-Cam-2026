//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_pos","_i","_unit","_group","_fObj","_s","_mode"];

_pos = _this select 0;_mode = _this select 1;_unit = objNull;_i = 1;_fObj = [];_s = 0;

if(xCam_nMode == 1) then
{
	_fObj = (nearestObjects [[(_pos select 0),(_pos select 1),0], ["MAN","TANK","StaticWeapon","CAR","AIR","SHIP"], (15 * _mode)]);
	if(count _fObj > 0) then
	{
		if(!((format["%1",typeof (_fObj select 0)]) in xCam_Bad_Objects)) then
		{
			if(count (crew (_fObj select 0)) > 0) then
			{
				if(!((vehicle ((crew (_fObj select 0)) select 0)) == xCam_Unit_Selected)) then
				{
					if(!((vehicle ((crew (_fObj select 0)) select 0)) == xCam_Nearest_Object)) then
					{
						_unit = (vehicle ((crew (_fObj select 0)) select 0));
					};
				};
			};
		};
	};

	if(!(isNull _unit)) then
	{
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
					xCam_Searching = true;_s = 0;
					xCam_Group_Selected = _lGroup;xCam_Group_Temp = _lGroup;
					if(!(_lGroup in xCam_Debug_Group)) then {xCam_Debug_Group = [_lGroup]};
					if(_mode == 2) then
					{
						xCam_Nearest_Object = objNull;
						xCam_Unit_Selected = _unit;
					}
					else
					{
						sleep 0.1;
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
					};
					_i = (lbsize 2000);
				};
			}
			else
			{
				_i = _i + 1;
			};
		};
	};
	sleep 0.1;
	xCam_Searching = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);