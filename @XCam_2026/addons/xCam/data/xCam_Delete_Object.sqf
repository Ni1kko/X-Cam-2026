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
					if(count xCam_Selected_Objects > 0) then
					{
					
					}
					else
					{
						if(isNull xCam_Mouse_Object) then
						{
							if((lbCurSel 2007) > 0) then
							{
								_obj = xCam_Unit_Selected;_i = (lbCurSel 2007);
								if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
								lbSetCurSel [2007, (_i - 1)];
								lbDelete [2007, _i];
								xCam_Veh_Array = xCam_Veh_Array - [_obj];
								sleep 0.1;
								deletevehicle _obj;
								if((lbCurSel 2007) == 0) then {xCam_Temp_Created = objNull};
							};
						};
					};
				};
		case 3:	{
					if(count xCam_Selected_Objects > 0) then
					{
						
					}
					else
					{
						if(isNull xCam_Mouse_Object) then
						{
							if((lbCurSel 2107) > 0) then
							{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									_obj = xCam_Unit_Selected;_i = (lbCurSel 2107);
									if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
									lbSetCurSel [2107, (_i - 1)];
									lbDelete [2107, _i];
									call compile format["%1 = %1 - [_obj]",xCam_Cur_Obj_Group];
									sleep 0.1;
									deletevehicle _obj;
									if((lbCurSel 2107) == 0) then {xCam_Temp_Created = objNull};
								};
							}
							else
							{
								if(!(isNull xCam_Nearest_Object)) then
								{
									if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_obj = xCam_Nearest_Object;
										if(format["%1",(_obj getvariable "xCamProName")] == xCam_Cur_Pro_Name) then
										{
											_i = ((call compile xCam_Cur_Obj_Group) find _obj);
											if(_i >= 0) then
											{
												if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
												lbDelete [2107, (_i + 1)];lbSetCurSel [2107, 0];
												call compile format["%1 = %1 - [_obj]",xCam_Cur_Obj_Group];
												sleep 0.1;
												deletevehicle _obj;xCam_Temp_Created = objNull;
											}
											else
											{
												[55,1] spawn xCam_fMessageBox;
											};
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
				};
		Default {};
	};
	xCam_Searching = false;
};