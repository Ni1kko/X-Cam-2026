//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_enter","_mode"];

_enter = _this select 0;_ctrl = _this select 1;_mode = _this select 2;

switch (_mode) do
{
	case 1:	{
				if(_enter == 1) then
				{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 12) select 0);
				}
				else
				{
					if(_ctrl == 1811) then
					{
						if((xCam_Working_Height select 0) <= 0) then
						{
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 11) select 0);
						}
						else
						{
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 33) select 0);
						};
					}
					else
					{
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 11) select 0);
					};
				};
			};
	case 2:	{
				if(_enter == 1) then
				{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 15) select 0);
				}
				else
				{
					if(_ctrl in [1862,1863,1864,1865,1866,1867,1868,1869,1870,1871,1872,1873,1874,1875,1876,1877,1878,1879,1880,1881,1882,1883,1884,1885]) then
					{
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor [0,0,0,0];
					}
					else
					{
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 14) select 0);
					};
				};
			};
	case 3:	{
				if(_enter == 1) then
				{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 17) select 0);
				}
				else
				{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl _ctrl) ctrlSetBackgroundColor ((cXam_Color_Array select 16) select 0);
				};
			};
	Default {};
};