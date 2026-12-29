//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_string","_dbDel","_c","_idx","_entry","_data","_i","_e","_isA","_cdata"];

_mode = _this select 0;_c = 0;_string = "";_dbDel = false;_idx = 0;_entry = "";_data = [];_i = 0;_e = 0;_isA = 0;_cdata = [];

switch (_mode) do
{
	case 0:	{
				if(!(xCam_Prefab_Objects)) then
				{
					if(count xCam_PreSelected_Objects == 0) then
					{
						if(count xCam_Selected_Objects > 0) then
						{
							[] execVM "\xCam\xCam\data\Scripts\xCam_New_FavoriteM.sqf";
						}
						else
						{
							if((ctrlText 4002) in ["Temp","Default"]) then
							{
								[] execVM "\xCam\xCam\data\Scripts\xCam_New_FavoriteT.sqf";
							}
							else
							{
								if(!((ctrlText 4002) == "Favorites")) then
								{
									lbSetCurSel [4005, 0];
									[] execVM "\xCam\xCam\data\Scripts\xCam_New_FavoriteG.sqf";
								}
								else
								{
									if(ctrlenabled 4405) then
									{
										if(!((ctrlText 4402) in ["Class filter","Filter type"])) then
										{
											if((lbsize 4405) > 2) then
											{
												lbSetCurSel [4405, 0];
												[] execVM "\xCam\xCam\data\Scripts\xCam_New_FavoriteR.sqf";
											};
										}
										else
										{
											[] execVM "\xCam\xCam\data\Scripts\xCam_New_FavoriteS.sqf";
										};
									}
									else
									{
										[] execVM "\xCam\xCam\data\Scripts\xCam_New_FavoriteS.sqf";
									};
								};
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
					[29,1] spawn xCam_fMessageBox;
				};
			};
	case 1:	{
				if(!((ctrlText 4002) in ["Favorites","Default"])) then
				{
					if((count xCam_PreSelected_Objects == 0) && (count xCam_Vis_Array == 0) && (count xCam_Pre_Vis == 0)) then
					{
						if((ctrlenabled 4405) && ((lbCurSel 4405) > 0) && (!(xCam_Unit_Selected == xCam_Logic))) then
						{
							if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
							{
								if((xCam_Key_Para select 0) == 0) then
								{
									_data = (call compile (lbData[4405, lbCurSel 4405]));
									_cdata = [(_data select 0),(_data select 1),(_data select 2)];
									if(!((_data select 0) in xCam_Cur_Favorite)) then
									{
										xCam_Cur_Favorite pushback (_data select 0);
										_index = lbAdd [4005, (_data select 0)];lbSetData [4005, _index, format["%1",_cdata]];
										lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
										lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
										lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
										lbSetTooltip [4005, _index, (_data select 0)];
										_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
									}
									else
									{
										[20,1] spawn xCam_fMessageBox;
									};
								}
								else
								{
									_c = 1;
									ctrlshow [2750, true];ctrlenable [2750, true];
									{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
									ctrlSetText[2027, " Insert objects into current favorite ..."];
									while{_c < ((lbsize 4405) - 1)} do
									{
										_data = (call compile (lbData[4405, _c]));
										_cdata = [(_data select 0),(_data select 1),(_data select 2)];
										if(!((_data select 0) in xCam_Cur_Favorite)) then
										{
											xCam_Cur_Favorite pushback (_data select 0);
											_index = lbAdd [4005, (_data select 0)];lbSetData [4005, _index, format["%1",_cdata]];
											lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
											lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
											lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
											lbSetTooltip [4005, _index, (_data select 0)];
											_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
											ctrlSetText[2027, format[" Insert objects into current favorite ... %1",_c]];
											ctrlSetText[1504, (_data select 0)];
										};
										_c = _c + 1;
									};
									ctrlshow [2750, false];ctrlenable [2750, false];
									{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								};
							}
							else
							{
								[19,1] spawn xCam_fMessageBox;
							};
						}
						else
						{
							if(count xCam_Selected_Objects > 0) then
							{
								ctrlshow [2750, true];ctrlenable [2750, true];
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								ctrlSetText[2027, " Insert objects into current favorite ..."];
								{
									if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_cdata = [(typeof _x),(_x getvariable "xCamPicData"),(_x getvariable "xCamModData")];
										if(!((_cdata select 0) in xCam_Cur_Favorite)) then
										{
											xCam_Cur_Favorite pushback (_cdata select 0);
											_index = lbAdd [4005, (_cdata select 0)];lbSetData [4005, _index, format["%1",_cdata]];
											lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
											lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
											lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
											lbSetTooltip [4005, _index, (_cData select 0)];
											_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
											ctrlSetText[2027, format[" Insert objects into current favorite ... %1",_foreachIndex]];
											ctrlSetText[1504, (_data select 0)];
										};
									};
								}	foreach xCam_Selected_Objects;
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							}
							else
							{
								if(!(isNull xCam_Nearest_Object)) then
								{
									if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_cdata = [(typeof xCam_Nearest_Object),(xCam_Nearest_Object getvariable "xCamPicData"),(xCam_Nearest_Object getvariable "xCamModData")];
									}
									else
									{
										_data = [str(xCam_Nearest_Object),0] call xCam_fGetString;
										_entry = ["xCam\xCamP3D", _data, "_val", "STRING"] call iniDB_read;
										if(str(inidb_errno) == "true") then
										{
											_cData = (call compile _entry);
										};
									};
									if(count _cData > 0) then
									{
										if(!((_cdata select 0) in xCam_Cur_Favorite)) then
										{
											xCam_Cur_Favorite pushback (_cdata select 0);
											_index = lbAdd [4005, (_cdata select 0)];lbSetData [4005, _index, format["%1",_cdata]];
											lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
											lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
											lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
											lbSetTooltip [4005, _index, (_cData select 0)];
											_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
										}
										else
										{
											[20,1] spawn xCam_fMessageBox;
										};
									}
									else
									{
										[19,1] spawn xCam_fMessageBox;
									};
								}
								else
								{
									if(!(xCam_Unit_Selected == xCam_Logic)) then
									{
										if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
										{
											if((xCam_Key_Para select 0) == 0) then
											{
												_data = (call compile (lbData[2106, lbCurSel 2106]));
												_cdata = [(_data select 0),(_data select 4),(_data select 5)];
												if(!((_data select 0) in xCam_Cur_Favorite)) then
												{
													xCam_Cur_Favorite pushback (_data select 0);
													_index = lbAdd [4005, (_data select 0)];lbSetData [4005, _index, format["%1",_cdata]];
													lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
													lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
													lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
													lbSetTooltip [4005, _index, (_data select 0)];
													_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
												}
												else
												{
													[20,1] spawn xCam_fMessageBox;
												};
											}
											else
											{
												_c = 1;
												ctrlshow [2750, true];ctrlenable [2750, true];
												{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
												ctrlSetText[2027, " Insert objects into current favorite ..."];
												while{_c < ((lbsize 2106) - 1)} do
												{
													_data = (call compile (lbData[2106, _c]));
													_cdata = [(_data select 0),(_data select 4),(_data select 5)];
													if(!((_data select 0) in xCam_Cur_Favorite)) then
													{
														xCam_Cur_Favorite pushback (_data select 0);
														_index = lbAdd [4005, (_data select 0)];lbSetData [4005, _index, format["%1",_cdata]];
														lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
														lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
														lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
														lbSetTooltip [4005, _index, (_data select 0)];
														_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
														ctrlSetText[2027, format[" Insert objects into current favorite ... %1",_c]];
														ctrlSetText[1504, (_data select 0)];
													};
													_c = _c + 1;
												};
												ctrlshow [2750, false];ctrlenable [2750, false];
												{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
											};
										}
										else
										{
											if(!(format["%1",(xCam_Unit_Selected getvariable "xCamObjData")] in ["<null>","any"])) then
											{
												_cdata = [(typeof xCam_Unit_Selected),(xCam_Unit_Selected getvariable "xCamPicData"),(xCam_Unit_Selected getvariable "xCamModData")];
												if(!((_cdata select 0) in xCam_Cur_Favorite)) then
												{
													xCam_Cur_Favorite pushback (_cdata select 0);
													_index = lbAdd [4005, (_cdata select 0)];lbSetData [4005, _index, format["%1",_cdata]];
													lbSetPicture [4005, _index, format["%1",(_cdata select 1)]];
													lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
													lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
													lbSetTooltip [4005, _index, (_data select 0)];
													_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], (ctrlText 4002), format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
												}
												else
												{
													[20,1] spawn xCam_fMessageBox;
												};
											}
											else
											{
												[19,1] spawn xCam_fMessageBox;
											};
										};
									}
									else
									{
										[12,1] spawn xCam_fMessageBox;
									};
								};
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
					[18,1] spawn xCam_fMessageBox;
				};
			};
	case 2:	{
				if(!((ctrlText 4002) in ["Favorites","Default"])) then
				{
					if((lbCurSel 4005) > 0) then
					{
						if((count xCam_PreSelected_Objects == 0) && (count xCam_Selected_Objects == 0)) then
						{
							xCam_Button_Action = 0;
							{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
							ctrlshow [2750, true];ctrlenable [2750, true];
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							ctrlSetText[2027, format[" Delete object '%1' ?",(lbText[4005, lbCurSel 4005])]];
							ctrlSetText[1504, "Press [Ok] to delete this object from favorite list."];
							{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
							ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
							waituntil{(xCam_Button_Action > 0)};
							
							if(xCam_Button_Action == 1) then
							{
								xCam_Button_Action = 0;
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							}
							else
							{
								{ctrlenable [_x, false]}foreach [1502,1503];
								_string = (lbText[4005, lbCurSel 4005]);_c = 1;xCam_Button_Action = 0;
								xCam_Cur_Favorite = xCam_Cur_Favorite - [_string];
								if((lbCurSel 4005) > 0) then
								{
									lbSetCurSel [4005, 0];
									sleep 0.1;
								};
								//lbclear 4005;_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
								_dbDel = [format["xCam\Library_Fav\%1",(ctrlText 4002)], format["%1",(ctrlText 4002)]] call iniDB_deletesection;
								if(_dbDel) then
								{
									while{_c < (lbsize 4005)} do
									{
										_data = (lbData[4005, _c]);
										if((lbText[4005, _c]) == _string) then
										{
											_i = _c;
										}
										else
										{
											_entry = [format["xCam\Library_Fav\%1",(ctrlText 4002)], format["%1",(ctrlText 4002)], format["idx_%1",_e], _data] call iniDB_write;_e = _e + 1;
										};
										_c = _c + 1;
									};
									lbDelete [4005, _i];
								};
								lbSetCurSel [4005, 0];
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							};
							if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
						}
						else
						{
							[30,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						xCam_Button_Action = 0;
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
						ctrlshow [2750, true];ctrlenable [2750, true];
						{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						ctrlSetText[2027, " Delete object list from this favorite ?"];
						ctrlSetText[1504, "Press [Ok] to clear object list."];
						{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
						ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
						waituntil{(xCam_Button_Action > 0)};
						
						if(xCam_Button_Action == 1) then
						{
							xCam_Button_Action = 0;
							ctrlshow [2750, false];ctrlenable [2750, false];
							{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						}
						else
						{
							{ctrlenable [_x, false]}foreach [1502,1503];
							_string = (ctrlText 4002);_c = 0;xCam_Button_Action = 0;
							xCam_Cur_Favorite = [];
							lbclear 4005;
							_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
							lbSetCurSel [4005, 0];
							ctrlshow [2750, false];ctrlenable [2750, false];
							{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						};
						if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
					};
				}
				else
				{
					if((ctrlText 4002) == "Favorites") then
					{
						if((lbCurSel 4005) > 1) then
						{
							xCam_Button_Action = 0;
							{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
							ctrlshow [2750, true];ctrlenable [2750, true];
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							ctrlSetText[2027, format[" Delete favorite '%1' ?",(lbText[4005, lbCurSel 4005])]];
							ctrlSetText[1504, "Press [Ok] to delete this favorite from HD."];
							{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
							ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
							waituntil{(xCam_Button_Action > 0)};
							
							if(xCam_Button_Action == 1) then
							{
								xCam_Button_Action = 0;
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							}
							else
							{
								{ctrlenable [_x, false]}foreach [1502,1503];
								_string = (lbText[4005, lbCurSel 4005]);_c = 0;xCam_Button_Action = 0;
								_dbDel = format["xCam\Library_Fav\%1",_string] call iniDB_delete;
								xCam_All_Favorites = xCam_All_Favorites - [_string];
								lbclear 4005;
								_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
								_dbDel = "xCam\Library_Fav\_xCamFavorites" call iniDB_delete;
								while{_c < count xCam_All_Favorites} do
								{
									_idx = (xCam_All_Favorites select _c);
									_entry = ["xCam\Library_Fav\_xCamFavorites", "Favorites", format["fav_%1",_c], _idx] call iniDB_write;
									_index = lbAdd [4005, _idx];lbSetData [4005, _index, _idx];
									lbSetPicture [4005, _index, "\a3\ui_f\data\map\markers\nato\o_unknown.paa"];
									lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
									lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
									lbSetTooltip [4005, _index, _idx];
									_c = _c + 1;
								};
								lbSetCurSel [4005, 0];
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							};
							if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
						}
						else
						{
							[21,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						[96,1] spawn xCam_fMessageBox;
					};
				};
			};
	case 3:	{
				if(!((ctrlText 4002) == "Favorites")) then	
				{
					if((lbsize 4005) > 1) then
					{
						if(count xCam_Multi_Objects > 0) then
						{
							xCam_Multi_Objects = [];lbSetCurSel [4005, 0];
						}
						else
						{
							_c = 1;
							while{_c < (lbsize 4005)} do
							{
								_data = (call compile (lbData[4005, _c]));
								xCam_Multi_Objects pushback [(_data select 0),(_data select 1),(_data select 2)];
								_c = _c + 1;
							};
							lbSetCurSel [4005, 1];
						};
					};
				}
				else
				{
					[18,1] spawn xCam_fMessageBox;
				};
			};
	case 4:	{
				if(xCam_Replace_Mode > 0) then
				{
					lbSetCurSel [4005, 0];
					xCam_Replace_Mode = 0;
					[26,1,1] spawn xCam_fMessageBox;
				}
				else
				{
					if(count xCam_Selected_Objects > 0) then
					{
						xCam_Replace_Mode = 1;
						[26,1,0] spawn xCam_fMessageBox;
					}
					else
					{
						[24,1] spawn xCam_fMessageBox;
					};
				};
			};
	case 5:	{
				if(!((ctrlText 4002) == "Favorites")) then
				{
					if((lbCurSel 4005) > 0) then
					{
						_string = (lbText[4005, lbCurSel 4005]);
						_data = (call compile (lbData[4005, lbCurSel 4005]));
						xCam_Multi_Objects pushback [(_data select 0),(_data select 1),(_data select 2)];
						_isA = [_string,1] call xCam_fFindMulti;
						[27,1,_isA] spawn xCam_fMessageBox;
						lbsetcolor[4005, lbCurSel 4005, ((cXam_Color_Array select 8) select 0)];
					}
					else
					{
						[28,1] spawn xCam_fMessageBox;
					};
				}
				else
				{
					[18,1] spawn xCam_fMessageBox;
				};
			};
	case 6:	{
				if(!((ctrlText 4002) == "Favorites")) then
				{
					if((lbCurSel 4005) > 0) then
					{
						_string = (lbText[4005, lbCurSel 4005]);
						_data = (call compile (lbData[4005, lbCurSel 4005]));
						_isA = [_string,0] call xCam_fFindMulti;
						if(!(_isA)) then
						{
							xCam_Multi_Objects = [_string,2] call xCam_fFindMulti;
							_isA = [_string,1] call xCam_fFindMulti;
							[27,1,_isA] spawn xCam_fMessageBox;
							if(_isA == 0) then {lbsetcolor[4005, lbCurSel 4005, ((cXam_Color_Array select 7) select 0)];};
						};
					}
					else
					{
						[28,1] spawn xCam_fMessageBox;
					};
				}
				else
				{
					[18,1] spawn xCam_fMessageBox;
				};
			};
	default	{};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);