//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode"];

_mode = _this select 0;

{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetActiveColor ((cXam_Color_Array select 9) select 0)} foreach [1530,1531,1532,1533];

switch (_mode) do
{
	case 0:	{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
				xCam_Preload_Mode = 0;
			};
	case 1:	{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1530) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1531) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
				xCam_Preload_Mode = 1;
			};
	case 2:	{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
				xCam_Search_Mode = 0;
			};
	case 3:	{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1532) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1533) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
				xCam_Search_Mode = 1;
			};
	case 4:	{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
				xCam_Save_Mode = 0;
			};
	case 5:	{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
				xCam_Save_Mode = 1;
			};
	default	{};
};
	
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);