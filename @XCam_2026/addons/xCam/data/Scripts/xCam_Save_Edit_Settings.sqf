//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_action","_entry","_array","_idx"];

_i = 0;_action = true;_entry = [];_idx = 0;

_array =	[
				(xCam_Edit_Values select 0),(xCam_Edit_Values select 1),(xCam_Edit_Values select 2),
				(xCam_Edit_Values select 3),(xCam_Edit_Values select 4),(xCam_Edit_Values select 5),
				(xCam_Edit_Values select 6),(xCam_Edit_Values select 7),(xCam_Edit_Values select 8),
				(xCam_Edit_Values select 9),(xCam_Edit_Values select 10),(xCam_Edit_Values select 11),
				(xCam_Edit_Values select 12),(xCam_Edit_Values select 13),(xCam_Edit_Values select 14),
				(xCam_Edit_Values select 15),(xCam_Edit_Values select 16),(xCam_Edit_Values select 17),
				(xCam_Edit_Values select 18),(xCam_Edit_Values select 19),(xCam_Edit_Values select 20)
			];

ctrlshow [2750, true];ctrlenable [2750, true];

{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Saving changes ..."];

{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];

for "_i" from 0 to ((count _array) - 1) do
{
	_idx = (_array select _i);
	_entry = ["xCam\xCamSettings", "Edit", format["set_%1",_i], _idx] call iniDB_write;
	ctrlSetText[1504, format["set_%1 = %2",_i,_idx]];
	sleep 0.01;
};

ctrlshow [2750, false];ctrlenable [2750, false];
sleep 0.3;
{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);