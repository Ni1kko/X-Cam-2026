//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

switch (lbText [2051, (lbCurSel 2051)]) do
{
	case "EditValues":		{
								xCam_Edit_Values set[0,45];xCam_Edit_Values set[1,5];xCam_Edit_Values set[2,0.5];xCam_Edit_Values set[3,15];xCam_Edit_Values set[4,1];
								sliderSetPosition [2054, (xCam_Edit_Values select 0)];sliderSetPosition [2056, (xCam_Edit_Values select 1)];sliderSetPosition [2058, (xCam_Edit_Values select 2)];sliderSetPosition [2060, (xCam_Edit_Values select 3)];sliderSetPosition [2062, (xCam_Edit_Values select 4)];
							};
	Default {player globalchat "wrong entry"};
};

[] spawn xCam_fLoadSysVal;