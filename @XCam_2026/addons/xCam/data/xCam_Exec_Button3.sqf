//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_btn","_i"];

_mode = _this select 0;_btn = _this select 1;_i = 0;

if((typeName ((xCam_Button_Array3 select _mode) select 8)) == "STRING") then {if(!(((xCam_Button_Array3 select _mode) select 8) == "")) then {ctrlSetText	[1017,((xCam_Button_Array3 select _mode) select 8)]}};

if(_btn == 0) then
{
	if(count ((xCam_Button_Array3 select _mode) select 1) > 1) then
	{
		_i = ((xCam_Button_Array3 select _mode) select 1) find (ctrlText (((xCam_Button_Array3 select _mode) select 0) select 1));
		if(_i >= 0) then
		{
			if(_i < ((count ((xCam_Button_Array3 select _mode) select 1)) - 1)) then
			{
				ctrlSetText	[(((xCam_Button_Array3 select _mode) select 0) select 1),(((xCam_Button_Array3 select _mode) select 1) select (_i + 1))];
				if(count ((xCam_Button_Array3 select _mode) select 2) > 0) then {call (((xCam_Button_Array3 select _mode) select 2) select (_i + 1))};
				if(count ((xCam_Button_Array3 select _mode) select 3) > 1) then
				{
					call (((xCam_Button_Array3 select _mode) select 3) select (_i + 1));
				}
				else
				{
					call (((xCam_Button_Array3 select _mode) select 3) select 0);
				};
			}
			else
			{
				ctrlSetText	[(((xCam_Button_Array3 select _mode) select 0) select 1),(((xCam_Button_Array3 select _mode) select 1) select 0)];
				if(count ((xCam_Button_Array3 select _mode) select 2) > 0) then {call (((xCam_Button_Array3 select _mode) select 2) select 0)};
				if(count ((xCam_Button_Array3 select _mode) select 3) > 0) then {call (((xCam_Button_Array3 select _mode) select 3) select 0)};
			};
		};
	}
	else
	{
		if(count ((xCam_Button_Array3 select _mode) select 2) > 0) then {call (((xCam_Button_Array3 select _mode) select 2) select 0)};
		if(count ((xCam_Button_Array3 select _mode) select 7) > 1) then
		{
			[((xCam_Button_Array3 select _mode) select 3),((xCam_Button_Array3 select _mode) select 7),(((xCam_Button_Array3 select _mode) select 0) select 0)] execVM "\xCam\xCam\data\xCam_Input_Value.sqf";
		}
		else
		{
			if((typeName ((xCam_Button_Array3 select _mode) select 8)) == "STRING") then
			{
				if(count ((xCam_Button_Array3 select _mode) select 3) > 0) then {call (((xCam_Button_Array3 select _mode) select 3) select 0)};
			}
			else
			{
				if(count ((xCam_Button_Array3 select _mode) select 8) > 1) then
				{
					[((xCam_Button_Array3 select _mode) select 3),((xCam_Button_Array3 select _mode) select 8),(((xCam_Button_Array3 select _mode) select 0) select 0)] execVM "\xCam\xCam\data\xCam_List_Value.sqf";
				}
				else
				{
					if(count ((xCam_Button_Array3 select _mode) select 3) > 0) then {call (((xCam_Button_Array3 select _mode) select 3) select 0)};
				};
			};
		};
	};
}
else
{
	if(count ((xCam_Button_Array3 select _mode) select 4) > 0) then {call (((xCam_Button_Array3 select _mode) select 4) select 0)};
	if(count ((xCam_Button_Array3 select _mode) select 5) > 0) then {call (((xCam_Button_Array3 select _mode) select 5) select 0)};
};
if(xCam_Data_Type == 0) then
{
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [2040,2041];{ctrlshow [_x, true]}foreach [2003,2004];
}
else
{
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [2040,2041];{ctrlshow [_x, false]}foreach [2003,2004];
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);