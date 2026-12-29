//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_i","_eArray","_wArray","_gArray","_cArray","_all","_group","_side"];

_all = [];_group = "";_side = "";_eArray = [];_wArray = [];_gArray = [];_cArray = [];

xCam_West_Array = [];xCam_East_Array = [];xCam_Guer_Array = [];xCam_Civ_Array = [];

while{dialog} do
{
	if(({(_x > 0)} count [((xCam_Visual_Val select 3) select 0),((xCam_Visual_Val select 3) select 1),((xCam_Visual_Val select 3) select 2),((xCam_Visual_Val select 3) select 3)]) > 0) then
	{
		_all = allGroups;_i = 0;
		_eArray = [];_wArray = [];_gArray = [];_cArray = [];
		while{_i < count _all} do
		{
			_group = (_all select _i);
			switch (format["%1",(side (leader _group))]) do
			{
				case "EAST":	{_eArray pushback _group};
				case "WEST":	{_wArray pushback _group};
				case "GUER":	{_gArray pushback _group};
				case "CIV":		{_cArray pushback _group};
				default			{};
			};
			_i = _i + 1;
		};
		if(!(count _wArray == count xCam_West_Array)) then {xCam_West_Array = _wArray};
		if(!(count _eArray == count xCam_East_Array)) then {xCam_East_Array = _eArray};
		if(!(count _gArray == count xCam_Guer_Array)) then {xCam_Guer_Array = _gArray};
		if(!(count _cArray == count xCam_Civ_Array)) then {xCam_Civ_Array = _cArray};
	};
	sleep 3;
};