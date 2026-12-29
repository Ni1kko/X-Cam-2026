//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_string","_dbDel","_c","_idx","_entry","_data","_i","_e","_isDB"];

_mode = _this select 0;_c = 0;_string = "";_dbDel = false;_idx = 0;_entry = "";_data = [];_i = 0;_e = 0;_isDB = false;

if(true) then
{
	switch (_mode) do
	{
		case 0:	{
					if(!(xCam_Prefab_Objects)) then
					{
						if((ctrlText 4102) in ["Object groups","Prefabs","Filter types"]) then
						{
							if(count xCam_Selected_Objects > 0) then
							{
								xCam_Button_Action = 0;
								if(!((ctrlText 4102) == "Prefabs")) then
								{
									lbSetCurSel [4105, 0];
									[4105] execVM "\xCam\xCam\data\xCam_List_Ctrl.sqf";
								};
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
								ctrlshow [2750, true];ctrlenable [2750, true];
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								ctrlSetText[2027, " Create new prefab ..."];
								ctrlSetText[1504, "Please enter a valid prefab name"];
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
									_string = (ctrlText 1504);xCam_Button_Action = 0;{ctrlenable [_x, false]}foreach [1502,1503,1504];
									if([_string,2] call xCam_fAllowedName) then
									{
										xCam_All_Prefabs pushback _string;
										_dbDel = "xCam\Library_Pre\_xCamPrefabs" call iniDB_delete;
										for "_c" from 0 to ((count xCam_All_Prefabs) - 1) do
										{
											_idx = (xCam_All_Prefabs select _c);
											_entry = ["xCam\Library_Pre\_xCamPrefabs", "Prefabs", format["pre_%1",_c], _idx] call iniDB_write;
										};
										if((lbsize 4105) == 0) then {_index = lbAdd [4105, ""];lbSetData [4105, _index, ""]};
										_index = lbAdd [4105, _string];lbSetData [4105, _index, _string];
										lbSetPicture [4105, _index, "\a3\ui_f\data\map\markers\nato\b_unknown.paa"];
										lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];
										lbSetTooltip [4005, _index, _string];
										lbSetCurSel [4105, ((lbsize 4105) - 1)];
										[_string] call xCam_fSavePrefab;
									}
									else
									{
										[5,1] spawn xCam_fMessageBox;
									};
								};
								if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
							}
							else
							{
								[24,1] spawn xCam_fMessageBox;
							};
						}
						else
						{
							[50,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						[29,1] spawn xCam_fMessageBox;
					};
				};
		case 1:	{
					if((count xCam_PreSelected_Objects == 0) && (count xCam_Selected_Objects == 0)) then
					{
						[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
						sleep 0.1;
						
						if(!(xCam_Prefab_Objects)) then
						{
							if((lbCurSel 4105) > 0) then
							{
								xCam_Prefab_Objects = true;
								xCam_Prefab_Edit = (lbText[4105, lbCurSel 4105]);
								_isDB = format["xCam\Library_Pre\%1",xCam_Prefab_Edit] call iniDB_exists;
								if(_isDB) then
								{
									ctrlSetText[4102, xCam_Prefab_Edit];
									[xCam_Prefab_Edit,1] spawn xCam_fInsertPrefab;
									{ctrlenable [_x, false]} foreach [4105,3150,3151,3152,3153,3154];
								}
								else
								{
									[39,1,format["%1.ini",(lbText[4105, lbCurSel 4105])]] spawn xCam_fMessageBox;xCam_Prefab_Edit = "";
								};
							}
							else
							{
								[31,1] spawn xCam_fMessageBox;xCam_Prefab_Edit = "";
							};
						}
						else
						{
							_string = xCam_Prefab_Edit;
							_isDB = format["xCam\Library_Pre\%1",_string] call iniDB_exists;
							if(_isDB) then
							{
								[xCam_Prefab_Edit] spawn xCam_fChangePrefab;
							}
							else
							{
								[39,1,format["%1.ini",_string]] spawn xCam_fMessageBox;xCam_Prefab_Edit = "";
							};
						};
					}
					else
					{
						[30,1] spawn xCam_fMessageBox;
					};
				};
		case 2:	{
					if((count xCam_PreSelected_Objects == 0) && (count xCam_Selected_Objects == 0)) then
					{
						if((lbCurSel 4105) > 0) then
						{
							if(!(xCam_Prefab_Objects)) then
							{
								xCam_Button_Action = 0;
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
								ctrlshow [2750, true];ctrlenable [2750, true];
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								ctrlSetText[2027, format[" Delete prefab %1 ?",(lbText[4105, lbCurSel 4105])]];
								ctrlSetText[1504, "Press [Ok] to delete this prefab from HD."];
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
									_string = (lbText[4105, lbCurSel 4105]);_c = 0;xCam_Button_Action = 0;{ctrlenable [_x, false]}foreach [1502,1503];
									_dbDel = format["xCam\Library_Pre\%1",_string] call iniDB_delete;
									xCam_All_Prefabs = xCam_All_Prefabs - [_string];
									lbclear 4105;
									_index = lbAdd [4105, ""];lbSetData [4105, _index, ""];
									_dbDel = "xCam\Library_Pre\_xCamPrefabs" call iniDB_delete;
									for "_c" from 0 to ((count xCam_All_Prefabs) - 1) do
									{
										_idx = (xCam_All_Prefabs select _c);
										_entry = ["xCam\Library_Pre\_xCamPrefabs", "Prefabs", format["pre_%1",_c], _idx] call iniDB_write;
										_index = lbAdd [4105, _idx];lbSetData [4105, _index, _idx];
										lbSetPicture [4105, _index, "\a3\ui_f\data\map\markers\nato\b_unknown.paa"];
										lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];
										lbSetTooltip [4005, _index, _idx];
									};
									lbSetCurSel [4105, 0];
									ctrlshow [2750, false];ctrlenable [2750, false];
									{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								};
								if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
							}
							else
							{
								[29,1] spawn xCam_fMessageBox;
							};
						}
						else
						{
							[31,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						[30,1] spawn xCam_fMessageBox;
					};
				};
		case 3:	{
					if(!((ctrlText 4102) == "Filter types")) then
					{
						if(count xCam_Selected_Objects > 1) then
						{
							if(count xCam_Filter_Objects == 0) then {xCam_Filter_Objects = xCam_Selected_Objects};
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
						}
						else
						{
							[49,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						lbclear 4105;ctrlSetText[4102, "Prefabs"];
						xCam_All_Prefabs = call xCam_fListPrefabs;
					};
				};
		case 4:	{
					if(!(xCam_Cur_Obj_Group == "")) then
					{
						if(!((ctrlText 4102) == "Object groups")) then
						{
							if(!(xCam_Unit_Selected == xCam_Logic)) then
							{
								[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
								sleep 0.5;
							};
							if(count xCam_Selected_Objects > 0) then {xCam_Selected_Objects = []};
							ctrlSetText[4102, "Object groups"];
							[] spawn xCam_fRefreshObjGroups;
						}
						else
						{
							lbclear 4105;ctrlSetText[4102, "Prefabs"];
							xCam_All_Prefabs = call xCam_fListPrefabs;
						};
					}
					else
					{
						[0,1] spawn xCam_fMessageBox;
					};
				};
		default	{};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);