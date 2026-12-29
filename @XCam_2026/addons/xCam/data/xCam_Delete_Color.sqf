//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_i","_action","_entry","_array","_c","_dbDel"];

_string = "";_i = 0;_c = 0;_action = true;_entry = [];_array = [];_dbDel = false;

ctrlshow [2750, true];ctrlenable [2750, true];

{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Delete current colorset?"];
ctrlSetText[1504, xCam_Color_Active];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504);

while{_action} do
{
	if(xCam_Button_Action > 0) then
	{
		if(xCam_Button_Action == 1) then
		{
			xCam_Button_Action = 0;_action = false;
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		}
		else
		{
			{ctrlenable [_x, false]}foreach [1502,1503];
			_string = (ctrlText 1504);
			if(!(_string in xCam_Color_InUse)) then
			{
				xCam_Button_Action = 0;
				[2,1] spawn xCam_fMessageBox;
			}
			else
			{
				xCam_Color_InUse = xCam_Color_InUse - [_string];
				_dbDel = ["xCam\xCamSettings", "Colorsets"] call iniDB_deletesection;
				if(_dbDel) then
				{
					while{_c < count xCam_Color_InUse} do
					{
						_array = (xCam_Color_InUse select _c);
						ctrlSetText[1504, str(_array)];
						sleep 0.01;
						_entry = ["xCam\xCamSettings", "Colorsets", format["idx_%1",_c], _array] call iniDB_write;
						_c = _c + 1;
					};
				};
				_dbDel = ["xCam\xCamColor", _string] call iniDB_deletesection;
				if(_dbDel) then
				{
					if(ctrlVisible 3505) then
					{
						lbclear 3505;_index = lbAdd [3505, ""];lbSetData [3505, _index, ""];xCam_Load_ID = 6;_c = 0;
						while{_c < count xCam_Color_InUse} do
						{
							_index = lbAdd [3505, (xCam_Color_InUse select _c)];lbSetData [3505, _index, (xCam_Color_InUse select _c)];
							lbSetTooltip [3505, _index, (xCam_Color_InUse select _c)];
							_c = _c + 1;
						};
						lbSetCurSel [3505, 1];
					};
				};
				xCam_Button_Action = 0;_action = false;
				{ctrlenable [_x, true]} foreach [1512,1513,1504];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				[] execVM "\xCam\xCam\data\xCam_Load_Color.sqf";
			};
		};
	}
	else
	{
		sleep 0.1;
	};
};
ctrlshow [2750, false];ctrlenable [2750, false];