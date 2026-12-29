//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_btn","_xcord","_ycord","_ctrl","_mode","_pos","_obj","_cdata","_pos","_cArray","_valX","_valY","_lData","_sl","_ctrlPosC","_ctrlPosD"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_obj = objNull;_pos = [];_cArray = [];_ctrlPosC = [];_ctrlPosD = [];
_pos = position player;_ycord = _this select 3;_mode = _this select 4;_sl = _this select 5;_cdata = [];_valX = 0;_valY = 0;

_lData =	[
				[1498,1507,1508,1509,1510,1511,1512,1858,1859,2028,2029],[1499,1500,1501,1502,1503,1504,1505,1506,1856,1857,2027,2030,1530,1531,1532,1533,1534,1535],[3500,3501,3502,3503,3504,3505,3506,3507,3508,1894,3509],
				[3550,3551,3552,3553,3554,3555,3556,3557,3558,1895,3559],[4000,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4017,4019,4021,4013,4014,4018,4020,4022,4015,4016],
				[4100,4101,4102,4103,4104,4105,4106,4107,4108,4109,4110,4111,4112,4117,4113,4114,4118,4115,4116],[4200,4201,4202,4203,4204,4205,4206,4207,4208,4209,4210,4211,4212,4213,4214,4215,4216,4217,4218,4219,4220,4221],
				[4300,4301,4302,4303,4304,4305,4306,4307,4308,4309,4310,4311,4312,4313,4314,4315,4316],[4400,4401,4402,4403,4404,4405,4406,4407,4408,4409,4410,4411,4412,4413,4414,4415,4416,4417,4418],[3650,3651,3652,3653,3655,3656,3657,3658,1908]
			];
			
if(_btn == 0) then
{
	if(_mode == 1) then
	{
		if((ctrlText 2027) in [" Create mission file ..."," Create script file ..."," Create terrain builder file ..."," Search library by display name ..."," Search library by class name ..."," Search library by model name ..."," Objects from different projects selected ..."]) then
		{
			_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1530,1531,1532,1533,1534,1535];
		};
		xCam_Ctrl_Array = (_lData select (_sl - 1));
		_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
		{
			_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x));
			_cdata pushback [_x,(_valX - (_pos select 0)),(_valY - (_pos select 1))];
		} 	foreach xCam_Ctrl_Array;
		[_cdata] spawn xCam_fSetposCtrls;
	}
	else
	{
		if(_mode == 2) then
		{
			{_cArray pushback [_x,(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x))]} foreach (_lData select (_sl - 1));
			[_cArray,_sl] call xCam_fSaveCtrlSize;
			xCam_Ctrl_Array = [];
			if((ctrlText 2027) in [" Create mission file ..."," Create script file ..."," Create terrain builder file ..."," Search library by display name ..."," Search library by class name ..."," Search library by model name ..."," Objects from different projects selected ..."]) then
			{
				_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) + 0.05];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) + 0.05];
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
				if(count xCam_Active_Projects > 1) then
				{
					if((ctrlText 2027) in [" Create mission file ..."," Create script file ..."," Create terrain builder file ..."]) then
					{
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetPosition [(_ctrlPosC select 0) + 0.04,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetPosition [(_ctrlPosC select 0) + 0.46,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1530,1531];
						{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1530,1531];
					}
					else
					{
						if((ctrlText 2027) == " Objects from different projects selected ...") then
						{
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetPosition [(_ctrlPosC select 0) + 0.04,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetPosition [(_ctrlPosC select 0) + 0.46,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1534,1535];
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1534,1535];
						}
						else
						{
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetPosition [(_ctrlPosC select 0) + 0.03,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetPosition [(_ctrlPosC select 0) + 0.42,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1532,1533];
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1532,1533];
						};
					};
				}
				else
				{
					if((ctrlText 2027) in [" Search library by display name ..."," Search library by class name ..."," Search library by model name ..."]) then
					{
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetPosition [(_ctrlPosC select 0) + 0.03,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetPosition [(_ctrlPosC select 0) + 0.42,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1532,1533];
						{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1532,1533];
					};
				};
			};
		}
		else
		{
			{_cArray pushback [_x,(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x))]} foreach (_lData select (_sl - 1));
			[_cArray,_sl,0] call xCam_fSaveCtrlSize;
			xCam_Ctrl_Array = [];
		};
	};
}
else
{
	if((_sl > 5) && (_sl < 10)) then
	{
		if(_mode == 1) then
		{
			{_cArray pushback [_x,(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x))]} foreach (_lData select (_sl - 1));
			[_cArray,(_sl - 5)] spawn xCam_fRestoreCtrls;
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);