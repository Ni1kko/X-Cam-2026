//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrls","_i","_data","_index"];

_i = (lbCurSel 1514);_ctrls = [37,39,28,30,32,34,24,26];_data = [];_index = 0;
(xCam_Status_Index select xCam_Status_ID) set[0, _i];
ctrlSetText[(_ctrls select xCam_Status_ID), (((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 2)];
if(count ((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) > 5) then
{
	if(((((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 4) select 0) < ((((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 4) select 1)) then
	{
		lbclear 1518;_i = 0;
		_data = (((xCam_Status_Data select xCam_Status_ID) select ((xCam_Status_Index select xCam_Status_ID) select 0)) select 4);
		_index = lbAdd [1518, ""];
		lbSetData [1518, _index, ""];
		for "_i" from 0 to ((count _data) - 1) do
		{
			_index = lbAdd [1518, format["%1",(_data select _i)]];
			lbSetData [1518, _index, format["%1",(_data select _i)]];
			lbsetcolor[1518, _index, ((cXam_Color_Array select 7) select 0)];
		};
		lbSetCurSel [1518, ((xCam_Status_Index select xCam_Status_ID) select 1)];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1515,1516,1860,1861];
		{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [1515,1516,1860,1861];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1517,1518,2019];
		{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [1517,1518,2019];
	}
	else
	{
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1517,1518,2019];
		{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [1517,1518,2019];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1515,1516,1860,1861];
		{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [1515,1516,1860,1861];
	};
}
else
{
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1515,1516,1517,1518,2019,1860,1861];
	sleep 0.1;
	{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [1515,1516,1517,1518,2019,1860,1861];
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);