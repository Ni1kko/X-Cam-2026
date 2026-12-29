disableSerialization;

private ["_obj","_objData","_i","_c","_proj","_model","_pic","_data","_type","_entry","_action"];

_obj = objNull;_objData = [];_i = 0;_c = 0;_proj = "";_obj = objNull;_model = "";_pic = "";_data = [];_type = "";_entry = "";_action = true;

if(!(xCam_Searching)) then
{
	xCam_Searching = true;
	switch (xCam_nMode) do
	{
		case 2:	{
					// no function
				};
		case 3:	{
					if(!(isNull xCam_Nearest_Object)) then
					{
						if(xCam_Nearest_Object in xCam_Selected_Objects) then
						{
							xCam_Ref_Obj = xCam_Nearest_Object;
							if(((xCam_Visual_Val select 5) select 0) == 1) then
							{
								xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
								if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
							}
							else
							{
								xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
							};
						}
						else
						{
							if(!(xCam_Unit_Selected == xCam_Logic)) then
							{
								if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									[xCam_Unit_Selected,xCam_Nearest_Object] spawn xCam_fReplaceObject;
								};
							}
							else
							{
								if(count xCam_Selected_Objects > 0) then
								{
									ctrlshow [2750, true];ctrlenable [2750, true];
									{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
									ctrlSetText[2027, " Replacing objects ..."];
									{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
									if(!(format["%1",(xCam_Nearest_Object getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_type = (typeof xCam_Nearest_Object);
										_pic = (xCam_Nearest_Object getvariable "xCamPicData");
										_model = (xCam_Nearest_Object getvariable "xCamModData");
									}
									else
									{
										_obj = xCam_Nearest_Object;
										_model = [str(_obj),0] call xCam_fGetString;
										_entry = ["xCam\xCamP3D", _model, "_val", "STRING"] call iniDB_read;
										if(str(inidb_errno) == "true") then
										{
											_data = (call compile _entry);
											_type = (_data select 0);_pic = (_data select 1);_model = (_data select 2);
										}
										else
										{
											_action = false;
										};
									};
									if(_action) then
									{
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
												_obj setVariable ["xCamFirstData",(_x getvariable "xCamFirstData")];_obj setVariable ["xCamFirstType",(_x getvariable "xCamFirstType")];
												_obj setVariable ["xCamScaleVal",(_x getvariable "xCamScaleVal"),false];_obj setVariable ["xCamAslVal",(_x getvariable "xCamAslVal"),false];
												_obj setVariable ["xCamPitchVal",(_x getvariable "xCamPitchVal"),false];_obj setVariable ["xCamSlopeVal",(_x getvariable "xCamSlopeVal"),false];_obj setVariable ["xCamSimMode",(_x getvariable "xCamSimMode"),false];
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
									}
									else
									{
										[80,1] spawn xCam_fMessageBox;
									};
									xCam_Ref_Obj = (xCam_Selected_Objects select 0);
									ctrlshow [2750, false];ctrlenable [2750, false];
									{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
									{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								}
								else
								{
									[24,1] spawn xCam_fMessageBox;
								};
							};
						};
					};
				};
		Default {};
	};
	xCam_Searching = false;
};