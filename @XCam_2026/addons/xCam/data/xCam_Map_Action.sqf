//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_pos","_action","_delay","_val","_click"];

_pos = _this select 0;_action = _this select 1;_val = "";_delay = (xCam_Cam_Delay select 0);_click = true;

if(((toArray(lbData[7006, lbCurSel 7006])) select 0) == 91) then
{
	_action = ((call compile (_this select 1)) select 0);
	if(((call compile (_this select 1)) select 3) == 0) then
	{
		if(((call compile (_this select 1)) select 2) == "STRING") then
		{
			_val = lbData[7009, lbCurSel 7009];
		}
		else
		{
			_val = call compile (lbData[7009, lbCurSel 7009]);
		};
	}
	else
	{
		["Input_Val"] call xCam_fLoadCtrlSize;
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030,2750];
		ctrlSetText[2027, " Change MapClickValue"];
		ctrlSetText[1504, format["%1",(lbData[7009, lbCurSel 7009])]];
		ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504);

		waituntil{(xCam_Button_Action > 0)};
		if(xCam_Button_Action == 1) then
		{
			xCam_Button_Action = 0;_click = false;
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030,2750];
		}
		else
		{
			xCam_Button_Action = 0;
			if(((call compile (_this select 1)) select 2) == "STRING") then
			{
				_val = (ctrlText 1504);
			}
			else
			{
				_val = call compile (ctrlText 1504);
			};
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030,2750];
		};
	};
};
if(_click) then
{
	xCam_Cam_Delay set[0,0];
	sleep (_delay * 2);
	call compile _action;
	sleep _delay;
	xCam_Cam_Delay set[0,_delay];
};