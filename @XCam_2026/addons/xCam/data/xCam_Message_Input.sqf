//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_array"];

_mode = _this select 0;
_array =	[
				["Rebuild Object Library","Press [Ok] to rebuild the object library.","xCam\Scripts\xCam_Rebuild_Objects.sqf"],
				["Rebuild Vehicle Library","Press [Ok] to rebuild the vehicle library.","xCam\Scripts\xCam_Rebuild_Vehicles.sqf"]
			];

ctrlshow [2750, true];ctrlenable [2750, true];

["Input_Val"] call xCam_fLoadCtrlSize;

{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, format[" %1",((_array select _mode) select 0)]];
ctrlSetText[1504, format["%1",((_array select _mode) select 1)]];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504);

waituntil{(xCam_Button_Action > 0)};
if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	ctrlshow [2750, false];ctrlenable [2750, false];
}
else
{
	xCam_Button_Action = 0;
	[1] execVM ((_array select _mode) select 2);
	{ctrlenable [_x, false]}foreach [1502,1503];
	ctrlSetText[2027, " Please wait ..."];
};