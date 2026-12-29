//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_unit","_obj","_index","_delay","_objData","_i","_c","_proj","_obj","_model","_pic","_data","_type"];

_unit = objNull;_obj = objNull;_index = 0;_delay = (xCam_Cam_Delay select 0);_objData = [];_i = 0;_c = 0;_proj = "";_obj = objNull;_model = "";_pic = "";_data = [];_type = "";

if(xCam_nMode == 3) then
{
	if(!((ctrlText 4002) == "Favorites")) then
	{
		if((lbCurSel 4005) > 0) then
		{
			if(xCam_Replace_Mode > 0) then
			{
				ctrlshow [2750, true];ctrlenable [2750, true];
				{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				ctrlSetText[2027, " Replacing objects ..."];
				{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
				_type = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 0)];
				_pic = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 1)];
				_model = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 2)];
				{
					if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
					{
						_data = call compile (_x getvariable "xCamObjData");
						_proj = (call compile (_data select 2));
						_c = (_proj find _x);
						_i = _forEachIndex;
						_obj = createVehicle [_type,(call compile (_data select 0)), [], 0, "NONE"];
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_obj setposATL (call compile (_data select 0));_obj setdir (_data select 1);
						}
						else
						{
							_obj setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(call compile (_x getvariable "xCamAslVal"))];_obj setdir (_data select 1);
						};
						if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
						_obj setVariable ["xCamObjData",(_x getvariable "xCamObjData"),false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamProName",(_x getvariable "xCamProName"),false];
						_obj setVariable ["xCamOldData",(_x getvariable "xCamOldData"),false];_obj setVariable ["xCamPicData",_pic,false];_obj setVariable ["xCamModData",_model,false];
						_obj setVariable ["xCamFirstData",(_x getvariable "xCamFirstData")];_obj setVariable ["xCamFirstType",(_x getvariable "xCamFirstType")];_obj setVariable ["xCamSimMode","1",false];
						_obj setVariable ["xCamScaleVal",(_x getvariable "xCamScaleVal"),false];_obj setVariable ["xCamAslVal",(_x getvariable "xCamAslVal"),false];_obj setVariable ["xCamPitchVal",(_x getvariable "xCamPitchVal"),false];_obj setVariable ["xCamSlopeVal",(_x getvariable "xCamSlopeVal"),false];
						_obj setVariable ["xCamSimMode",(_x getvariable "xCamSimMode"),false];
						_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
						_obj setVariable ["xCamOldValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
						if(!(format["%1",(_x getvariable "xCamPreId")] in ["<null>","any"])) then {_obj setVariable ["xCamPreId",(_x getvariable "xCamPreId"),false]};
						xCam_Selected_Objects set[_i, _obj];
						call compile format["%1 set[%2, _obj]",(_data select 2),_c];
						ctrlSetText[2027, format[" Replacing objects ... %1",_foreachindex]];
						ctrlSetText[1504, str(_obj)];
						deletevehicle _x;
					};
				}	foreach xCam_Selected_Objects;
				xCam_Ref_Obj = (xCam_Selected_Objects select 0);
				ctrlshow [2750, false];ctrlenable [2750, false];
				{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			}
			else
			{
				if(xCam_Brush_Typ == 3) then
				{
					if(!(isNull xCam_Multi_Temp)) then {deletevehicle xCam_Multi_Temp;xCam_Multi_Temp = objNull};
					_type = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 0)];
					_model = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 2)];
					_pic = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 1)];
					xCam_Multi_Type = _type;
					xCam_Multi_Temp = createVehicle [_type, [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0], [], 0, "NONE"];
					xCam_Multi_Temp setposATL [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0]; xCam_Multi_Temp setVectorUp [0,0,1];
				}
				else
				{
					xCam_Create_List = 1;
					if((count xCam_PreSelected_Objects == 0) && (count xCam_Selected_Objects == 0) && (count xCam_Vis_Array == 0) && (count xCam_Pre_Vis == 0)) then
					{
						if((format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) && (!(format["%1",(typeof xCam_Unit_Selected)] == (lbText[4005, lbCurSel 4005])))) then
						{
							if((lbCurSel 2107) > 0) then
							{
								lbSetCurSel [2107, 0];
								sleep 0.1;
							};
							if(xCam_Unit_Selected == xCam_Logic) then
							{
								_type = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 0)];
								_model = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 2)];
								_pic = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 1)];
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
									_obj setposATL [0,0,0];
									_type = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 0)];
									_pic = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 1)];
									_model = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 2)];
									_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];
									if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
									_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
									xCam_Brush_String = [_type,_pic,_model];xCam_Temp_Created = _unit;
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
									_type = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 0)];
									_pic = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 1)];
									_model = format["%1",((call compile (lbData[4005, lbCurSel 4005])) select 2)];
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
						[30,1] spawn xCam_fMessageBox;
					};
				};
			};
		}
		else
		{
			_unit = xCam_Unit_Selected;
			if(!(_unit == xCam_Logic)) then {xCam_Unit_Selected = xCam_Logic;if(format["%1",(_unit getvariable "xCamObjData")] in ["<null>","any"]) then {deletevehicle _unit;xCam_Temp_Created = objNull}};
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	