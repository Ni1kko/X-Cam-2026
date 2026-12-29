//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_rdm","_data","_i","_c","_a","_index","_entry","_scr","_cData"];

_obj = objNull;_rdm = 0;_data = [];_i = 1;_c = 0;_index = 0;_entry = objNull;_scr = "";_a = 0;_cData = [];

if(!(xCam_Cur_Obj_Group == "")) then
{
	if((count xCam_Selected_Objects == 0) && (count xCam_Vis_Array == 0)) then
	{
		if(!(isNull xCam_Unit_Selected))  then
		{
			ctrlshow [2750, true];ctrlenable [2750, true];
			switch (xCam_nMode) do
			{
				case 1:	{
							if(count xCam_Selected_Objects == 0) then
							{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									if(count (crew xCam_Unit_Selected) > 0) then
									{
										xCam_Logic setpos (position xCam_Unit_Selected);
										xCam_Mouse_Object = (vehicle xCam_Unit_Selected);
										xCam_Unit_Selected = objNull;
									}
									else
									{
										xCam_Logic setpos (position xCam_Unit_Selected);
										xCam_Mouse_Object = xCam_Unit_Selected;
										xCam_Unit_Selected = objNull;
									};
								};
							};
						};
				case 2:	{
							if(count xCam_Selected_Objects == 0) then
							{
								if(!(xCam_Unit_Selected == xCam_Logic)) then
								{
									if((lbCurSel 2005) > 0) then
									{
										xCam_Logic setpos (position xCam_Unit_Selected);
										xCam_Mouse_Object = xCam_Unit_Selected;
										xCam_Unit_Selected = xCam_Logic;
									}
									else
									{
										if((lbCurSel 2007) > 0) then
										{
											xCam_Logic setpos (position xCam_Unit_Selected);
											xCam_Mouse_Object = xCam_Unit_Selected;
											xCam_Unit_Selected = xCam_Logic;
										}
										else
										{
											hintc "Not possible with map objects.";
											ctrlshow [2750, false];ctrlenable [2750, false];
										};
									};
								};
							};
						};
				case 3:	{
							if(count _this == 1) then
							{
								_obj = xCam_Unit_Selected;
								xCam_Logic setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0];
								xCam_Unit_Selected = xCam_Logic;
								[(_this select 0)] spawn xCam_fStartSingle;
								xCam_Object_Refresh = false;
							}
							else
							{
								if(xCam_Unit_Selected == xCam_Logic) then
								{
									if(!(isNull xCam_Nearest_Object)) then
									{
										_obj = xCam_Nearest_Object;
										if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
										{
											if(!(format["%1",(_obj getvariable "xCamProName")] == xCam_Cur_Pro_Name)) then
											{
												[_obj,1] spawn xCam_fSwitchProject;
											}	
											else
											{
												[_obj] spawn xCam_fStartSingle;
											};
										};
									};
								}
								else
								{
									if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
									{
										xCam_Logic setposATL (getPosATL xCam_Unit_Selected);
										xCam_Mouse_Object = xCam_Unit_Selected;
										xCam_Unit_Selected = objNull;
										_type = (typeof xCam_Mouse_Object);xCam_Brush_Typ = 5;
										[_type] execVM "\xCam\xCam\data\xCam_Show_Single.sqf";xCam_Nearest_Object = objNull;
									}
									else
									{
										_obj = xCam_Unit_Selected;
										_scr = [0,57,0,0,0,1,0,1] spawn xCam_fKeyControl;
										waituntil {scriptdone _scr};
										[_obj] spawn xCam_fStartSingle;
									};
								};
							};
						};
				Default {};
			};
		};
	}
	else
	{
		if((count xCam_Selected_Objects > 1) || (count xCam_Vis_Array > 1)) then
		{
			if(count xCam_Selected_Objects > 1) then {xCam_Multi_Objects = [0] call xCam_fCreateMulti} else {xCam_Multi_Objects = [1] call xCam_fCreateMulti};
			if(count xCam_Multi_Objects > 1) then
			{
				if(count xCam_Vis_Array > 1) then
				{
					xCam_Vis_Array = [];
					_scr = [xCam_Multi_Objects,0] spawn xCam_fTempFavorite;
				}
				else
				{
					_data = xCam_Multi_Objects select (random ((count xCam_Multi_Objects) - 1));
					_obj = createVehicle [(_data select 0), (getPosATL xCam_Logic), [], 0, "NONE"];
					if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
					_obj setVariable ["xCamPicData",(_data select 1),false];
					_obj setVariable ["xCamModData",(_data select 2),false];
					xCam_Temp_Created = _obj;
					_obj setVectorUp [0,0,1];
					xCam_Mouse_Object = _obj;
					xCam_Unit_Selected = objNull;
				};
			};
		}
		else
		{
			if(count xCam_Selected_Objects == 1) then
			{
				if(!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
				{
					_unit = (xCam_Selected_Objects select 0);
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
		};
	};
	if(count _this == 0) then {xCam_Object_Refresh = true};
}
else
{
	[0,1] spawn xCam_fMessageBox;
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);