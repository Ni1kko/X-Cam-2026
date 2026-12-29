//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
	
onEachFrame
{
	if((dialog) && (xCam_Plist_ID == (lbCurSel 5029))) then
	{
		xCam_p = ((call compile xCam_Plist_Str) select 1);
		xCam_Cam camSetTarget ((call compile xCam_Plist_Str) select 0);
		xCam_Cam camsetpos xCam_p;
		xCam_Cam camCommit 0;
	};
};