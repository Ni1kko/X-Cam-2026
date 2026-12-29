//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_btn","_xcord","_ycord","_ctrl","_mode","_type","_pos","_obj","_cdata","_pos","_list","_lData","_valX","_valY","_rB"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_obj = objNull;_pos = [];_rB = 0;
_pos = position player;_ycord = _this select 3;_mode = _this select 4;_type = _this select 5;_list = _this select 6;_cdata = [];
_lData =	[
				[[4000,4001,4002,4006,4010,4005,4007,4015],[4000,4001,4005,4007,4016]],[[4100,4101,4102,4106,4110,4105,4107,4115],[4100,4101,4105,4107,4116]],
				[[4200,4201,4202,4206,4210,4205,4207,4217,4215],[4200,4201,4205,4207,4217,4216]],[[4300,4301,4302,4306,4310,4305,4307,4315],[4300,4301,4305,4307,4316]],
				[[4400,4401,4402,4406,4410,4405,4407,4415],[4400,4401,4405,4407,4416]]
			];

if(_btn == 0) then
{
	if(_mode == 1) then
	{
		_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
		switch (_type) do
		{
			case 1:	{
						xCam_Ctrl_Array = ((_lData select _list) select 0);_rB = (xCam_Ctrl_Array select ((count xCam_Ctrl_Array) - 1));
						_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _rB));((uiNamespace getVariable "xCam_Ctrls") displayCtrl _rB) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2) - (0.012 * safezoneW),(_pos select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _rB) ctrlCommit 0;
						{
							_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x));
							_cdata pushback [_x,(_valX - (_pos select 0)),(_pos select 2),(_pos select 0),(_pos select 1),(_pos select 3)];
						} 	foreach xCam_Ctrl_Array;
						[_cdata,_list] spawn xCam_fResizeListX;
					};
			case 2:	{
						xCam_Ctrl_Array = ((_lData select _list) select 1);_rB = (xCam_Ctrl_Array select ((count xCam_Ctrl_Array) - 1));
						_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _rB));((uiNamespace getVariable "xCam_Ctrls") displayCtrl _rB) ctrlSetPosition [(_pos select 0),(_pos select 1),(_pos select 2),(_pos select 3) - (0.018 * safezoneH)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _rB) ctrlCommit 0;
						{
							_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x));
							_cdata pushback [_x,(_valY - (_pos select 1)),(_pos select 2),(_pos select 0),(_pos select 1),(_pos select 3)];
						} 	foreach xCam_Ctrl_Array;
						[_cdata,_list] spawn xCam_fResizeListY;
					};
			case 3:	{};
			Default {};
		};
	}
	else
	{
		xCam_Ctrl_Array = [];
	};
}
else
{
	
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);