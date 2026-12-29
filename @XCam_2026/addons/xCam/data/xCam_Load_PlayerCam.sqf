//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_unit"];

_unit = objNull;

if(xCam_nMode == 3) then
{
	if((lbCurSel 5029) > 0) then
	{
		_unit = (xCam_Player_Array select ((lbCurSel 5029) - 1));
		if(xCam_Unit_Selected == xCam_Logic) then
		{
			xCam_Logic setposATL (position _unit);
		}
		else
		{
			[30,1] spawn xCam_fMessageBox;
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	