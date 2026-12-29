//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_vPos","_isPos","_data","_array"];

_vPos = _this;_isPos = true;_data = [];_array = [];

if(({_x > 0} count xCam_Multi_List_V) > 0) then
{
	if(((xCam_Multi_List_V select 1) + (xCam_Multi_List_V select 2)) > 0) then
	{
		if((xCam_Multi_List_V select 1) > 0) then
		{
			if((getTerrainHeightASL [(_vPos select 0), (_vPos select 1)]) < (xCam_Multi_List_V select 1)) then
			{
				_isPos = false;
			}
			else
			{
				if((xCam_Multi_List_V select 2) == 1) then
				{
					if(isOnRoad _vPos) then
					{
						_isPos = false;
					};
				};
			};
		}
		else
		{
			if((xCam_Multi_List_V select 2) == 1) then
			{
				if(isOnRoad _vPos) then
				{
					_isPos = false;
				};
			};
		};
	};
	if(_isPos) then
	{
		if((xCam_Multi_List_V select 3) > 0) then
		{
			_array = nearestObjects [_vPos, [], ((xCam_Multi_List_V select 3) * 2)];
			{
				if(!(_x in xCam_Brush_Objects)) then
				{
					if(!((format["%1",typeof _x]) in xCam_Bad_Objects)) then
					{
						if(!(_x in xCam_Brush_Arrows)) then
						{
							if([_x,_vPos] call BIS_fnc_distance2D <= (xCam_Multi_List_V select 3)) then {_isPos = false};
						};
					};
				};
			} 	foreach _array;
		};
		if(_isPos) then
		{
			{if(_foreachIndex > 3) then {if(_x > 0) then {_data pushback (xCam_Multi_List_E select _foreachIndex)}}} foreach xCam_Multi_List_V;
			if(count _data > 0) then
			{
				if(!((surfaceType [(_vPos select 0), (_vPos select 1)]) in _data)) then {_isPos = false};
			};
		};
	};
};

_isPos