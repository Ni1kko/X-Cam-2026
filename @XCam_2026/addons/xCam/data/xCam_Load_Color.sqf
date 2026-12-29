//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_name","_a","_i","_c","_id","_entry","_array","_type"];

_name = "";_a = 0;_i = 0;_entry = [];_id = [];_type = 0;_c = 0;
_array = [0,0,0,0,1,1,1,2,2,2,1,0,8,1,0,8,0,8,2,3,4,5,6,7,8,8,8,8,8,8,0,0,0,0,0,1,9];

if(count _this > 0) then
{
	_name = _this select 0;

	_entry = ["xCam\xCamColor", _name, "color", "ARRAY"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor [((_entry select 0) select 0),((_entry select 0) select 1),((_entry select 0) select 2),1]} foreach [1049,1050];
		for [{_a = 0},{_a < count _entry},{_a = _a + 1}] do
		{
			_id = (_entry select _a);
			if(count _id == 4) then
			{
				{((cXam_Color_Array select _a) select 0) set[_x, (_id select _x)]} foreach [0,1,2,3];
			}
			else
			{
				{((cXam_Color_Array select _a) select 0) set[_x, (_id select _x)]} foreach [0,1];
			};
			_type = (_array select _a);_i = 0;
			switch (_type) do
			{
				case 0:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 1:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 2:	{
							//nothing
						};
				case 3:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetForegroundColor _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 4:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetActiveColor _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 5:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 6:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 7:	{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText _id} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 8:	{
							private _fIdx = _id select 0;
							private _fName = if (_fIdx >= 0 && {_fIdx < count xCam_Font_Set}) then { xCam_Font_Set select _fIdx } else { "RobotoCondensed" };
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFont _fName} foreach ((cXam_Color_Array select _a) select 1);
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFontHeight (SafeZoneH * (_id select 1))} foreach ((cXam_Color_Array select _a) select 1);
						};
				case 9:	{
							//nothing
						};
				Default {};
			};
		};
		_array = [2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,3655,4005,4105,4205,4305,2040,4217,5029,5031];_i = 0;_c = 0;
		for "_i" from 0 to ((count _array) - 1) do
		{
			for "_c" from 0 to ((lbsize (_array select _i)) - 1) do
			{
				lbSetPictureColor [(_array select _i), _c, ((cXam_Color_Array select 36) select 0)];
			};
		};
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor (_entry select 7)} foreach [2003,96,98,100,107];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor (_entry select 7)} foreach [5026,5027,5028,5019,5020];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor (_entry select 8)} foreach [2004,2053,2055,2057,2059,2061];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor (_entry select 4)} foreach [1703];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor (_entry select 1)} foreach [1703];
		{[_x] call xCam_fListColor} foreach [2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,3655,4005,4105,4205,4305,2040,4217,5029,5031];
		if((xCam_nMode == 4) && ((lbCurSel 2050) > 0)) then {[] spawn xCam_fLoadSysVal};
		xCam_Color_Active = _name;
	}
	else
	{
		[] execVM "\xCam\xCam\data\xCam_Load_Color.sqf";
	};
}
else
{
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor [(((cXam_Color_Array select 0) select 0) select 0),(((cXam_Color_Array select 0) select 0) select 1),(((cXam_Color_Array select 0) select 0) select 2),1]} foreach [1049,1050];
	for [{_a = 0},{_a < count cXam_Color_Array},{_a = _a + 1}] do
	{
		_id = ((cXam_Color_Array select _a) select 0);
		_type = (_array select _a);
		switch (_type) do
		{
			case 0:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 1:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 2:	{
						//nothing
					};
			case 3:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetForegroundColor _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 4:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetActiveColor _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 5:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 6:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 7:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText _id} foreach ((cXam_Color_Array select _a) select 1);
					};
			case 8:	{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFont (xCam_Font_Set select (_id select 0))} foreach ((cXam_Color_Array select _a) select 1);
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFontHeight (SafeZoneH * (_id select 1))} foreach ((cXam_Color_Array select _a) select 1);
					};
			Default {};
		};
	};
	_array = [2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,3655,4005,4105,4205,4305,2040,4217,5029,5031];_i = 0;_c = 0;
	for "_i" from 0 to ((count _array) - 1) do
	{
		for "_c" from 0 to ((lbsize (_array select _i)) - 1) do
		{
			lbSetPictureColor [(_array select _i), _c, ((cXam_Color_Array select 36) select 0)];
		};
	};
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 7) select 0)} foreach [2003,96,98,100,107,7006];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 7) select 0)} foreach [5026,5027,5028,5019,5020];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 8) select 0)} foreach [2004,2053,2055,2057,2059,2061];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 4) select 0)} foreach [1703];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor ((cXam_Color_Array select 1) select 0)} foreach [1703];
	{[_x] call xCam_fListColor} foreach [2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,3655,4005,4105,4205,4305,2040,5029,5031];
	if((xCam_nMode == 4) && ((lbCurSel 2050) > 0)) then {[] spawn xCam_fLoadSysVal};
	xCam_Color_Active = "First_Default";
};