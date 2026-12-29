//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_data","_dbDel","_isDB","_i","_idx","_entry","_result"];

_string = (lbText[2051, lbCurSel 2051]);_data = "";_dbDel = true;_isDB = false;_i = 0;_idx = "";_entry = "";_result = "";

ctrlshow [2750, true];ctrlenable [2750, true];

["Input_Val"] call xCam_fLoadCtrlSize;

{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, format[" Import new %1",_string]];
ctrlSetText[1504, ""];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504);
[90,3,"Project"] spawn xCam_fMessageBox;

waituntil{(xCam_Button_Action > 0)};
if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	ctrlshow [2750, false];ctrlenable [2750, false];
}
else
{
	xCam_Button_Action = 0;
	{ctrlenable [_x, false]}foreach [1502,1503];
	ctrlSetText[2027, " Please wait ..."];
	_data = (ctrlText 1504);
	if([_data,3] call xCam_fAllowedName) then
	{
		switch (_string) do
		{
			case "Project":	{
									_isDB = "xCam\Library_Pro\_xCamProjects" call iniDB_exists;
									if(_isDB) then
									{
										_entry = [format["xCam\Library_Pro\%1_%2", xCam_World, _data], "Group_0", "count", "STRING"] call iniDB_read;
										if(str(inidb_errno) == "true") then
										{
											if(_data in xCam_All_Projects) then
											{
												hintc format["Project %1_%2.ini already exists",xCam_World,_data];
											}
											else
											{
												_dbDel = ["xCam\Library_Pro\_xCamProjects", xCam_World] call iniDB_deletesection;
												if(_dbDel) then
												{
													xCam_All_Projects pushback _data;
													for "_i" from 0 to ((count xCam_All_Projects) - 1) do
													{
														_idx = (xCam_All_Projects select _i);
														_entry = ["xCam\Library_Pro\_xCamProjects", xCam_World, format["pro_%1",_i], _idx] call iniDB_write;
													};
													[91,2,["Project",format["%1_%2.ini",xCam_World,_data]]] spawn xCam_fMessageBox;
												};
											};
										}
										else
										{
											[89,5,["Project",format["%1_%2.ini",xCam_World,_data]]] spawn xCam_fMessageBox;
											hintc format["Project %1_%2.ini not found",xCam_World,_data];
										};
									}
									else
									{
										hintc "Project registry not found";
									};
								};
			case "Favorite":	{
									_isDB = "xCam\Library_Fav\_xCamFavorites" call iniDB_exists;
									if(_isDB) then
									{
										_entry = [format["xCam\Library_Fav\%1", _data], _data, "idx_0", "STRING"] call iniDB_read;
										if(str(inidb_errno) == "true") then
										{
											if(_data in xCam_All_Favorites) then
											{
												hintc format["Favorite %1.ini already exists",_data];
											}
											else
											{
												_dbDel = ["xCam\Library_Fav\_xCamFavorites", "Favorites"] call iniDB_deletesection;
												if(_dbDel) then
												{
													xCam_All_Favorites pushback _data;
													for "_i" from 0 to ((count xCam_All_Favorites) - 1) do
													{
														_idx = (xCam_All_Favorites select _i);
														_entry = ["xCam\Library_Fav\_xCamFavorites", "Favorites", format["fav_%1",_i], _idx] call iniDB_write;
													};
													[91,2,["Favorite",format["%1.ini",_data]]] spawn xCam_fMessageBox;
												};
											};
										}
										else
										{
											[89,5,["Favorite",format["%1.ini",_data]]] spawn xCam_fMessageBox;
											hintc format["Favorite %1.ini not found",_data];
										};
									}
									else
									{
										hintc "Favorite registry not found";
									};
								};
			case "Prefab":		{
									_isDB = "xCam\Library_Pre\_xCamPrefabs" call iniDB_exists;
									if(_isDB) then
									{
										_entry = [format["xCam\Library_Pre\%1", _data], _data, "obj_0", "STRING"] call iniDB_read;
										if(str(inidb_errno) == "true") then
										{
											if(_data in xCam_All_Prefabs) then
											{
												hintc format["Prefab %1.ini already exists",_data];
											}
											else
											{
												_dbDel = ["xCam\Library_Pre\_xCamPrefabs", "Prefabs"] call iniDB_deletesection;
												if(_dbDel) then
												{
													xCam_All_Prefabs pushback _data;
													for "_i" from 0 to ((count xCam_All_Prefabs) - 1) do
													{
														_idx = (xCam_All_Prefabs select _i);
														_entry = ["xCam\Library_Pre\_xCamPrefabs", "Prefabs", format["pre_%1",_i], _idx] call iniDB_write;
													};
													[91,2,["Prefab",format["%1.ini",_data]]] spawn xCam_fMessageBox;
												};
											};
										}
										else
										{
											[89,5,["Prefab",format["%1.ini",_data]]] spawn xCam_fMessageBox;
											hintc format["Prefab %1.ini not found",_data];
										};
									}
									else
									{
										hintc "Prefab registry not found";
									};	
								};
			case "Colorset":	{
									_idx = [format["xCam\Import\%1", _data], _data, "color", "ARRAY"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										if(_data in xCam_Color_InUse) then
										{
											hintc format["Colorset %1.ini already exists",_data];
										}
										else
										{
											_dbDel = ["xCam\xCamSettings", "Colorsets"] call iniDB_deletesection;
											if(_dbDel) then
											{
												xCam_Color_InUse pushback _data;
												while{_i < count xCam_Color_InUse} do
												{
													_array = (xCam_Color_InUse select _i);
													_entry = ["xCam\xCamSettings", "Colorsets", format["idx_%1",_i], _array] call iniDB_write;
													_i = _i + 1;
												};
												_entry = ["xCam\xCamColor", _data, "color", _idx] call iniDB_write;
												[91,2,["Colorset",format["%1.ini",_data]]] spawn xCam_fMessageBox;
											};
										};
										
									}
									else
									{
										[89,5,["Colorset",format["%1.ini",_data]]] spawn xCam_fMessageBox;
										hintc format["Colorset %1.ini not found",_data];
									};
								};
			Default {};
		};
	}
	else
	{
		[5,1] spawn xCam_fMessageBox;
	};
};

ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];