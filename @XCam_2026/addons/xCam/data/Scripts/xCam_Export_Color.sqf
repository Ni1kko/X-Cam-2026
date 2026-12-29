//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_data","_dbDel","_isDB","_i","_idx","_entry","_result"];

_string = xCam_Color_Active;_data = "";_dbDel = true;_isDB = false;_i = 0;_idx = "";_entry = "";

ctrlshow [2750, true];ctrlenable [2750, true];

["Input_Val"] call xCam_fLoadCtrlSize;

{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Export current used colorset ?"];
ctrlSetText[1504, format["%1",_string]];ctrlenable [1504, false];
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
	_entry = ["xCam\xCamColor", _string, "color", "ARRAY"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		_entry = [format["xCam\Export\%1",_string], _string, "color", _entry] call iniDB_write;
		[92,2,_string] spawn xCam_fMessageBox;
	};
};

ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];