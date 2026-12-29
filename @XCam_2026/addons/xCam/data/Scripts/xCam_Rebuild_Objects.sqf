//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_isDB","_isDel","_entry","_file","_action","_i","_scr","_dbDel","_classArray"];

_mode = _this select 0;_entry = [];_i = 0;_action = true;_file = "";_isDB = false;_isDel = false;_scr = "";_dbDel = false;_classArray = [];

ctrlshow [2750, true];ctrlenable [2750, true];
lbclear 5105;_index = lbAdd [5105, ""];lbSetData [5105, _index, ""];lbSetCurSel [5105, 0];
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5103) ctrlSetTooltip "Loads the whole library into the list and deletes unavailable classes";
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5104) ctrlSetTooltip "Unloads the blue marked object class";
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5113) ctrlSetTooltip "Cancel the function and close the dialog";
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5111) ctrlSetTooltip "Rebuilds the current selected object class / rebuilds all blue marked object classes from the list";
{ctrlshow [_x, true]}foreach [5100,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,5111,5112,5113,5114];
{ctrlenable [_x, true]}foreach [5100,5101,5102,5106,5107,5108,5109,5110,5112];
ctrlsettext[5102, " Current selected object classes"];ctrlsettext[5103, "Load whole library"];
ctrlsettext[5104, "Unload"];ctrlsettext[5113, "Close"];ctrlsettext[5111, "Rebuild"];

_scr = [0] spawn xCam_fLoadCurrent;
waituntil {scriptdone _scr};
{ctrlenable [_x, true]}foreach [5103,5104,5105,5111,5113];
xCam_Button_Action = 0;