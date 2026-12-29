//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode"];

_mode = _this select 0;

if(!(xCam_Ctrl_Action)) then
{
	xCam_Ctrl_Action = true;
	switch (_mode) do
	{
		case 1004:	{
						if((xCam_Hline_Para select 0) == 0) then
						{
							xCam_Hline_Para set [0,1];ctrlSetText[3019, "-"];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,1006,2003,2004];
							sleep 0.1;
							{ctrlshow[_x, false]} foreach [1006,1012,2002,2003,2004];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + (0.304 * SafeZoneH),((_x select 0) select 2) + 0.12,((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_L_M1;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + (0.304 * SafeZoneH),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_L_M2 + xCam_Ctrl_Pos_Btn_3);
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3) + (0.304 * SafeZoneH)]} foreach xCam_Ctrl_Pos_Lst_L_U;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.3} foreach (xCam_Ctrl_Pos_Lst_L_M1 + xCam_Ctrl_Pos_Lst_L_M2 + xCam_Ctrl_Pos_Lst_L_U + xCam_Ctrl_Pos_Btn_3);
							sleep 0.3;
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2002) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2002) ctrlCommit 0;
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2000) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2000) ctrlCommit 0;
							ctrlshow[2000, false];ctrlshow[2002, true];
							lbclear 2000;
						}
						else
						{
							xCam_Hline_Para set [0,0];ctrlSetText[3019, "+"];
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2002) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2002) ctrlCommit 0;
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2000) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2000) ctrlCommit 0;
							ctrlshow[2000, true];ctrlshow[2002, false];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) + 0.12,((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_L_M1;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_L_M2 + xCam_Ctrl_Pos_Btn_3);
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_L_U;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.3} foreach (xCam_Ctrl_Pos_Lst_L_M1 + xCam_Ctrl_Pos_Lst_L_M2 + xCam_Ctrl_Pos_Lst_L_U + xCam_Ctrl_Pos_Btn_3);
							sleep 0.3;
							{ctrlshow[_x, true]} foreach [1006,1012,2002,2003,2004];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,1006,2003,2004];
							sleep 0.1;
						};
					};
		Default  	{};
	};
	xCam_Ctrl_Action = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);