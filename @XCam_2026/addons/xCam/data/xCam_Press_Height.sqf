//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_btn","_xcord","_ycord","_mode"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_ycord = _this select 3;_mode = _this select 4;

switch (_mode) do
{
	case 0:	{
				if((xCam_Working_Height select 2) == 0) then
				{
					ctrlsettext[601, "AS"];xCam_Working_Height set[2, 1];
				}
				else
				{
					ctrlsettext[601, "AT"];xCam_Working_Height set[2, 0];
				};
			};
	case 1:	{
				if((xCam_Working_Height select 3) == 0) then
				{
					ctrlsettext[602, "1"];xCam_Working_Height set[3, 1];sliderSetspeed [600, 0.1, 0.001];
				}
				else
				{
					ctrlsettext[602, "10"];xCam_Working_Height set[3, 0];sliderSetspeed [600, 0.1, 0.01];
				};
			};
	case 2:	{
				if(!(xCam_Unit_Selected == xCam_Logic)) then
				{
					xCam_Working_Height set[0,((getPosATL xCam_Unit_Selected) select 2)];
					if((xCam_Working_Height select 0) <= 0) then
					{
						xCam_Working_Height set[1,0];
					}
					else
					{
						xCam_Working_Height set[1,((ATLtoASL (getPosATL xCam_Unit_Selected)) select 2)];
					};
					sliderSetPosition [600, ((100 - (xCam_Working_Height select 0)) / 10)];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1811) ctrlSetBackgroundColor ((cXam_Color_Array select 33) select 0);
				};
			};
	case 3:	{
				if(_btn == 1) then
				{
					xCam_Working_Height set[0,0];xCam_Working_Height set[1,0];sliderSetPosition [600, 100];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1811) ctrlSetBackgroundColor ((cXam_Color_Array select 11) select 0);
				};
			};
	default	{};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);