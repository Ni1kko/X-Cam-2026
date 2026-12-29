//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_i","_action","_entry","_array","_c"];

_string = xCam_Color_Active;_i = 0;_c = 0;_action = true;_entry = [];_array = [];

ctrlshow [2750, true];ctrlenable [2750, true];

{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Saving changes ..."];

if(_string == "First_Default") then
{
	[6,1] spawn xCam_fMessageBox;
}
else
{
	{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
	while{_i < count cXam_Color_Array} do
	{
		_array pushback ((cXam_Color_Array select _i) select 0);
		ctrlSetText[1504, str((cXam_Color_Array select _i) select 0)];
		sleep 0.01;
		_i = _i + 1;
	};
	_entry = ["xCam\xCamColor", _string, "color", _array] call iniDB_write;
};
ctrlshow [2750, false];ctrlenable [2750, false];
sleep 0.3;
{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);