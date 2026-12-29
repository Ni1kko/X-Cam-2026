//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

if((lbCurSel 2000) > 0) then
{
	if(xCam_Camera_Mode == 0) then
	{
		xCam_Camera_Mode = 1;
		xCam_Cam cameraEffect ["Terminate", "BACK"];
		xCam_Cam camCommit 0;
		if(!((vehicle xCam_Unit_Selected) == xCam_Unit_Selected)) then
		{
			(vehicle xCam_Unit_Selected) switchCamera "Gunner";
		}
		else
		{
			xCam_Unit_Selected switchCamera "Internal";
		};
	}
	else
	{
		xCam_Camera_Mode = 0;
		xCam_Cam cameraEffect ["internal","back"];
		xCam_Cam camCommit 0;
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);