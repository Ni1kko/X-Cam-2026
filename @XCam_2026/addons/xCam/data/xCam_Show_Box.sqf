//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_curObj","_mode","_ctrlPosX","_ctrlPosY","_ctrlPosI"];

_curObj = _this select 0;_mode = _this select 1;
_ctrlPosY = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5016));
_ctrlPosX = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5017));
_ctrlPosI = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5018));
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);

while{((_curObj == xCam_Nearest_Object) && (dialog))} do
{
	if(!(isNull _curObj)) then
	{
		if(((xCam_Mouse_Para select 0) == 0) && (!(xCam_Key_Move))) then
		{
			ctrlSetText[5018, format["%1",xCam_Nearest_Object]];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [(xCam_Screen_Pos select 0)-0.01,(xCam_Screen_Pos select 1)-((_ctrlPosY select 3) / 2)-0.01,(_ctrlPosY select 2),(_ctrlPosY select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5016];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [(xCam_Screen_Pos select 0)-0.03,(xCam_Screen_Pos select 1)-0.01,(_ctrlPosX select 2),(_ctrlPosX select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5017];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [(xCam_Screen_Pos select 0) - 0.006,(xCam_Screen_Pos select 1)-((_ctrlPosI select 3) + 0.002)-0.01,(_ctrlPosI select 2),(_ctrlPosI select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5018];
		}
		else
		{
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5016,5017,5018];
		};
	}
	else
	{
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5016,5017,5018];
	};
	sleep 0.01;
};
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5016,5017,5018];