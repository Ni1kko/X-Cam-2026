//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

if(!(xCam_Cur_Obj_Group == "")) then
{
	if((!(isNull xCam_Nearest_Object)) && (count xCam_Selected_Objects > 0)) then
	{
		if(!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] in ["<null>","any"])) then
		{
			if(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == xCam_Cur_Pro_Name) then
			{
				if(!(xCam_Nearest_Object in xCam_Selected_Objects)) then
				{
					xCam_Selected_Objects pushback xCam_Nearest_Object;
					xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
					_data = call compile (xCam_Nearest_Object getvariable "xCamObjData");xCam_Nearest_Object setVariable ["xCamOldData",format["%1",_data],false];
					[64,1] spawn xCam_fMessageBox;
				}
				else
				{
					if(!(xCam_Nearest_Object == xCam_Ref_Obj)) then
					{
						xCam_Selected_Objects = xCam_Selected_Objects - [xCam_Nearest_Object];
						xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
						[65,1] spawn xCam_fMessageBox;
					}
					else
					{
						[66,1] spawn xCam_fMessageBox;
					};
				};
			}
			else
			{
				[56,1] spawn xCam_fMessageBox;
			};
		};
	}
	else
	{
		[67,1] spawn xCam_fMessageBox;
	};
}
else
{
	[0,1] spawn xCam_fMessageBox;
};
	
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);