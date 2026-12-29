//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_ctrls","_a"];

_mode = _this select 0;_a = 0;_ctrls = [72,73,74,75,84,85];

switch (xCam_Visual_Val select 6) do
{
	case 0:	{
				_mode = ((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 5);
				sliderSetPosition [97, (((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 7) select 0)];
				sliderSetPosition [99, (((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 7) select 1)];
				sliderSetPosition [101, (((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 7) select 2)];
			};
	case 5:	{
				_mode = ((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 3);
				{sliderSetPosition [_x, 1]} foreach [97,99,101,108];
			};
	default	{
				_mode = ((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 4);
				sliderSetPosition [97, (((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 6) select 0)];
				sliderSetPosition [99, (((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 6) select 1)];
				sliderSetPosition [101, (((xCam_Visual_Val select (xCam_Visual_Val select 6)) select 6) select 2)];
			};
};
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor [1,1,1,0.2]} foreach _ctrls;
while{_a < _mode} do
{
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select _a)) ctrlSetTextColor [0, 0, 0, 1];
	_a = _a + 1;
};