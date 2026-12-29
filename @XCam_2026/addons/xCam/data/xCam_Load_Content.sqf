//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_value","_code","_action","_string","_obj"];

_i = 0;_value = 0;_code = "";_action = true;_string = "";_obj = objNull;

switch (xCam_Load_ID) do
{
	case 1:	{
				
			};
	case 2:	{
				if((lbCurSel 3555) > 0) then
				{
					_value = ((lbCurSel 3555) - 1);
					xCam_Button_Layer set[1, _value];
					xCam_Button_Array2 = [(xCam_Button_Layer select 1)] call xCam_fLoadSglDef2;
					{
						ctrlSetText	[(((xCam_Button_Array2 select _x) select 0) select 1),(((xCam_Button_Array2 select _x) select 1) select 0)];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array2 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array2 select _x) select 0) select 0);
					}	foreach [1,2,3,4,5,6,7,8];
				};
			};
	case 3:	{
				xCam_Data_Type = 0;
				[] spawn xCam_fSwitchData;
				if((lbCurSel 3555) > 0) then
				{
					_value = ((lbCurSel 3555) - 1);
					xCam_Button_Layer set[2, _value];
					xCam_Button_Array3 = [(xCam_Button_Layer select 2)] call xCam_fLoadSglDef3;
					{
						ctrlSetText	[(((xCam_Button_Array3 select _x) select 0) select 1),(((xCam_Button_Array3 select _x) select 1) select 0)];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array3 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array3 select _x) select 0) select 0);
					}	foreach [1,2,3,4,5,6,7,8];
				};
			};
	case 4:	{
				if((lbCurSel 3555) > 0) then
				{
					_value = ((lbCurSel 3555) - 1);
					xCam_Button_Layer set[3, _value];
					xCam_Button_Array4 = [(xCam_Button_Layer select 3)] call xCam_fLoadSglDef4;
					{
						ctrlSetText	[(((xCam_Button_Array4 select _x) select 0) select 1),(((xCam_Button_Array4 select _x) select 1) select 0)];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array4 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array4 select _x) select 0) select 0);
					}	foreach [1,2,3,4];
				};
			};
	case 5:	{
				if((lbCurSel 3555) > 0) then
				{
					_value = ((lbCurSel 3555) - 1);
					xCam_Button_Layer set[4, _value];
					xCam_Button_Array5 = [(xCam_Button_Layer select 4)] call xCam_fLoadSglDef5;
					{
						ctrlSetText	[(((xCam_Button_Array5 select _x) select 0) select 1),(((xCam_Button_Array5 select _x) select 1) select 0)];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array5 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array5 select _x) select 0) select 0);
					}	foreach [1,2,3,4];
				};
			};
	case 6:	{
				if((lbCurSel 3505) > 0) then
				{
					xCam_Color_Active = (lbData[3505, lbCurSel 3505]);
					[(lbData[3505, lbCurSel 3505])] execVM "\xCam\xCam\data\xCam_Load_Color.sqf";
					
					_value = ["xCam\xCamSettings", "Defaultcolor"] call iniDB_deletesection;

					if(_value) then
					{
						_value = ["xCam\xCamSettings", "Defaultcolor", "idx_0", xCam_Color_Active] call iniDB_write;
					};
				};
			};
	case 7:	{
				if((lbCurSel 3505) > 0) then
				{
					_string = (lbText[3505, lbCurSel 3505]);
					if(xCam_Unit_Selected == xCam_Logic) then
					{
						_obj = createVehicle [_string, (getPosATL xCam_Logic), [], 0, "NONE"];
						_obj setposATL (getPosATL xCam_Logic); 
						if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
						xCam_Temp_Created = _obj;_obj setVectorUp [0,0,1];
						if(((boundingBoxReal _obj select 1) select 2) > 0) then
						{
							xCam_Unit_Selected = _obj;
						}
						else
						{
							deletevehicle _obj;xCam_Temp_Created = objNull;
						};
					}
					else
					{
						_obj = xCam_Unit_Selected;
						xCam_Logic setposATL (getPosATL _obj);
						xCam_Unit_Selected = xCam_Logic;
						if(!(_obj == xCam_Logic)) then {deletevehicle _obj};
						sleep 0.1;
						_obj = createVehicle [_string, (getPosATL xCam_Logic), [], 0, "NONE"];
						_obj setposATL (getPosATL xCam_Logic); 
						if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
						xCam_Temp_Created = _obj;
						_obj setVectorUp [0,0,1];
						if(((boundingBoxReal _obj select 1) select 2) > 0) then
						{
							xCam_Unit_Selected = _obj;
						}
						else
						{
							deletevehicle _obj;xCam_Temp_Created = objNull;
						};
					};
				}
				else
				{
				
				};
			};
	Default {};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);