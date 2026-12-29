//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_obj","_i"];

_obj = objNull;_i = 0;

if(!(xCam_Searching)) then
{
	xCam_Searching = true;
	switch (xCam_nMode) do
	{
		case 2:	{
					// no function
				};
		case 3:	{
					if(isNull xCam_Mouse_Object) then
					{
						if(!(isNull xCam_Nearest_Object)) then
						{
							if(!(xCam_Nearest_Object == xCam_Unit_Selected)) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_obj = xCam_Nearest_Object;
									if(format["%1",(_obj getvariable "xCamProName")] == xCam_Cur_Pro_Name) then
									{
										_obj setdammage 1;
									}
									else
									{
										[56,1] spawn xCam_fMessageBox;
									};
								};
							};
						};
					};
				};
		Default {};
	};
	xCam_Searching = false;
};