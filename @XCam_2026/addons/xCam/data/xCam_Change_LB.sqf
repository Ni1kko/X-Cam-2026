//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_c","_entry","_index","_isDB","_i","_string","_action","_data","_BB_Values","_unit"];

_mode = _this select 0;_c = 0;_entry = "";_index = 0;_isDB = false;_i = 0;_string = "";_action = true;_data = [];_BB_Values = [];_unit = objNull;

switch (_mode) do
{
	case 1511:	{
					switch (ctrlText 1508) do
					{
						case " Load saved project":	{
														if(!((lbText[1511, lbCurSel 1511]) == "")) then
														{
															_entry = (lbText[1511, lbCurSel 1511]);
															_isDB = format["xCam\Library_Pro\%1_%2",xCam_World,_entry] call iniDB_exists;
															if(_isDB) then
															{
																_string = [format["xCam\Library_Pro\%1_%2",xCam_World,_entry], format["Group_%1",_i], "count", "STRING"] call iniDB_read;
																if(str(inidb_errno) == "true") then
																{
																	[23,1,_string] spawn xCam_fMessageBox;
																	[(lbText[1511, lbCurSel 1511])] spawn xCam_fListTypes;
																};
															};
														}
														else
														{
															//xCam_Logic setposATL (getPosATL player);
														};
													};
						case " Delete saved project":	{
														if(!((lbText[1511, lbCurSel 1511]) == "")) then
														{
															_entry = (lbText[1511, lbCurSel 1511]);
															_isDB = format["xCam\Library_Pro\%1_%2",xCam_World,_entry] call iniDB_exists;
															if(_isDB) then
															{
																_string = [format["xCam\Library_Pro\%1_%2",xCam_World,_entry], format["Group_%1",_i], "count", "STRING"] call iniDB_read;
																if(str(inidb_errno) == "true") then
																{
																	[23,1,_string] spawn xCam_fMessageBox;
																	[(lbText[1511, lbCurSel 1511])] spawn xCam_fListTypes;
																};
															};
														}
														else
														{
															//xCam_Logic setposATL (getPosATL player);
														};
													};
						case " Unload active project":	{
															if(xCam_LB_Action) then
															{
																if(!((lbData[1511, lbCurSel 1511]) == "")) then
																{
																	if(!((lbData[1511, lbCurSel 1511]) == xCam_Cur_Pro_Name)) then
																	{
																		ctrlshow [2750, true];ctrlenable [2750, true];
																		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
																		ctrlSetText[2027, format[" Switch project %1 ...",(lbText[1511, lbCurSel 1511])]];
																		{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
																		{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
																		lbclear 2107;_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];xCam_Prefab_Ids = [];
																		xCam_Cur_Obj_Group = format["%1_%2_%3",xCam_World,(lbData[1511, lbCurSel 1511]),_c];
																		xCam_Cur_Pro_Name = (lbData[1511, lbCurSel 1511]);
																		ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
																		
																		{
																			if(!(format["%1",(_x getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_x getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
																			_index = lbAdd [2107, format["%1",(typeof _x)]];
																			lbSetData [2107, _index, (typeof _x)];
																			lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
																			lbSetPicture [2107, _index, _data];
																			lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
																			lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _x),(_x getvariable "xCamScaleVal"),(_x getvariable "xCamPitchVal"),(_x getvariable "xCamAslVal")]];
																			ctrlSetText[1504, str(_x)];
																			
																		}	foreach (call compile xCam_Cur_Obj_Group);
																		if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
																		ctrlshow [2750, false];ctrlenable [2750, false];
																		sleep 0.3;
																		{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
																		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
																		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
																		if((count (call compile xCam_Cur_Obj_Group)) > 0) then
																		{
																			xCam_Logic setposATL [((getPosATL ((call compile xCam_Cur_Obj_Group) select ((count (call compile xCam_Cur_Obj_Group)) - 1))) select 0),((getPosATL ((call compile xCam_Cur_Obj_Group) select ((count (call compile xCam_Cur_Obj_Group)) - 1))) select 1),0];
																		};
																	};
																};
															};
														};
						Default {};
					};
				};
	case 4005:	{
					if((ctrlText 4002) == "Favorites") then
					{
						if((lbCurSel 4005) > 1) then
						{
							_string = (lbText[4005, lbCurSel 4005]);
							_isDB = format["xCam\Library_Fav\%1",_string] call iniDB_exists;
							if(_isDB) then
							{
								while{_action} do
								{
									_entry = [format["xCam\Library_Fav\%1",_string], format["%1",_string], format["idx_%1",_c], "STRING"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										_c = _c + 1;
									}
									else
									{
										_action = false;
									};
								};
								[36,0.3,[_string, _c]] spawn xCam_fMessageBox;
							}
							else
							{
								[16,1,format["xCam\Library_Fav\%1",_string]] spawn xCam_fMessageBox;
							};
						};
					}
					else
					{
						if((lbCurSel 4005) > 0) then
						{
							_BB_Values = [(lbText[4005, (lbCurSel 4005)]),0] call xCam_fLoadBBValue;
							if(count _BB_Values > 0) then {lbsetcolor[4005, (lbCurSel 4005), ((cXam_Color_Array select 9) select 0)]};
						};
					};
				};
	case 4105:	{
					if((ctrlText 4102) == "Object groups") then
					{
						if((lbCurSel 4105) > 0) then
						{
							_string = (lbData[4105, lbCurSel 4105]);xCam_Selected_Objects = [];
							if(!(xCam_Cur_Obj_Group == "")) then
							{
								ctrlshow [2750, true];ctrlenable [2750, true];
								for "_c" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
								{
									if(!(format["%1",(((call compile xCam_Cur_Obj_Group) select _c) getvariable "xCamPreId")] in ["<null>","any"])) then
									{
										if(_string == (((call compile xCam_Cur_Obj_Group) select _c) getvariable "xCamPreId")) then
										{
											xCam_Selected_Objects pushback ((call compile xCam_Cur_Obj_Group) select _c);
											_i = _i + 1;
										};
									};
								};
								if(count xCam_Selected_Objects > 1) then
								{
									xCam_Ref_Obj = (xCam_Selected_Objects select 0);
									if(((xCam_Visual_Val select 5) select 0) == 1) then
									{
										xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
										if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
									}
									else
									{
										xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
									};
									xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
									xCam_Selection_mode = 0;
									xCam_Logic setposATL [((getPosATL xCam_Ref_Obj) select 0),((getPosATL xCam_Ref_Obj) select 1),0];
									{[_x,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel} foreach xCam_Selected_Objects;
								};
								ctrlshow [2750, false];ctrlenable [2750, false];
							};
							[38,0.3,[(lbCurSel 4105),_i]] spawn xCam_fMessageBox;
						}
						else
						{
							xCam_Selected_Objects = [];
						};
					}
					else
					{
						if((ctrlText 4102) == "Prefabs") then
						{
							if((lbCurSel 4105) > 0) then
							{
								_string = (lbText[4105, lbCurSel 4105]);
								_isDB = format["xCam\Library_Pre\%1",_string] call iniDB_exists;
								if(_isDB) then
								{
									_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], "count", "STRING"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										_c = call compile _entry;
									};
									[37,1,[_string,_c]] spawn xCam_fMessageBox;
								}
								else
								{
									[16,0.3,format["xCam\Library_Pre\%1",_string]] spawn xCam_fMessageBox;
								};
							};
						}
						else
						{
							if(!((ctrlText 4102) == "Filter types")) then
							{
								if(count xCam_Filter_Arrays > 0) then
								{
									if((lbCurSel 4105) > 0) then
									{
										_string = format["xCam_Filter_%1",(lbCurSel 4105)];
										if(!(format["%1",(call compile _string)] in ["<null>","any"])) then
										{
											xCam_Selected_Objects = (call compile _string);
											xCam_Ref_Obj = (xCam_Selected_Objects select 0);
											if(((xCam_Visual_Val select 5) select 0) == 1) then
											{
												xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
												if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
											}
											else
											{
												xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
											};
											xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
											{[_x,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel} foreach xCam_Selected_Objects;
										};
									}
									else
									{
										xCam_Selected_Objects = xCam_Filter_Objects;
										xCam_Ref_Obj = (xCam_Selected_Objects select 0);
										if(((xCam_Visual_Val select 5) select 0) == 1) then
										{
											xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
											if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
										}
										else
										{
											xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
										};
										xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
										//{[_x,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel} foreach xCam_Selected_Objects;
									};
								}
								else
								{
									lbclear 4105;ctrlSetText[4102, "Prefabs"];
									xCam_All_Prefabs = call xCam_fListPrefabs;
									xCam_Filter_Objects = [];xCam_Selected_Objects = [];xCam_Ref_Obj = objNull;
									[54,1] spawn xCam_fMessageBox;
								};
							};
						};
					};
				};
	case 4305:	{
					if((lbsize 4305) > 0) then
					{
						if(format["%1",(lbData[4305, 0])] == "") then
						{
							if((lbCurSel 4305) > 0) then
							{
								if(count xCam_Selected_Objects >= (lbCurSel 4305)) then
								{
									xCam_Ref_Obj = (xCam_Selected_Objects select ((lbCurSel 4305) - 1));
									if(((xCam_Visual_Val select 5) select 0) == 1) then
									{
										xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
										if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
									}
									else
									{
										xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
									};
									[xCam_Ref_Obj] call xCam_fCheckASL;
								}
								else
								{
									if(!(xCam_Cur_Obj_Group == "")) then
									{
										_obj = ((call compile xCam_Cur_Obj_Group) select ((lbCurSel 4305) - 1));
										if(xCam_Unit_Selected == xCam_Logic) then
										{
											[_obj] call xCam_fFindObject;
										}
										else
										{
											if(!(format["%1",(_obj getvariable "xCamProName")] == "<null>")) then
											{
												_unit = xCam_Unit_Selected;
												if(!(format["%1",(_unit getvariable "xCamProName")] == "<null>")) then
												{
													_data = call compile (_unit getvariable "xCamObjData");
													_data set[0,[((getPosATL _unit) select 0),((getPosATL _unit) select 1),((getPosATL _unit) select 2)] call KK_fPositionToString];
													_data set[1, (direction _unit)];
													_unit setVariable ["xCamObjData",format["%1",_data],false];
												};
												[_obj] call xCam_fFindObject;
											}
											else
											{
												[81,1] spawn xCam_fMessageBox;
											};
										};
									};
								};
							};
						};
					};
				};
	case 2106:	{
					if((lbCurSel 2106) > 0) then
					{
						_BB_Values = [(lbText[2106, (lbCurSel 2106)]),0] call xCam_fLoadBBValue;
						if(count _BB_Values > 0) then {lbsetcolor[2106, (lbCurSel 2106), ((cXam_Color_Array select 9) select 0)]};
					};
				};
	Default {};
};