//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_array","_old","_new","_type","_pic","_model","_entry","_action","_i","_c","_data","_index","_proj","_old","_rtype"];

_mode = _this select 0;_old = objNull;_new = objNull;_type = "";_data = [];_index = 0;_i = 0;_c = 0;_pic = "";_model = "";_entry = [];_action = true;_proj = [];_array = [];_rtype = "";

switch (_mode) do
{
	case "Replace all objects":		{
										xCam_Button_Action = 0;xCam_LB_Action = false;
										{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
										ctrlshow [1051, true];ctrlenable [1051, true];
										{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
										ctrlSetText[2027, " Replace objects"];ctrlSetText[1504, format[" Please wait ...",(count xCam_Selected_Objects)]];
										{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
										sleep 0.1;
										if(xCam_Unit_Selected == xCam_Logic) then
										{
											if(count xCam_Multi_Objects > 0) then
											{
												lbclear 2107;
												_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0];
												
												for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
												{
													_old = ((call compile xCam_Cur_Obj_Group) select _i);
													if(!(format["%1",(_old getvariable "xCamObjData")] in ["<null>","any"])) then
													{
														_entry = xCam_Multi_Objects select (random ((count xCam_Multi_Objects) - 1));
														_type = (_entry select 0);_model = (_entry select 2);_pic = (_entry select 1);
														
														_data = call compile (_old getvariable "xCamObjData");
														_new = createVehicle [_type,(call compile (_data select 0)), [], 0, "NONE"];
														if((call compile (_old getvariable "xCamAslVal")) == -100) then
														{
															_new setposATL (call compile (_data select 0));_new setdir (_data select 1);
														}
														else
														{
															_new setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(call compile (_old getvariable "xCamAslVal"))];_new setdir (_data select 1);
														};
														if(!(xCam_Sim)) then {_new allowDamage false;_new enableSimulation false};
														_new setVariable ["xCamObjData",(_old getvariable "xCamObjData"),false];_new setVariable ["xCamCreated","1",false];_new setVariable ["xCamProName",(_old getvariable "xCamProName"),false];
														_new setVariable ["xCamOldData",(_old getvariable "xCamOldData"),false];_new setVariable ["xCamPicData",_pic,false];_new setVariable ["xCamModData",_model,false];
														_new setVariable ["xCamFirstData",(_old getvariable "xCamFirstData")];_new setVariable ["xCamFirstType",(_old getvariable "xCamFirstType")];
														_new setVariable ["xCamScaleVal",(_old getvariable "xCamScaleVal"),false];_new setVariable ["xCamAslVal",(_old getvariable "xCamAslVal"),false];
														_new setVariable ["xCamPitchVal",(_old getvariable "xCamPitchVal"),false];_new setVariable ["xCamSlopeVal",(_old getvariable "xCamSlopeVal"),false];_new setVariable ["xCamSimMode",(_old getvariable "xCamSimMode"),false];
														_new setVariable ["xCamFirstValue",format["%1",[(call compile (_old getvariable "xCamScaleVal")),(call compile (_old getvariable "xCamAslVal")),(call compile (_old getvariable "xCamPitchVal"))]],false];
														_new setVariable ["xCamOldValue",format["%1",[(call compile (_old getvariable "xCamScaleVal")),(call compile (_old getvariable "xCamAslVal")),(call compile (_old getvariable "xCamPitchVal"))]],false];
														if(!(format["%1",(_old getvariable "xCamPreId")] in ["<null>","any"])) then {_new setVariable ["xCamPreId",(_old getvariable "xCamPreId"),false]};
														
														_array pushback _new;
														
														_index = lbAdd [2107, _type];lbSetData [2107, _index, _type];
														lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
														lbSetPicture [2107, _index, _pic];
														lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
														lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _new),(_new getvariable "xCamScaleVal"),(_new getvariable "xCamPitchVal"),(_new getvariable "xCamAslVal")]];
														
														ctrlSetText[2027, format[" Replacing objects ... %1",_i]];
														ctrlSetText[1504, str(_new)];
														deletevehicle _old;
													};
												};
												call compile format["%1 = _array",xCam_Cur_Obj_Group];
											}
											else
											{
												[114,1] spawn xCam_fMessageBox;
											};
										}
										else
										{
											[30,1] spawn xCam_fMessageBox;
										};
									};
	case "Replace type objects":	{
										xCam_Button_Action = 0;xCam_LB_Action = false;
										{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
										ctrlshow [1051, true];ctrlenable [1051, true];
										{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
										ctrlSetText[2027, " Replace objects"];ctrlSetText[1504, format[" Please wait ...",(count xCam_Selected_Objects)]];
										{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
										sleep 0.1;
										if(!(xCam_Unit_Selected == xCam_Logic)) then
										{
											_rtype = (typeof xCam_Unit_Selected);
											if(count xCam_Multi_Objects > 0) then
											{
												lbclear 2107;
												_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0];
												
												for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
												{
													_old = ((call compile xCam_Cur_Obj_Group) select _i);
													if((typeof _old) == _rtype) then
													{
														if(!(format["%1",(_old getvariable "xCamObjData")] in ["<null>","any"])) then
														{
															_entry = xCam_Multi_Objects select (random ((count xCam_Multi_Objects) - 1));
															_type = (_entry select 0);_model = (_entry select 2);_pic = (_entry select 1);
															
															_data = call compile (_old getvariable "xCamObjData");
															_new = createVehicle [_type,(call compile (_data select 0)), [], 0, "NONE"];
															if((call compile (_old getvariable "xCamAslVal")) == -100) then
															{
																_new setposATL (call compile (_data select 0));_new setdir (_data select 1);
															}
															else
															{
																_new setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(call compile (_old getvariable "xCamAslVal"))];_new setdir (_data select 1);
															};
															if(!(xCam_Sim)) then {_new allowDamage false;_new enableSimulation false};
															_new setVariable ["xCamObjData",(_old getvariable "xCamObjData"),false];_new setVariable ["xCamCreated","1",false];_new setVariable ["xCamProName",(_old getvariable "xCamProName"),false];
															_new setVariable ["xCamOldData",(_old getvariable "xCamOldData"),false];_new setVariable ["xCamPicData",_pic,false];_new setVariable ["xCamModData",_model,false];
															_new setVariable ["xCamFirstData",(_old getvariable "xCamFirstData")];_new setVariable ["xCamFirstType",(_old getvariable "xCamFirstType")];
															_new setVariable ["xCamScaleVal",(_old getvariable "xCamScaleVal"),false];_new setVariable ["xCamAslVal",(_old getvariable "xCamAslVal"),false];
															_new setVariable ["xCamPitchVal",(_old getvariable "xCamPitchVal"),false];_new setVariable ["xCamSlopeVal",(_old getvariable "xCamSlopeVal"),false];_new setVariable ["xCamSimMode",(_old getvariable "xCamSimMode"),false];
															_new setVariable ["xCamFirstValue",format["%1",[(call compile (_old getvariable "xCamScaleVal")),(call compile (_old getvariable "xCamAslVal")),(call compile (_old getvariable "xCamPitchVal"))]],false];
															_new setVariable ["xCamOldValue",format["%1",[(call compile (_old getvariable "xCamScaleVal")),(call compile (_old getvariable "xCamAslVal")),(call compile (_old getvariable "xCamPitchVal"))]],false];
															if(!(format["%1",(_old getvariable "xCamPreId")] in ["<null>","any"])) then {_new setVariable ["xCamPreId",(_old getvariable "xCamPreId"),false]};
															
															call compile format["%1 set[_i, _new]",xCam_Cur_Obj_Group];
															
															_index = lbAdd [2107, _type];lbSetData [2107, _index, _type];
															lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
															lbSetPicture [2107, _index, _pic];
															lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
															lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _new),(_new getvariable "xCamScaleVal"),(_new getvariable "xCamPitchVal"),(_new getvariable "xCamAslVal")]];
															ctrlSetText[2027, format[" Replacing objects ... %1",_i]];
															ctrlSetText[1504, str(_new)];
															deletevehicle _old;
														};
													}
													else
													{
														_index = lbAdd [2107, (typeof _old)];lbSetData [2107, _index, (typeof _old)];
														lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
														lbSetPicture [2107, _index, (_old getvariable "xCamPicData")];
														lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
														lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _old),(_old getvariable "xCamScaleVal"),(_old getvariable "xCamPitchVal"),(_old getvariable "xCamAslVal")]];
														ctrlSetText[2027, format[" Replacing objects ... %1",_i]];
														ctrlSetText[1504, "Searching ..."];
													};
												};
											}
											else
											{
												[114,1] spawn xCam_fMessageBox;
											};
										}
										else
										{
											[113,1] spawn xCam_fMessageBox;
										};
									};
	Default {};
};

ctrlshow [1051, false];ctrlenable [1051, false];ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);