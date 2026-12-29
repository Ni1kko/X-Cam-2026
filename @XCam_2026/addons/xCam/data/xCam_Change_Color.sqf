//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_id","_ctrls","_array","_i","_c","_type"];

_mode = _this select 0;_id = _this select 1;_type = _this select 2;_ctrls = [2054,2056,2058,2060,2062];_array = [2005,2006,2007,2040,2105,2106,2107,2050,2051,4005,4105,4205,4305,4217,5029,5031];_i = 0;_c = 0;

((cXam_Color_Array select _mode) select 0) set[_id,(sliderPosition (_ctrls select _id))];

switch (_type) do
{
	case 0:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 1:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 2:	{
				for "_i" from 0 to ((count _array) - 1) do
				{
					for "_c" from 0 to ((lbsize (_array select _i)) - 1) do
					{
						lbsetcolor[(_array select _i), _c, ((cXam_Color_Array select 7) select 0)];
					};
				};
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 7) select 0)} foreach [2003];
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 8) select 0)} foreach [2004,2053,2055,2057,2059,2061];
				{[_x] call xCam_fListColor} foreach [2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,3655,4005,4105,4205,4305,2040,4217,5029,5031];
			};
	case 3:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetForegroundColor ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 4:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetActiveColor ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 5:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 6:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 7:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText ((cXam_Color_Array select _mode) select 0)} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 8:	{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFont (xCam_Font_Set select (((cXam_Color_Array select _mode) select 0) select 0))} foreach ((cXam_Color_Array select _mode) select 1);
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFontHeight (SafeZoneH *(((cXam_Color_Array select _mode) select 0) select 1))} foreach ((cXam_Color_Array select _mode) select 1);
			};
	case 9:	{
				for "_i" from 0 to ((count _array) - 1) do
				{
					for "_c" from 0 to ((lbsize (_array select _i)) - 1) do
					{
						lbSetPictureColor [(_array select _i), _c, ((cXam_Color_Array select 36) select 0)];
					};
				};
			};
	Default {};
};