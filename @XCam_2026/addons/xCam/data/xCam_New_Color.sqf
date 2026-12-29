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
ctrlSetText[2027, " Save color settings ..."];
ctrlSetText[1504, "Please enter a valid name"];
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
			_string = (ctrlText 1504);
			if(_string in xCam_Color_InUse) then
			{
				xCam_Button_Action = 0;
				[4,1] spawn xCam_fMessageBox;
			}
			else
			{
				if([_string] call xCam_fCheckString) then
				{
					{ctrlenable [_x, false]} foreach [1512,1513,1504];
					ctrlSetText[2027, "Saving ..."];
					while{_i < count cXam_Color_Array} do
					{
						_array pushback ((cXam_Color_Array select _i) select 0);
						ctrlSetText[1504, str((cXam_Color_Array select _i) select 0)];
						sleep 0.01;
						_i = _i + 1;
					};
					_entry = ["xCam\xCamColor", _string, "color", _array] call iniDB_write;
					xCam_Color_InUse pushback _string;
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
					sleep 0.3;
					xCam_Button_Action = 0;_action = false;
					{ctrlenable [_x, true]} foreach [1512,1513,1504];
					{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				}
				else
				{
					xCam_Button_Action = 0;
					[5,1] spawn xCam_fMessageBox;
				};
			};
		};
	}
	else
	{
		sleep 0.1;
	};
};
ctrlshow [2750, false];ctrlenable [2750, false];