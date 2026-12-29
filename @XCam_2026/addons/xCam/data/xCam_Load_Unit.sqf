//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_type","_c","_configData","_configEntry","_className","_icon","_model","_pic","_pos"];

_i = 0;_unit = objNull;_group = grpNull;_type = "";_c = 0;_configData = "";_configEntry = "";_className = "";_icon = "";_model = "";_pic = "";_pos = [];

switch (xCam_nMode) do
{
	case 1:	{
				if(!(xCam_Searching)) then
				{
					if((lbCurSel 2000) > 0) then
					{
						if((lbsize 2001) > 0) then
						{
							if(xCam_G_List == 6) then
							{
								xCam_Unit_Selected = ((xCam_Vehicle_Units select ((lbCurSel 2000) - 1)) select (lbCurSel 2001));
								xCam_Unit_Temp = xCam_Unit_Selected;
							}
							else
							{
								xCam_Unit_Selected = ((units xCam_Group_Selected) select (lbCurSel 2001));
								xCam_Unit_Temp = xCam_Unit_Selected;
								if(xCam_Camera_Mode == 1) then
								{
									xCam_Cam cameraEffect ["Terminate", "BACK"];
									if(!((vehicle xCam_Unit_Selected) == xCam_Unit_Selected)) then
									{
										(vehicle xCam_Unit_Selected) switchCamera "Gunner";
									}
									else
									{
										xCam_Unit_Selected switchCamera "Gunner";
									};
								};
							};
						};
					}
					else
					{
						if((lbsize 2001) > 0) then
						{
							xCam_Unit_Temp = ((units xCam_Group_Temp) select (lbCurSel 2001));
						};
					};
				};
			};
	case 2:	{
				if(((lbCurSel 2005) > 0) && (!(xCam_Searching))) then
				{
					if((lbsize 2006) > 0) then
					{
						if((lbCurSel 2006) > 0) then
						{
							if((lbCurSel 2007) > 0) then
							{
								lbSetCurSel [2007, 0];
								sleep 0.1;
							};
							if(xCam_Unit_Selected == xCam_Logic) then
							{
								_type = format["%1",(lbData[2006, lbCurSel 2006])];
								//_unit = _type createvehicle (getPosATL xCam_Logic);
								_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "CAN_COLLIDE"];
								if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
								xCam_Temp_Created = _unit;
								//_unit setVectorUp [0,0,1];
								if(((boundingBoxReal _unit select 1) select 2) > 0) then
								{
									xCam_Unit_Selected = _unit;
								}
								else
								{
									deletevehicle _unit;xCam_Temp_Created = objNull;
								};
							}
							else
							{
								if(!(isNull xCam_Mouse_Object)) then
								{
									xCam_Loading = true;
									_obj = xCam_Mouse_Object;
									xCam_Mouse_Object = xCam_Logic;
									_obj setposATL [0,0,0];
									sleep 0.03;
									_type = format["%1",(lbData[2006, lbCurSel 2006])];
									//_unit = _type createvehicle [0,0,0];
									_unit = createVehicle [_type, [0,0,0], [], 0, "CAN_COLLIDE"];
									if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
									sleep 0.03;
									_unit setposATL (getPosATL xCam_Logic);
									xCam_Temp_Created = _unit;
									if(((boundingBoxReal _unit select 1) select 2) > 0) then
									{
										xCam_Mouse_Object = _unit;xCam_Unit_Selected setdammage 0;
									}
									else
									{
										deletevehicle _unit;xCam_Temp_Created = objNull;
									};
									deletevehicle _obj;_action = false;
									xCam_Loading = false;
								}
								else
								{								
									xCam_Loading = true;
									_type = format["%1",(lbData[2006, lbCurSel 2006])];
									_unit = xCam_Unit_Selected;
									xCam_Logic setposATL (getPosATL _unit);
									xCam_Unit_Selected = xCam_Logic;
									if(!(_unit == xCam_Logic)) then {deletevehicle _unit};
									sleep 0.03;
									//_unit = _type createvehicle [0,0,0];
									_unit = createVehicle [_type, [0,0,0], [], 0, "CAN_COLLIDE"];
									if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
									sleep 0.03;
									_unit setposATL (getPosATL xCam_Logic);
									xCam_Temp_Created = _unit;
									//_unit setVectorUp [0,0,1];
									if(((boundingBoxReal _unit select 1) select 2) > 0) then
									{
										xCam_Unit_Selected = _unit;xCam_Unit_Selected setdammage 0;
									}
									else
									{
										deletevehicle _unit;xCam_Temp_Created = objNull;
									};
									xCam_Loading = false;
								};
							};
						}
						else
						{
							_unit = xCam_Unit_Selected;
							if(!(_unit == xCam_Logic)) then {xCam_Unit_Selected = xCam_Logic;if(format["%1",(_unit getvariable "xCamVehData")] in ["<null>","any"]) then {deletevehicle _unit;xCam_Temp_Created = objNull}};
						};
					};
				};
			};
	case 3:	{
				if(((lbCurSel 2105) > 0) && (!(xCam_Searching))) then
				{
					xCam_Searching = true;
					if((lbsize 2106) > 0) then
					{
						if((lbCurSel 2106) > 0) then
						{
							if((lbCurSel 2107) < 1) then
							{
								if(xCam_Brush_Typ == 3) then
								{
									if(!(isNull xCam_Multi_Temp)) then {deletevehicle xCam_Multi_Temp;xCam_Multi_Temp = objNull};
									_type = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 0)];
									_model = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 5)];
									_pic = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 4)];
									xCam_Multi_Temp = createVehicle [_type, [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0], [], 0, "NONE"];
									xCam_Multi_Temp setposATL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0]; xCam_Multi_Temp setVectorUp [0,0,1];
								}
								else
								{
									xCam_Create_List = 0;
									if(xCam_Unit_Selected == xCam_Logic) then
									{
										_type = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 0)];
										_model = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 5)];
										_pic = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 4)];
										if(xCam_Asl_Mode == 2) then
										{
											if(!((xCam_Working_Height select 1) == 0)) then {xCam_Asl_Value = (xCam_Working_Height select 1)} else {xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Logic)) select 2)};
										}
										else
										{
											if(!((xCam_Working_Height select 0) == 0)) then
											{
												if((xCam_Working_Height select 2) == 0) then
												{
													xCam_Key_Para set[3, (xCam_Working_Height select 0)];
													_unit = createVehicle [_type, [((getPosATL xCam_Logic) select 0),((getPosATL xCam_Logic) select 1),(xCam_Working_Height select 0)], [], 0, "NONE"];
													_unit setposATL [((getPosATL xCam_Logic) select 0),((getPosATL xCam_Logic) select 1),(xCam_Working_Height select 0)];
												}
												else
												{
													xCam_Asl_Value = (xCam_Working_Height select 1);xCam_Asl_Mode = 1;
													_pos = (ASLToATL [((getPosASL xCam_Logic) select 0),((getPosASL xCam_Logic) select 1),(xCam_Working_Height select 1)]);
													_unit = createVehicle [_type, _pos, [], 0, "NONE"];_unit setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
													_unit setposASL [((getPosASL xCam_Logic) select 0),((getPosASL xCam_Logic) select 1),(xCam_Working_Height select 1)];
													xCam_Key_Para set[3, 0];xCam_List_Status set[5,1];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
												};
											}
											else
											{
												_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];
												_unit setposATL (getPosATL xCam_Logic);
											};
										};
										if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
										_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
										_unit setVariable ["xCamTempData",format["%1",[[((getPosATL _unit) select 0),((getPosATL _unit) select 1),(xCam_Key_Para select 3)] call KK_fPositionToString,(xCam_Key_Para select 4),((ATLtoASL (getPosATL _unit)) select 2)]],false];
										xCam_Temp_Created = _unit;
										_unit setVectorUp [0,0,1];
										if(((boundingBoxReal _unit select 1) select 2) > 0) then
										{
											xCam_Unit_Selected = _unit;
											if(((xCam_Visual_Val select 5) select 0) == 1) then
											{
												xCam_BB_Values = [xCam_Unit_Selected] call xCam_fLoadBBValue;
												if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
											}
											else
											{
												xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
											};
										}
										else
										{
											deletevehicle _unit;xCam_Temp_Created = objNull;
										};
									}
									else
									{
										if(!(isNull xCam_Mouse_Object)) then
										{
											xCam_Loading = true;
											sleep 0.01;
											_obj = xCam_Mouse_Object;
											xCam_Mouse_Object = xCam_Logic;
											_obj setposATL [0,0,0];
											_type = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 0)];
											_model = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 5)];
											_pic = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 4)];
											_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];_unit setposATL (getPosATL xCam_Logic); 
											if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
											_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
											xCam_Temp_Created = _unit;xCam_Brush_String = [_type,_pic,_model];
											if(((boundingBoxReal _unit select 1) select 2) > 0) then
											{
												xCam_Mouse_Object = _unit;
											}
											else
											{
												deletevehicle _unit;xCam_Temp_Created = objNull;
											};
											deletevehicle _obj;_action = false;
											xCam_Loading = false;
										}
										else
										{
											_type = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 0)];
											_model = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 5)];
											_pic = format["%1",(call compile (lbData[2106, lbCurSel 2106]) select 4)];
											_unit = xCam_Unit_Selected;
											xCam_Logic setposATL (getPosATL _unit);
											xCam_Unit_Selected = xCam_Logic;
											if(!(_unit == xCam_Logic)) then {deletevehicle _unit};
											sleep 0.1;
											_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];_unit setposATL (getPosATL xCam_Logic); 
											if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
											_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
											_unit setVariable ["xCamTempData",format["%1",[[((getPosATL _unit) select 0),((getPosATL _unit) select 1),(xCam_Key_Para select 3)] call KK_fPositionToString,(xCam_Key_Para select 4),((ATLtoASL (getPosATL _unit)) select 2)]],false];
											xCam_Temp_Created = _unit;
											_unit setVectorUp [0,0,1];
											if(((boundingBoxReal _unit select 1) select 2) > 0) then
											{
												xCam_Unit_Selected = _unit;
												if(((xCam_Visual_Val select 5) select 0) == 1) then
												{
													xCam_BB_Values = [xCam_Unit_Selected] call xCam_fLoadBBValue;
													if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
												}
												else
												{
													xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
												};
											}
											else
											{
												deletevehicle _unit;xCam_Temp_Created = objNull;
											};
										};
									};
									xCam_Object_Basics = [_type,_pic,_model];
								};
							}
							else
							{
								[81,1] spawn xCam_fMessageBox;
							};
						}
						else
						{
							_unit = xCam_Unit_Selected;
							if(!(_unit == xCam_Logic)) then {xCam_Unit_Selected = xCam_Logic;if(format["%1",(_unit getvariable "xCamObjData")] in ["<null>","any"]) then {deletevehicle _unit;xCam_Temp_Created = objNull}};
						};
					};
					xCam_Searching = false;
				};
			};
	Default {};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	