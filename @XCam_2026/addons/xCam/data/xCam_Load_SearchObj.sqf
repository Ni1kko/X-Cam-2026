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
	if(!((ctrlText 4402) in ["Class filter","Filter type"])) then
	{
		if((lbCurSel 4405) > 0) then
		{
			xCam_Create_List = 1;
			if((count xCam_PreSelected_Objects == 0) && (count xCam_Selected_Objects == 0)) then
			{
				if((lbCurSel 2107) > 0) then
				{
					lbSetCurSel [2107, 0];
					sleep 0.1;
				};
				if(xCam_Unit_Selected == xCam_Logic) then
				{
					_type = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 0)];
					_pic = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 1)];
					_model = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 2)];
					_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];
					if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
					_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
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
						_type = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 0)];
						_pic = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 1)];
						_model = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 2)];
						_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];
						if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
						_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
						xCam_Temp_Created = _unit;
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
						_type = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 0)];
						_pic = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 1)];
						_model = format["%1",((call compile (lbData[4405, lbCurSel 4405])) select 2)];
						_unit = xCam_Unit_Selected;
						xCam_Logic setposATL (getPosATL _unit);
						xCam_Unit_Selected = xCam_Logic;
						if(!(_unit == xCam_Logic)) then {deletevehicle _unit};
						sleep 0.1;
						_unit = createVehicle [_type, (getPosATL xCam_Logic), [], 0, "NONE"];
						if(!(xCam_Sim)) then {_unit allowDamage false;_unit enableSimulation false};
						_unit setVariable ["xCamModData",_model,false];_unit setVariable ["xCamPicData",_pic,false];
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
			}
			else
			{
				[30,1] spawn xCam_fMessageBox;
			};
		}
		else
		{
			_unit = xCam_Unit_Selected;
			if(!(_unit == xCam_Logic)) then {xCam_Unit_Selected = xCam_Logic;if(format["%1",(_unit getvariable "xCamObjData")] in ["<null>","any"]) then {deletevehicle _unit;xCam_Temp_Created = objNull}};
		};
	}
	else
	{
		if((ctrlText 4402) == "Filter type") then
		{
			if((lbCurSel 4405) > 0) then
			{
				xCam_Filter_ID = ((lbCurSel 4405) - 1);
				[4] execVM "\xCam\xCam\data\xCam_Press_Search.sqf";
			};
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	