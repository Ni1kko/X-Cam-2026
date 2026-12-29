//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_btn","_xcord","_ycord","_ctrl","_mode","_type","_pos","_obj","_cdata","_pos","_list","_lData","_valX","_valY"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_obj = objNull;_pos = [];
_pos = position player;_ycord = _this select 3;_mode = _this select 4;_type = _this select 5;_list = _this select 6;_cdata = [];
_lData = [[[3500,3501,3502,3503,3505,3506,3507,3508,3509,1894],[3500,3501,3503,3505,3507,3509,1894]],[[3550,3551,3552,3553,3555,3556,3557,3558,3559,1895],[3550,3551,3553,3555,3557,3559,1895]]];

if(_btn == 0) then
{
	if(_mode == 1) then
	{
		_valX = (xCam_Cam_Para select 3);_valY = (xCam_Cam_Para select 4);
		switch (_type) do
		{
			case 1:	{
						xCam_Ctrl_Array = ((_lData select _list) select 0);
						{
							_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x));
							_cdata pushback [_x,(_valX - (_pos select 0)),(_pos select 2),(_pos select 0),(_pos select 1),(_pos select 3)];
						} 	foreach xCam_Ctrl_Array;
						[_cdata,_list] spawn xCam_fResizeCtrlsX;
					};
			case 2:	{
						xCam_Ctrl_Array = ((_lData select _list) select 1);
						{
							_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x));
							_cdata pushback [_x,(_valY - (_pos select 1)),(_pos select 2),(_pos select 0),(_pos select 1),(_pos select 3)];
						} 	foreach xCam_Ctrl_Array;
						[_cdata,_list] spawn xCam_fResizeCtrlsY;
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