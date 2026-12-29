//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_id"];

_id = _this select 0;

if(!(xCam_Loading)) then
{
	xCam_Loading = true;
	switch (xCam_nMode) do
	{
		case 1:	{
					
				};
		case 2:	{
					
				};
		case 3:	{
					if(_id < 200) then
					{
						switch (_id) do
						{
							case 2:		{xCam_Edit_Values set[9, 0.1]};
							case 3:		{xCam_Edit_Values set[9, 0.2]};
							case 4:		{xCam_Edit_Values set[9, 0.4]};
							case 5:		{xCam_Edit_Values set[9, 0.8]};
							case 6:		{xCam_Edit_Values set[9, 1.5]};
							case 7:		{xCam_Edit_Values set[9, 2.5]};
							case 8:		{xCam_Edit_Values set[9, 4]};
							case 9:		{xCam_Edit_Values set[9, 7]};
							case 10:	{xCam_Edit_Values set[9, 10]};
							case 11:	{xCam_Edit_Values set[9, 15]};
							Default {};
						};
						_entry = ["xCam\xCamSettings", "Edit", "set_9", (xCam_Edit_Values select 9)] call iniDB_write;
						[13,1] spawn xCam_fMessageBox;
					}
					else
					{
						if(xCam_Key_Repeat == 0) then
						{
							if(!(xCam_Mouse_Move)) then
							{
								xCam_Key_Repeat = 1;
								if(xCam_Brush_Typ in [3,5]) then
								{
									if(!((ctrlText 4002) == "Favorites")) then
									{
										switch (_id) do
										{
											case 200:	{
															if((lbsize 4005) > 2) then
															{
																if((lbCurSel 4005) > 1) then {lbSetCurSel [4005, ((lbCurSel 4005) - 1)]} else {lbSetCurSel [4005, ((lbsize 4005) - 1)]};
															};
														};
											case 208:	{
															if((lbsize 4005) > 2) then
															{
																if((lbCurSel 4005) < ((lbsize 4005) - 1)) then {lbSetCurSel [4005, ((lbCurSel 4005) + 1)]} else {lbSetCurSel [4005, 1]};
															};
														};
											Default {};
										};
									}
									else
									{
										switch (_id) do
										{
											case 200:	{
															if((lbsize 2106) > 2) then
															{
																if((lbCurSel 2106) > 1) then {lbSetCurSel [2106, ((lbCurSel 2106) - 1)]} else {lbSetCurSel [2106, ((lbsize 2106) - 1)]};
															};
														};
											case 208:	{
															if((lbsize 2106) > 2) then
															{
																if((lbCurSel 2106) < ((lbsize 2106) - 1)) then {lbSetCurSel [2106, ((lbCurSel 2106) + 1)]} else {lbSetCurSel [2106, 1]};
															};
														};
											Default {};
										};
									};
								}
								else
								{
									if(!(xCam_Unit_Selected == xCam_Logic)) then
									{
										if(_id in [200,208]) then
										{
											if(!(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"])) then
											{
												[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
												sleep 0.1;
											};
										}
										else
										{
											if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
											{
												[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
												sleep 0.1;
											};
										};
									};
									switch (_id) do
									{
										case 200:	{
														if((ctrlenabled 4405) && ((lbsize 4405) > 2)) then
														{
															if((lbCurSel 4405) > 1) then {lbSetCurSel [4405, ((lbCurSel 4405) - 1)]} else {lbSetCurSel [4405, ((lbsize 4405) - 1)]};
														}
														else
														{
															if((ctrlenabled 4005) && (!((ctrlText 4002) == "Favorites"))) then
															{
																if((lbsize 4005) > 1) then {if((lbCurSel 4005) > 1) then {lbSetCurSel [4005, ((lbCurSel 4005) - 1)]} else {lbSetCurSel [4005, ((lbsize 4005) - 1)]}};
															}
															else
															{
																if((ctrlenabled 4205) && ((ctrlText 4202) == "Positions")) then
																{
																	if((lbsize 4205) > 1) then {if((lbCurSel 4205) > 1) then {lbSetCurSel [4205, ((lbCurSel 4205) - 1)]} else {lbSetCurSel [4205, ((lbsize 4205) - 1)]}};
																}
																else
																{
																	if((lbsize 2106) > 1) then {if((lbCurSel 2106) > 1) then {lbSetCurSel [2106, ((lbCurSel 2106) - 1)]} else {lbSetCurSel [2106, ((lbsize 2106) - 1)]}};
																};
															};
														};
													};
										case 208:	{
														if((ctrlenabled 4405) && ((lbsize 4405) > 2)) then
														{
															if((lbCurSel 4405) < ((lbsize 4405) - 1)) then {lbSetCurSel [4405, ((lbCurSel 4405) + 1)]} else {lbSetCurSel [4405, 1]};
														}
														else
														{
															if((ctrlenabled 4005) && (!((ctrlText 4002) == "Favorites"))) then
															{
																if((lbsize 4005) > 1) then {if((lbCurSel 4005) < ((lbsize 4005) - 1)) then {lbSetCurSel [4005, ((lbCurSel 4005) + 1)]} else {lbSetCurSel [4005, 1]}};
															}
															else
															{
																if((ctrlenabled 4205) && ((ctrlText 4202) == "Positions")) then
																{
																	if((lbsize 4205) > 1) then {if((lbCurSel 4205) < ((lbsize 4205) - 1)) then {lbSetCurSel [4205, ((lbCurSel 4205) + 1)]} else {lbSetCurSel [4205, 1]}};
																}
																else
																{
																	if((lbsize 2106) > 1) then {if((lbCurSel 2106) < ((lbsize 2106) - 1)) then {lbSetCurSel [2106, ((lbCurSel 2106) + 1)]} else {lbSetCurSel [2106, 1]}};
																};
															};
														};
													};
										case 203:	{
														if((lbsize 2107) > 1) then {if((lbCurSel 2107) > 1) then {lbSetCurSel [2107, ((lbCurSel 2107) - 1)]} else {lbSetCurSel [2107, ((lbsize 2107) - 1)]}};
													};
										case 205:	{
														if((lbsize 2107) > 1) then {if((lbCurSel 2107) < ((lbsize 2107) - 1)) then {lbSetCurSel [2107, ((lbCurSel 2107) + 1)]} else {lbSetCurSel [2107, 1]}};
													};
										Default {};
									};
								};
							};
						};
					};
				};
		case 4:	{
					
				};
		Default {};
	};
	sleep 0.1;
	xCam_Loading = false;
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);