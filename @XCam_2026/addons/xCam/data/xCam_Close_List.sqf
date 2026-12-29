//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_pos","_iPos"];

xCam_Ctrl_Action = true;
_pos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 3559));_iPos = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 3550));
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 3559) ctrlSetPosition [(_iPos select 0) + (_iPos select 2),(_pos select 1),(_pos select 2),(_pos select 3)];
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [3559];
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3550,3551,3552,3553,3555,3556,3557,3558,3559,1895];
sleep 0.2;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,3559,1895];
xCam_Ctrl_Action = false;xCam_Load_ID = 0;