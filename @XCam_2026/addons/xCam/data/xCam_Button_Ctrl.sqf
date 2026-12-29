//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_btn","_xcord","_ycord","_ctrl","_mode","_pos","_obj","_cdata","_temp","_data","_pic","_model","_list","_dir","_index","_c","_unit","_scr"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_obj = objNull;_temp = objNull;_pic = "";_model = "";_unit = objNull;
_pos = position player;_ycord = _this select 3;_mode = _this select 4;_cdata = [];_data = [];_list = 0;_dir = 0;_index = 0;_c = 0;_scr = "";

if(_btn == 1) then
{
	if(_mode == 1) then
	{
		if((xCam_Mouse_Para select 0) == 0) then
		{
			xCam_Mouse_Para set [0,1];
			xCam_Mouse_Para set [1,_xcord];
			xCam_Mouse_Para set [2,_ycord];
		};
	}
	else
	{
		if((xCam_Mouse_Para select 0) == 1) then
		{
			xCam_Mouse_Para set [0,0];
		};
	};
}
else
{
	if(_mode == 3) then
	{
		if(xCam_All_UI_Visible) then
		{
			if(isNull xCam_Mouse_Object) then
			{
				xCam_PreSelected_Objects = [];xCam_Pre_Vis = [];
				switch (xCam_nMode) do
				{
					case 2:	{if(!(isNull xCam_Nearest_Object)) then {[xCam_Nearest_Object] call xCam_fFindVehicle}};
					case 3:	{
								if(count xCam_Selected_Objects == 0) then
								{
									if(!(isNull xCam_Nearest_Object)) then
									{
										_obj = xCam_Nearest_Object;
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
									}
									else
									{
										if((xCam_Unit_Selected == xCam_Logic) && (xCam_Brush_Typ == 0)) then
										{
											[] execVM "\xCam\xCam\data\Keys\xCam_Key_Return.sqf";
										};
									};
								}
								else
								{
									if(count xCam_Selected_Objects == 1) then
									{
										if(!(isNull xCam_Nearest_Object)) then
										{
											if(!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
											{
												_unit = (xCam_Selected_Objects select 0);lbSetCurSel [4217, 0];
												if(!(format["%1",(_unit getvariable "xCamProName")] == "<null>")) then
												{
													_data = call compile (_unit getvariable "xCamObjData");
													_data set[0,[((getPosATL _unit) select 0),((getPosATL _unit) select 1),((getPosATL _unit) select 2)] call KK_fPositionToString];
													_data set[1, (direction _unit)];
													_unit setVariable ["xCamObjData",format["%1",_data],false];
												};
												_obj = xCam_Nearest_Object;xCam_Selected_Objects = [_obj];xCam_Ref_Obj = _obj;
												if(!(format["%1",(_obj getvariable "xCamProName")] == xCam_Cur_Pro_Name)) then
												{
													[_obj,0] spawn xCam_fSwitchProject;
												}
												else
												{
													[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
												};
											}
											else
											{
												[81,1] spawn xCam_fMessageBox;
											};
										};
									}
									else
									{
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
												[xCam_Ref_Obj] call xCam_fCheckASL;
											}
											else
											{
												_obj = xCam_Nearest_Object;
												_scr = [0,57,0,0,0,1,0] spawn xCam_fKeyControl;
												waituntil {scriptdone _scr};
												[_obj] spawn xCam_fSelectObjGrp;
											};
										};
									};
								};
								xCam_Object_Refresh = true;
							};
					Default {};
				};
			};
		};
	}
	else
	{
		if(_mode == 1) then
		{
			if(count xCam_Selected_Objects == 0) then {if(xCam_Selection_mode == 1) then {xCam_Selection_mode = 2}};
			if(xCam_All_UI_Visible) then
			{
				if(!(isNull xCam_Mouse_Object)) then
				{
					switch (xCam_nMode) do
					{
						case 1:	{
									xCam_Unit_Selected = xCam_Logic;
									xCam_Group_Selected = grpNull;
									xCam_Key_Para set[3,0];lbclear 2001;
									xCam_Mouse_Object = objNull;
								};
						case 2:	{
									_obj = xCam_Mouse_Object;
									_cdata = [[(getPosATL _obj select 0),(getPosATL _obj select 1),(xCam_Key_Para select 3)],(xCam_Key_Para select 4)];
									_obj setVariable ["xCamVehData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];
									if((lbCurSel 2007) > 0) then
									{
										xCam_Unit_Selected = xCam_Logic;
										xCam_Mouse_Object = objNull;
										lbSetCurSel [2007, 0];
									}
									else
									{
										if(!(xCam_Loading)) then
										{
											xCam_Loading = true;
											sleep 0.1;
											_temp = createVehicle [(typeof _obj), [0,0,0], [], 0, "CAN_COLLIDE"];
											if(!(xCam_Sim)) then {_temp allowDamage false;_temp enableSimulation false};
											sleep 0.03;
											xCam_Mouse_Object = _temp;
											xCam_Temp_Created = xCam_Mouse_Object;
											if((xCam_Key_Para select 5) == 1) then {xCam_Key_Para set[4, (round (random 360))]};
											xCam_Mouse_Object setdir (xCam_Key_Para select 4);
											xCam_Veh_Array pushback _obj;
											if((lbsize 2007) == 0) then {_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0]};
											_index = lbAdd [2007, format["%1",(typeof _obj)]];
											lbSetData [2007, _index, (typeof _obj)];
											lbsetcolor[2007, _index, ((cXam_Color_Array select 7) select 0)];
											lbSetPicture [2007, _index, lbPicture [2006, (lbCurSel 2006)]];
											lbSetPictureColor [2007, _index, ((cXam_Color_Array select 36) select 0)];
											lbSetTooltip [2007, _index, _obj];
											_obj setVariable ["xCamPicData",lbPicture [2006, (lbCurSel 2006)],false];
											xCam_Temp_Data = [(typeof _obj),lbPicture [2006, (lbCurSel 2006)]];
											xCam_Loading = false;
										};
									};
								};
						case 3:	{
									_obj = xCam_Mouse_Object;
									if(((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 1) == 0)) then
									{
										if(xCam_Select_Vis) then
										{
											_pic = (_obj getvariable "xCamPicData");_model = (_obj getvariable "xCamModData");
											call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
											_cdata = [[((getPosATL _obj) select 0),((getPosATL _obj) select 1),((getPosATL _obj) select 2)] call KK_fPositionToString,(direction _obj),xCam_Cur_Obj_Group];
											_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamOldData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];
											_obj setVariable ["xCamFirstData",format["%1",_cdata],false];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,false];_obj setVariable ["xCamFirstType",format["%1",(typeof _obj)],false];
											_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_obj getvariable "xCamScaleVal")),(call compile (_obj getvariable "xCamAslVal")),(call compile (_obj getvariable "xCamPitchVal"))]],false];
											_obj setVariable ["xCamOldValue",format["%1",[(call compile (_obj getvariable "xCamScaleVal")),(call compile (_obj getvariable "xCamAslVal")),(call compile (_obj getvariable "xCamPitchVal"))]],false];
											if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
											_index = lbAdd [2107, (typeof _obj)];lbSetData [2107, _index, (typeof _obj)];
											lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
											lbSetPictureColor [2007, _index, ((cXam_Color_Array select 36) select 0)];
											lbSetPicture [2107, _index, _pic];
											lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
											[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
										};
									};
									if((xCam_Mouse_Para select 4) == 0) then {xCam_Mouse_Para set [4,1];xCam_Mouse_Para set [5,_xcord];xCam_Mouse_Para set [6,_ycord]};
									xCam_Mouse_Para set [5,_xcord];xCam_Mouse_Para set [6,_ycord];xCam_Brush_Repeat = 1;
								};
						Default {};
					};
					if(xCam_Brush_Typ == 0) then {ctrlshow [2750, false];ctrlenable [2750, false]};
				}
				else
				{
					if((xCam_nMode) == 1) then
					{
						if(!(isNull xCam_Nearest_Object)) then 
						{
							[xCam_Nearest_Object] call xCam_fFindUnit;
						}
						else
						{
							if((xCam_Mouse_Para select 4) == 0) then {xCam_Mouse_Para set [4,1];xCam_Mouse_Para set [5,_xcord];xCam_Mouse_Para set [6,_ycord]};
							xCam_Mouse_Para set [5,_xcord];xCam_Mouse_Para set [6,_ycord];
						};
					}
					else
					{
						if((xCam_Key_Para select 1) == 1) then
						{
							if(!(isNull xCam_Nearest_Object)) then
							{
								if(xCam_Unit_Selected == xCam_Logic) then
								{
									if(count xCam_Selected_Objects == 0) then
									{
										if((xCam_Key_Para select 0) == 0) then
										{
											if(count xCam_Pre_Vis == 0) then
											{
												if(!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] in ["<null>","any"])) then
												{
													if(!(xCam_Nearest_Object in xCam_PreSelected_Objects)) then
													{
														xCam_PreSelected_Objects pushback xCam_Nearest_Object;
													}
													else
													{
														xCam_PreSelected_Objects = xCam_PreSelected_Objects - [xCam_Nearest_Object];
													};
												};
											};
										}
										else
										{
											if(count xCam_Selected_Objects == 0) then
											{
												if(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] in ["<null>","any"]) then
												{
													if(!(xCam_Nearest_Object in xCam_Pre_Vis)) then
													{
														if((count xCam_Pre_Vis) == 0) then {xCam_Select_Vis = true};
														xCam_Pre_Vis pushback xCam_Nearest_Object;
													}
													else
													{
														xCam_Pre_Vis = xCam_Pre_Vis - [xCam_Nearest_Object];
													};
												};
											};
										};
									};
								};
							};
						};
						if((xCam_Mouse_Para select 4) == 0) then {xCam_Mouse_Para set [4,1]};
						xCam_Mouse_Para set [5,_xcord];xCam_Mouse_Para set [6,_ycord];
						if(!(xCam_Select_Vis)) then
						{
							if(((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 1) == 0)) then {if(count xCam_Selected_Objects > 0) then {[(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),1] spawn xCam_fMoveObjects}};
						};
					};
				};
			};
		}
		else
		{
			if((xCam_Mouse_Para select 4) == 1) then {xCam_Mouse_Para set [4,0];xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0]};
			if(xCam_Selection_mode == 2) then {xCam_Selection_mode = 3};
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);