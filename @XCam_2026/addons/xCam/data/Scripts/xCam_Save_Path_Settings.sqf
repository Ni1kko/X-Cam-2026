//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_c","_idx","_entry"];

_string = _this select 0;_c = 0;_idx = "";_entry = "";

xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Set a global save path ..."];
ctrlSetText[1504, format["%1",(xCam_Edit_Values select 14)]];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	if((ctrlText 1504) == "") then
	{
		_idx = "default";
	}
	else
	{
		_idx = (ctrlText 1504);
	};
	{ctrlenable [_x, false]}foreach [1502,1503];xCam_Button_Action = 0;
	xCam_Edit_Values set[14, _idx];
	_entry = ["xCam\xCamSettings", "Edit", "set_14", _idx] call iniDB_write;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	[87,1] spawn xCam_fMessageBox;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);