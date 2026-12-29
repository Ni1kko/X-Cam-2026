//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_obj","_entry","_temp","_data","_string","_index","_isDB","_action","_c","_i","_isA","_BB_Values","_dbDel"];

_ctrl = _this select 0;_obj = objNull;_temp = objNull;_string = "";_index = 0;_entry = "";_data = [];_isDB = false;_dbDel = false;_action = true;_c = 0;_i = 0;_isA = false;_BB_Values = [];

switch (_ctrl) do
{
	case 3505:	{
					if((lbsize 3505) > 0) then 
					{
						if(!((lbText[3505, lbCurSel 3505]) in xCam_Multi_List_E)) then
						{
							xCam_Multi_List_E set[(count xCam_Multi_List_E), (lbText[3505, lbCurSel 3505])];
							xCam_Multi_List_V set[(count xCam_Multi_List_V), 0];
							_index = lbAdd [2051, (lbText[3505, lbCurSel 3505])];
							lbSetData [2051, _index, (lbText[3505, lbCurSel 3505])];
							lbSetPicture [2051, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];
							lbSetPictureColor [2051, _index, ((cXam_Color_Array select 36) select 0)];
							lbsetcolor[2051, _index, ((cXam_Color_Array select 7) select 0)];
						}
						else
						{
							if(!((lbText[3505, lbCurSel 3505]) == "#Default")) then
							{
								_i = (xCam_Multi_List_E find (lbText[3505, lbCurSel 3505]));
								xCam_Multi_List_E = xCam_Multi_List_E - [(lbText[3505, lbCurSel 3505])];
								xCam_Multi_List_V set[_i, 10];
								xCam_Multi_List_V = xCam_Multi_List_V - [10];
								
								while{_c < (lbsize 2051)} do
								{
									if((lbText[3505, lbCurSel 3505]) == (lbText[2051, _c])) then
									{
										lbDelete [2051, _c];_c = (lbsize 2051);
									};
									_c = _c + 1;
								};
							};
						};
					};
					_dbDel = ["xCam\xCamSettings", "Surface"] call iniDB_deletesection;_c = 1;
					if(_dbDel) then
					{
						while{_c < (lbsize 2051)} do
						{
							_data = (lbText[2051, _c]);
							_entry = ["xCam\xCamSettings", "Surface", format["set_%1",_c], _data] call iniDB_write;
							_c = _c + 1;
						};
					};
				};
	case 5031:	{
					if((lbsize 5031) > 0) then 
					{
						if(xCam_Brush_Typ == 3) then
						{
							if((lbCurSel 5031) > 0) then
							{
								if((xCam_Multi_List_V select (lbCurSel 5031)) == 0) then 
								{
									if((lbText[5031, lbCurSel 5031]) == "NoOtherObjects") then
									{
										xCam_Multi_List_V set[(lbCurSel 5031), 5];
									}
									else
									{
										if((lbText[5031, lbCurSel 5031]) == "NotOnWater") then
										{
											xCam_Multi_List_V set[(lbCurSel 5031), 0.1];
										}
										else
										{
											xCam_Multi_List_V set[(lbCurSel 5031), 1];
										};
									};
								} 
								else 
								{
									xCam_Multi_List_V set[(lbCurSel 5031), 0];
									//if((lbText[5031, lbCurSel 5031]) == "NoOtherObjects") then {ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 2)]]};
								};
							};
							ctrlsettext[5033, format["%1",(xCam_Multi_List_V select (lbCurSel 5031))]];
						};
					};
				};
	case 4005:	{
					if((ctrlText 4002) == "Favorites") then
					{
						xCam_Cur_Favorite = [];
						if((lbCurSel 4005) > 1) then
						{
							_string = (lbData[4005, lbCurSel 4005]);
							lbclear 4005;ctrlSetText[4002, _string];
							_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];lbSetCurSel [4005, 0];
							sleep 0.2;
							_isDB = format["xCam\Library_Fav\%1",_string] call iniDB_exists;
							if(_isDB) then
							{
								while{_action} do
								{
									_entry = [format["xCam\Library_Fav\%1",_string], format["%1",_string], format["idx_%1",_c], "STRING"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										_data = (call compile _entry);
										xCam_Cur_Favorite pushback (_data select 0);
										_index = lbAdd [4005, (_data select 0)];lbSetData [4005, _index, _entry];
										lbSetPicture [4005, _index, (_data select 1)];
										lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
										lbSetTooltip [4005, _index, (_data select 0)];
										_BB_Values = [(_data select 0),0] call xCam_fLoadBBValue;
										if(count _BB_Values > 0) then {lbsetcolor[4005, _index, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)]};
										_c = _c + 1;
									}
									else
									{
										_action = false;
									};
								};
								sleep 0.1;
								if((lbsize 4005) > 0) then {lbSetCurSel [4005, 0]};
							}
							else
							{
								[16,1,format["xCam\Library_Fav_Obj\%1",_string]] spawn xCam_fMessageBox;
							};
						}
						else
						{
							if((lbCurSel 4005) == 1) then
							{
								if(xCam_Cur_Obj_Group == "") then
								{
									[0,1] spawn xCam_fMessageBox;
								}
								else
								{
									lbclear 4005;ctrlSetText[4002, "Default"];
									_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];lbSetCurSel [4005, 0];
									sleep 0.2;
									for "_c" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
									{
										_entry = ((call compile xCam_Cur_Obj_Group) select _c);
										if(!((typeof _entry) in xCam_Cur_Favorite)) then
										{
											xCam_Cur_Favorite pushback (typeof _entry);
											_data = [(typeof _entry),(_entry getvariable "xCamPicData"),(_entry getvariable "xCamModData")];
											_index = lbAdd [4005, (typeof _entry)];lbSetData [4005, _index, format["%1",_data]];
											lbSetPicture [4005, _index, (_entry getvariable "xCamPicData")];
											lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
											lbSetTooltip [4005, _index, (typeof _entry)];
										};
									};
									while{_i < count xCam_Temp_Favorite} do
									{
										_entry = ((xCam_Temp_Favorite select _i) select 0);
										if(!(_entry in xCam_Cur_Favorite)) then
										{
											xCam_Cur_Favorite pushback _entry;
											_data = [_entry,((xCam_Temp_Favorite select _i) select 1),((xCam_Temp_Favorite select _i) select 2)];
											_index = lbAdd [4005, _entry];lbSetData [4005, _index, format["%1",_data]];
											lbSetPicture [4005, _index, ((xCam_Temp_Favorite select _i) select 1)];
											lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
											lbSetTooltip [4005, _index, _entry];
										};
										_i = _i + 1;
									};
									if((lbsize 4005) > 0) then {lbSetCurSel [4005, 0]};
								};
							};
						};
					}
					else
					{
						if((lbCurSel 4005) == 0) then
						{
							lbclear 4005;ctrlSetText[4002, "Favorites"];xCam_Cur_Favorite = [];xCam_Multi_Objects = [];
							_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
							_isDB = "xCam\Library_Fav\_xCamFavorites" call iniDB_exists;
							if(_isDB) then
							{
								while{_action} do
								{
									_entry = ["xCam\Library_Fav\_xCamFavorites", "Favorites", format["fav_%1",_c], "STRING"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										_index = lbAdd [4005, _entry];lbSetData [4005, _index, _entry];
										lbSetPicture [4005, _index, "\a3\ui_f\data\map\markers\nato\o_unknown.paa"];
										lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
										lbSetTooltip [4005, _index, _entry];
										_c = _c + 1;
									}
									else
									{
										_action = false;
									};
									if((lbsize 4005) > 0) then {lbSetCurSel [4005, 0]};
								};
							}
							else
							{
								[17,1,"xCam\Library_Fav\_xCamFavorites.ini"] spawn xCam_fMessageBox;
							};
						};
					};
				};
	case 4105:	{
					if(xCam_Cur_Obj_Group == "") then
					{
						[0,1] spawn xCam_fMessageBox;
					}
					else
					{
						if(count xCam_PreSelected_Objects == 0) then
						{
							if(!(xCam_Prefab_Objects)) then
							{
								if((ctrlText 4102) == "Prefabs") then
								{
									if((count xCam_Selected_Objects == 0) && (xCam_Unit_Selected == xCam_Logic)) then
									{
										if((lbCurSel 4105) > 0) then
										{
											if(!(xCam_Cur_Obj_Group == "")) then
											{
												_string = (lbText[4105, lbCurSel 4105]);
												_isDB = format["xCam\Library_Pre\%1",_string] call iniDB_exists;
												if(_isDB) then
												{
													[_string,0] spawn xCam_fInsertPrefab;
												};
											}
											else
											{
												[0,1] spawn xCam_fMessageBox;
											};
										};
									}
									else
									{
										[30,1] spawn xCam_fMessageBox;
									};
								}
								else
								{
									if((lbCurSel 4105) == 0) then
									{
										if((ctrlText 4102) in ["Object groups","Prefabs","Filter types"]) then
										{
											lbclear 4105;ctrlSetText[4102, "Prefabs"];
											xCam_All_Prefabs = call xCam_fListPrefabs;
											if(count xCam_Filter_Arrays > 0) then
											{
												while{_c < count xCam_Filter_Arrays} do
												{
													call compile format["%1 = nil",(xCam_Filter_Arrays select _c)];
													_c = _c + 1;
												};
												xCam_Filter_Arrays = [];
											};
										}
										else
										{
											ctrlSetText[4102, "Filter types"];
											lbclear 4105;
											if((lbsize 4105) == 0) then {_index = lbAdd [4105, ""];lbSetData [4105, _index, ""]};
											_index = lbAdd [4105, "Object type"];lbSetData [4105, _index, "Object type"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Filters the objects of the selection by type"];
											_index = lbAdd [4105, "Object orientation"];lbSetData [4105, _index, "Object orientation"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Filters the objects of the selection by orientation"];
											_index = lbAdd [4105, "Object position"];lbSetData [4105, _index, "Object position"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Filters the objects of the selection by position"];
											_index = lbAdd [4105, "Object height"];lbSetData [4105, _index, "Object height"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Filters the objects of the selection by height"];
											_index = lbAdd [4105, "Object height ASL"];lbSetData [4105, _index, "Object height"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Filters the objects of the selection by height"];
											_index = lbAdd [4105, "Object bounding box Z"];lbSetData [4105, _index, "Object bounding box Z"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Filters the objects of the selection by the bounding box height"];
											_index = lbAdd [4105, "Random grouping"];lbSetData [4105, _index, "Random grouping"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Makes random object groups. Use mouse wheel to set the number of groups"];
											_index = lbAdd [4105, "Set random scaling"];lbSetData [4105, _index, "Set random scaling"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Allows you to set a min/max scaling value for all objects of the selection"];
											_index = lbAdd [4105, "Set random pitchbank"];lbSetData [4105, _index, "Set random pitchbank"];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, "Allows you to set a min/max pitchbank value for all objects of the selection"];
											lbSetCurSel [4105, 0];
										};
									}
									else
									{
										if((ctrlText 4102) == "Object groups") then
										{
											//disabled;
										}
										else
										{
											if(count xCam_Selected_Objects > 1) then
											{
												if((lbText[4105, lbCurSel 4105]) == "Set random scaling") then
												{
													[] execVM "\xCam\xCam\data\Scripts\xCam_Set_Scaling.sqf";
												}
												else
												{
													if((lbText[4105, lbCurSel 4105]) == "Set random pitchbank") then
													{
														[] execVM "\xCam\xCam\data\Scripts\xCam_Set_PitchBank.sqf";
													}
													else
													{
														if((ctrlText 4102) == "Filter types") then
														{
															_data = [(lbCurSel 4105),(lbText[4105, lbCurSel 4105])];
															ctrlenable [4105, false];
															sleep 0.1;
															_data call xCam_fFilterObjects;
															lbSetCurSel [4105, 0];
															sleep 0.1;
															ctrlenable [4105, true];
														};
													};
												};
											}
											else
											{
												[49,1] spawn xCam_fMessageBox;
											};
										};
									};
								};
							}
							else
							{
								[29,1] spawn xCam_fMessageBox;
							};
						}
						else
						{
							[30,1] spawn xCam_fMessageBox;
						};
					};
				};
	default		{};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);