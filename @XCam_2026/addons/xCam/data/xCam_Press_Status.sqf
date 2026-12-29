//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_btn","_xcord","_ycord","_mode","_pos","_ctrls","_data","_i","_list","_value","_code"];

_ctrls = [[37,38],[39,40],[28,29],[30,31],[32,33],[34,35],[24,25],[26,27]];_value = 0;_code = "";
_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_ycord = _this select 3;_mode = _this select 4;_data = [];_i = 0;_list = [];
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select _mode) select 1)));
xCam_Status_ID = _mode;

if(!(xCam_Ctrl_Action)) then
{
	xCam_Ctrl_Action = true;
	_data = [_mode] call xCam_fLoadSglStat;

	if(_btn == 0) then
	{
		if((xCam_Hline_Para select 1) == 0) then
		{
			lbclear 1514;
			for "_i" from 0 to ((count _data) - 1) do
			{
				_index = lbAdd [1514, format["%1",((_data select _i) select 1)]];
				lbSetData [1514, _index, ((_data select _i) select 1)];
				lbsetcolor[1514, _index, ((cXam_Color_Array select 7) select 0)];
				if(count (_data select _i) > 5) then 
				{	
					if((((_data select _i) select 4) select 0) < (((_data select _i) select 4) select 1)) then
					{
						lbsetcolor[1514, _index, ((cXam_Color_Array select 9) select 0)];
					}
					else
					{
						lbsetcolor[1514, _index, ((cXam_Color_Array select 8) select 0)];
					};
				};
			};
			lbSetCurSel [1514, ((xCam_Status_Index select _mode) select 0)];
			xCam_Hline_Para set [1,1];xCam_Hline_Para set [2,_mode];
			if(_mode == 5) then
			{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [(_pos select 0),((_x select 0) select 1),((_x select 0) select 2) + (0.05 * SafeZoneW),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Sts_2 + xCam_Ctrl_Pos_Sts_3);
			}
			else
			{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [(_pos select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Sts_2 + xCam_Ctrl_Pos_Sts_3);
			};
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0} foreach xCam_Ctrl_Pos_Sts_2;
			{ctrlshow [(_x select 1), true];ctrlenable [(_x select 1), true]} foreach xCam_Ctrl_Pos_Sts_2;
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [(_pos select 0)-(0.010 * SafeZoneW),(_pos select 1)-(0.152 * SafeZoneH),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)]} foreach [1515,1860];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [(_pos select 0)-(0.010 * SafeZoneW),(_pos select 1)-(0.077 * SafeZoneH),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)]} foreach [1516,1861];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 00} foreach [1515,1516,1860,1861];
			if(count (_data select ((xCam_Status_Index select _mode) select 0)) > 5) then
			{
				if((((_data select ((xCam_Status_Index select _mode) select 0)) select 4) select 0) < (((_data select ((xCam_Status_Index select _mode) select 0)) select 4) select 1)) then
				{
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1517,1518,2019];
					{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [1517,1518,2019];
				}
				else
				{
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1515,1516,1860,1861];
					{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [1515,1516,1860,1861];
				};
			};
			sleep 0.1;
		}
		else
		{
			if(!((xCam_Hline_Para select 2) == _mode)) then
			{
				xCam_Hline_Para set [1,0];
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_Sts_2 + xCam_Ctrl_Pos_Sts_3);
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1515,1516,1517,1518,2019,1860,1861];
				[0,0,0,0,_mode] spawn xCam_fPressStatus;
			}
			else
			{
				xCam_Hline_Para set [1,0];
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_Sts_2 + xCam_Ctrl_Pos_Sts_3);
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1515,1516,1860,1861];
				sleep 0.1;
				{ctrlshow [(_x select 1), false];ctrlenable [(_x select 1), false]} foreach (xCam_Ctrl_Pos_Sts_2 + xCam_Ctrl_Pos_Sts_3);
				{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [1515,1516,1517,1518,2019,1860,1861];
			};
			xCam_Hline_Para set [2,_mode];
		};
	}
	else
	{
		if(count (_data select ((xCam_Status_Index select _mode) select 0)) > 6) then
		{
			_code = (((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 6);
			if((typename _code) == "STRING") then
			{
				call compile _code;
			}
			else
			{
				call _code;
			};
		};
	};
	xCam_Ctrl_Action = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);