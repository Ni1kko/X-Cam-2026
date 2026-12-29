//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_cdata","_index","_temp","_pic","_model","_list","_pID"];

_obj = objNull;_cdata = [];_index = 0;_temp = objNull;_pic = "";_model = "";_list = 0;_pID = "x";

if(xCam_nMode == 4) then
{
	if((lbtext[2050, (lbCurSel 2050)]) == "Color Settings") then
	{
		if(!((ctrlText 2059) == "Not defined")) then
		{
			xCam_Color_Copy_Paste = [(sliderPosition 2054),(sliderPosition 2056),(sliderPosition 2058),(sliderPosition 2060)];
		}
		else
		{
			hintc "This is not a color value.";
		};
	};
}
else
{
	if(xCam_Key_Repeat == 0) then
	{
		xCam_Key_Repeat = 1;
		if(count xCam_Selected_Objects > 0) then
		{
			if(!(xCam_Cur_Obj_Group == "")) then
			{
				[] call xCam_fCopySelection;
			}
			else
			{
				[0,1] spawn xCam_fMessageBox;
			};
		}
		else
		{
			if(count xCam_Vis_Array > 0) then
			{
				if(!(xCam_Cur_Obj_Group == "")) then
				{
					if(xCam_Select_Vis) then
					{
						[] call xCam_fCopyVisObj;
					};
				}
				else
				{
					[0,1] spawn xCam_fMessageBox;
				};
			}
			else
			{
				if((!(xCam_Unit_Selected == xCam_Logic)) && (!(xCam_Loading))) then
				{
					switch (xCam_nMode) do
					{
						case 2:	{
									if((((lbCurSel 2005) > 0) && ((lbCurSel 2006) > 0) && ((lbCurSel 2007) == 0)) || (((lbCurSel 2005) > 0) && ((lbCurSel 2006) == 0) && ((lbCurSel 2007) > 0))) then
									{
										xCam_Loading = true;
										sleep 0.1;
										_obj = xCam_Unit_Selected;
										_cdata = [[(getPosATL _obj select 0),(getPosATL _obj select 1),(xCam_Key_Para select 3)],(xCam_Key_Para select 4)];
										_obj setVariable ["xCamVehData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];
										if((lbCurSel 2007) == 0) then
										{
											xCam_Veh_Array pushback _obj;
											if((lbsize 2007) == 0) then {_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0]};
											_index = lbAdd [2007, format["%1",(typeof _obj)]];
											lbSetData [2007, _index, (typeof _obj)];
											lbsetcolor[2007, _index, ((cXam_Color_Array select 7) select 0)];
											if((lbCurSel 2006) == 0) then
											{
												if(count xCam_Temp_Data == 2) then {_pic = (xCam_Temp_Data select 1)} else {_pic = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
											}
											else
											{
												_pic = lbPicture [2006, (lbCurSel 2006)];
											};
											lbSetPicture [2007, _index,_pic];
											lbSetPictureColor [2007, _index, ((cXam_Color_Array select 36) select 0)];
											_obj setVariable ["xCamPicData",_pic,false];
											xCam_Temp_Data = [(typeof _obj),_pic];
											lbSetTooltip [2007, _index, _obj];
										}
										else
										{
											lbSetCurSel [2007, 0];
										};
										_temp = createVehicle [(typeof _obj), [0,0,0], [], 0, "CAN_COLLIDE"];
										if(!(xCam_Sim)) then {_temp allowDamage false;_temp enableSimulation false};
										xCam_Temp_Created = _temp;
										_temp setdir (xCam_Key_Para select 4);
										
										switch (xCam_Box_Dir select 0) do
										{
											case 0:	{
														_temp setPosATL [((_obj modelToWorld [0,(((boundingBoxReal _obj select 1) select 1) * 2),0]) select 0),((_obj modelToWorld [0,(((boundingBoxReal _obj select 1) select 1) * 2),0]) select 1),0 + (xCam_Key_Para select 3)];
													};
											case 1:	{
														_temp setPosATL [((_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * 2),0,0]) select 0),((_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * 2),0,0]) select 1),0 + (xCam_Key_Para select 3)];
													};
											case 2:	{
														_temp setPosATL [((_obj modelToWorld [0,-(((boundingBoxReal _obj select 1) select 1) * 2),0]) select 0),((_obj modelToWorld [0,-(((boundingBoxReal _obj select 1) select 1) * 2),0]) select 1),0 + (xCam_Key_Para select 3)];
													};
											case 3:	{
														_temp setPosATL [((_obj modelToWorld [-(((boundingBoxReal _obj select 1) select 0) * 2),0,0]) select 0),((_obj modelToWorld [-(((boundingBoxReal _obj select 1) select 0) * 2),0,0]) select 1),0 + (xCam_Key_Para select 3)];
													};
											Default {};
										};
										xCam_Unit_Selected = _temp;
										xCam_Loading = false;
									};
								};
						case 3:	{
									if(!(xCam_Cur_Obj_Group == "")) then
									{
										if(!(isNull xCam_Unit_Selected)) then
										{
											if(!(xCam_Loading)) then
											{
												xCam_Loading = true;
												if(xCam_Create_List == 0) then {_list = 2106} else {_list = 4005};
												sleep 0.01;
												_obj = xCam_Unit_Selected;
												if(!(format["%1",(_obj getvariable "xCamModData")] in ["<null>","any"])) then
												{
													_model = (_obj getvariable "xCamModData");_pic = (_obj getvariable "xCamPicData");
													if(((lbCurSel 2107) == 0) || ((lbsize 2107) == 0)) then
													{
														if(format["%1",(_obj getvariable "xCamPreId")] in ["<null>","any"]) then {_pID = format["%1",[0] call xCam_fGetNextGroup]} else {_pID = (_obj getvariable "xCamPreId")};
														_obj setVariable ["xCamPreId",_pID,false];
														_cdata = [[((getPosATL _obj) select 0),((getPosATL _obj) select 1),(xCam_Key_Para select 3)] call KK_fPositionToString,(xCam_Key_Para select 4),xCam_Cur_Obj_Group];
														if(xCam_Asl_Mode == 0) then {_obj setVariable ["xCamAslVal","-100",false]} else {_obj setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false]};
														if(xCam_Slo) then {_obj setVariable ["xCamSlopeVal","1",false]} else {_obj setVariable ["xCamSlopeVal","0",false]};
														_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamOldData",format["%1",_cdata],false];
														_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamSimMode","1",false];
														if(format["%1",(_obj getvariable "xCamFirstData")] in ["<null>","any"]) then
														{
															_obj setVariable ["xCamFirstData",format["%1",_cdata],false];
															_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_obj getvariable "xCamScaleVal")),(call compile (_obj getvariable "xCamAslVal")),(call compile (_obj getvariable "xCamPitchVal"))]],false];
															if(format["%1",(_obj getvariable "xCamFirstType")] in ["<null>","any"]) then {_obj setVariable ["xCamFirstType",format["%1",(typeof _obj)],false]};
														};
														xCam_Copied_Objects pushback _obj;
													}
													else
													{
														if(!(format["%1",(_obj getvariable "xCamPreId")] in ["<null>","any"])) then {_pID = (_obj getvariable "xCamPreId")} else {_pID = format["%1",[0] call xCam_fGetNextGroup];_obj setVariable ["xCamPreId",_pID,false]};
														lbSetCurSel [2107, 0];
														sleep 0.3;
													};
													sleep 0.01;
													_temp = createVehicle [(typeof _obj), [0,0,0], [], 0, "NONE"];
													if(!(xCam_Sim)) then {_temp allowDamage false;_temp enableSimulation false};
													if(!(format["%1",(_obj getvariable "xCamScaleVal")] in ["<null>","any"])) then {_temp setVariable ["xCamScaleVal",(_obj getvariable "xCamScaleVal"),false]} else {_obj setVariable ["xCamScaleVal","1",false]};
													if(!(format["%1",(_obj getvariable "xCamPitchVal")] in ["<null>","any"])) then {_temp setVariable ["xCamPitchVal",(_obj getvariable "xCamPitchVal"),false]} else {_obj setVariable ["xCamPitchVal","[0,0,0]",false]};
													if(!(format["%1",(_obj getvariable "xCamSimMode")] in ["<null>","any"])) then {_temp setVariable ["xCamSimMode",(_obj getvariable "xCamSimMode"),false]} else {_obj setVariable ["xCamSimMode","1",false]};
													_temp setVariable ["xCamPreId",_pID,false];_temp setVariable ["xCamModData",_model,false];_temp setVariable ["xCamPicData",_pic,false];
													xCam_Temp_Created = _temp;
													xCam_Key_Para set[4, ((xCam_Key_Para select 4) + (xCam_Automatic_Values select 0))];
													_temp setdir (xCam_Key_Para select 4);
													switch (xCam_Box_Dir select 0) do
													{
														case 0:	{
																	// north
																	if(xCam_Asl_Mode > 0) then 
																	{
																		xCam_Asl_Value = xCam_Asl_Value + (xCam_Automatic_Values select 3);
																		_temp setPosASL [((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) + (xCam_Automatic_Values select 2),0]) select 1),xCam_Asl_Value];
																	} 
																	else 
																	{
																		xCam_Key_Para set[3,((xCam_Key_Para select 3) + (xCam_Automatic_Values select 3))];
																		_temp setPosATL [((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) + (xCam_Automatic_Values select 2),0]) select 1),0 + (xCam_Key_Para select 3)];
																	};
																};
														case 1:	{
																	// east
																	if(xCam_Asl_Mode > 0) then 
																	{
																		xCam_Asl_Value = xCam_Asl_Value + (xCam_Automatic_Values select 3);
																		_temp setPosASL [((_obj modelToWorld [((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 1),xCam_Asl_Value];
																	} 
																	else 
																	{
																		xCam_Key_Para set[3,((xCam_Key_Para select 3) + (xCam_Automatic_Values select 3))];
																		_temp setPosATL [((_obj modelToWorld [((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 1),0 + (xCam_Key_Para select 3)];
																	};
																};
														case 2:	{
																	// south
																	if(xCam_Asl_Mode > 0) then 
																	{
																		xCam_Asl_Value = xCam_Asl_Value + (xCam_Automatic_Values select 3);
																		_temp setPosASL [((_obj modelToWorld [0 - (xCam_Automatic_Values select 1),-((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) - (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 - (xCam_Automatic_Values select 1),-((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) - (xCam_Automatic_Values select 2),0]) select 1),xCam_Asl_Value];
																	} 
																	else 
																	{
																		xCam_Key_Para set[3,((xCam_Key_Para select 3) + (xCam_Automatic_Values select 3))];
																		_temp setPosATL [((_obj modelToWorld [0 - (xCam_Automatic_Values select 1),-((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) - (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 - (xCam_Automatic_Values select 1),-((((boundingBoxReal _obj select 1) select 1) * 2) * (xCam_BB_Values select 1)) - (xCam_Automatic_Values select 2),0]) select 1),0 + (xCam_Key_Para select 3)];
																	};
																};
														case 3:	{
																	// west
																	if(xCam_Asl_Mode > 0) then 
																	{
																		xCam_Asl_Value = xCam_Asl_Value + (xCam_Automatic_Values select 3);
																		_temp setPosASL [((_obj modelToWorld [-((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) - (xCam_Automatic_Values select 1),0 - (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [-((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) - (xCam_Automatic_Values select 1),0 - (xCam_Automatic_Values select 2),0]) select 1),xCam_Asl_Value];
																	} 
																	else 
																	{
																		xCam_Key_Para set[3,((xCam_Key_Para select 3) + (xCam_Automatic_Values select 3))];
																		_temp setPosATL [((_obj modelToWorld [-((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) - (xCam_Automatic_Values select 1),0 - (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [-((((boundingBoxReal _obj select 1) select 0) * 2) * (xCam_BB_Values select 0)) - (xCam_Automatic_Values select 1),0 - (xCam_Automatic_Values select 2),0]) select 1),0 + (xCam_Key_Para select 3)];
																	};
																};
														case 4:	{
																	// down
																	if(xCam_Asl_Mode > 0) then 
																	{
																		xCam_Asl_Value = xCam_Asl_Value - (((((boundingBoxReal _temp select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1)) - (xCam_Automatic_Values select 3));
																		_temp setPosASL [((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 1),xCam_Asl_Value];
																	}
																	else
																	{
																		xCam_Key_Para set[3,((xCam_Key_Para select 3) - (((((boundingBoxReal _temp select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1)) - (xCam_Automatic_Values select 3)))];
																		_temp setPosATL [((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 1),0 + (xCam_Key_Para select 3)];
																	};
																};
														case 5:	{
																	// up
																	if(xCam_Asl_Mode > 0) then 
																	{
																		xCam_Asl_Value = xCam_Asl_Value + (((((boundingBoxReal _temp select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1)) - (xCam_Automatic_Values select 3));
																		_temp setPosASL [((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 1),xCam_Asl_Value];
																	}
																	else
																	{
																		xCam_Key_Para set[3,((xCam_Key_Para select 3) + (((((boundingBoxReal _temp select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1)) + (xCam_Automatic_Values select 3)))];
																		_temp setPosATL [((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 0),((_obj modelToWorld [0 + (xCam_Automatic_Values select 1),0 + (xCam_Automatic_Values select 2),0]) select 1),0 + (xCam_Key_Para select 3)];
																	};

																};
														Default {};
													};
													_temp setVariable ["xCamTempData",format["%1",[[((getPosATL _temp) select 0),((getPosATL _temp) select 1),(xCam_Key_Para select 3)] call KK_fPositionToString,(xCam_Key_Para select 4),((ATLtoASL (getPosATL _temp)) select 2)]],false];
													if(!(isNull xCam_BB_Object)) then {xCam_BB_Object = _temp};
													xCam_Unit_Selected = _temp;
													xCam_Loading = false;
												};
											};
										};
									}
									else
									{
										[0,1] spawn xCam_fMessageBox;
									};
								};
						Default {};
					};
				};
			};
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);