//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_cdata","_a","_scr"];

_obj = objNull;_cdata = [];_a = 0;_scr = "";

//player globalchat str(xCam_nMode);

switch (xCam_nMode) do
{
	case 1:	{
				_obj = xCam_Unit_Selected;
				if(!(isNull xCam_Mouse_Object)) then
				{
					xCam_Key_Para set[3,0];
				};
				xCam_Logic setposATL [((getPosATL xCam_Unit_Selected) select 0),((getPosATL xCam_Unit_Selected) select 1),0];
				xCam_Unit_Selected = xCam_Logic;
				if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
				{
					if(format["%1",xCam_Group_Selected] == "<NULL-group>") then
					{
						xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;
					};
				};
				xCam_Group_Selected = grpNull;xCam_Mouse_Object = objNull;
				lbSetCurSel [2000, 0];
				xCam_DAC_Debug = [];xCam_Script_Debug = [];xCam_Pos_Array = [];xCam_West_Array = [];xCam_East_Array = [];xCam_Guer_Array = [];xCam_Civ_Array = [];
			};
	case 2:	{
				xCam_PreSelected_Objects = [];
				if(!(isNull xCam_Mouse_Object)) then
				{
					_obj = xCam_Mouse_Object;
					xCam_Key_Para set[3,0];
					
				}
				else
				{
					if(!(xCam_Unit_Selected == xCam_Logic)) then
					{
						_obj = xCam_Unit_Selected;
					}
					else
					{
						_obj = xCam_Logic;
					};
				};
				if(!(_obj == xCam_Logic)) then
				{
					if(_obj in (call compile xCam_Cur_Obj_Group)) then
					{
						_cdata = [[(getPosATL _obj select 0),(getPosATL _obj select 1),(xCam_Key_Para select 3)],(xCam_Key_Para select 4)];
						_obj setVariable ["xCamVehData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];
					};
				};
				{lbclear _x} foreach [2001,2002];
				if(isNull xCam_Mouse_Object) then {xCam_Logic setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0]};
				xCam_Unit_Selected = xCam_Logic;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;
				if((lbCurSel 2007) == 0) then {if((!(isNull _obj)) && (!(_obj == xCam_Logic))) then {deletevehicle _obj;xCam_Temp_Created = objNull}} else {lbSetCurSel [2007, 0]};
				xCam_DAC_Debug = [];xCam_Script_Debug = [];xCam_Pos_Array = [];xCam_West_Array = [];xCam_East_Array = [];xCam_Guer_Array = [];xCam_Civ_Array = [];
				if(count _this < 7) then
				{
					if(!(xCam_Loading)) then
					{
						if((lbCurSel 2005) == 0) then
						{
							lbclear 2006;
						};
					};
				};
			};
	case 3:	{
				if(ctrlVisible 1502) then
				{
					xCam_File_Load = false;
				}
				else
				{
					if(xCam_Brush_Typ == 5) then
					{
						xCam_Brush_Typ = 0;
					}
					else
					{
						if(count xCam_PreSelected_Objects > 0) then
						{
							if(xCam_Brush_Typ == 2) then
							{
								{
									if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
									{
										_cdata = call compile (_x getvariable "xCamObjData");
										if((call compile (_x getvariable "xCamAslVal")) == -100) then
										{
											_x setposATL (call compile (_cdata select 0));
										}
										else
										{
											_x setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(call compile (_x getvariable "xCamAslVal"))];
										};
										_x setdir (_cdata select 1);_x setVariable ["xCamDeleted",nil,false];
										if(((call compile (_x getvariable "xCamSlopeVal")) == 1) && ((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVectorUp (surfacenormal (getPosATL _x))} else {_x setVectorUp [0,0,1]};
									};
								}	foreach xCam_PreSelected_Objects;
							};
							xCam_PreSelected_Objects = [];
						};
						if(!(isNull xCam_Mouse_Object)) then
						{
							_obj = xCam_Mouse_Object;
							xCam_Mouse_Object = objNull;
						}
						else
						{
							if(!(xCam_Unit_Selected == xCam_Logic)) then
							{
								_obj = xCam_Unit_Selected;
								xCam_Logic setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0];
							}
							else
							{
								_obj = xCam_Logic;
							};
						};
						if((!(_obj == xCam_Logic)) && (!(isNull _obj))) then
						{
							if(!(format["%1",(_obj getvariable "xCamProName")] == "<null>")) then
							{
								_data = call compile (_obj getvariable "xCamObjData");
								_data set[0,[((getPosATL _obj) select 0),((getPosATL _obj) select 1),((getPosATL _obj) select 2)] call KK_fPositionToString];
								_data set[1, (direction _obj)];
								_obj setVariable ["xCamObjData",format["%1",_data],false];
							};
						}
						else
						{
							if((ctrlText 4202) == "Positions") then
							{
								if((lbCurSel 4205) > 0) then
								{
									xCam_LastCam_Para = [[(xCam_curPos select 0),(xCam_curPos select 1),0],[(xCam_Cam_Para select 0),(xCam_Cam_Para select 1),(xCam_Cam_Para select 2),(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),(xCam_Cam_Para select 5),(xCam_Cam_Para select 6),(xCam_Cam_Para select 7)]];
									lbSetCurSel [4205, 0];
								};
							};
						};
						{lbclear _x} foreach [2001,2002];
						xCam_Unit_Selected = xCam_Logic;xCam_Nearest_Object = objNull;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;xCam_Replace_Mode = 0;xCam_Ref_Obj = objNull;
						xCam_Selection_mode = 0;xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;xCam_BB_Object = objNull;xCam_Key_Para set[3,0];
						if(xCam_Asl_Mode == 2) then
						{
							xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Logic)) select 2);
						}
						else
						{
							xCam_Asl_Value = -100;xCam_Asl_Mode = 0;
							xCam_List_Status set[5,0];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
						};
						if((lbCurSel 2107) == 0) then
						{
							if((!(isNull _obj)) && (!(_obj == xCam_Logic))) then
							{
								if(format["%1",(_obj getvariable "xCamProName")] in ["<null>","any"]) then
								{
									deletevehicle _obj;xCam_Temp_Created = objNull;
									if(count xCam_Copied_Objects > 0) then
									{
										_scr = [] spawn xCam_fSaveTemp;
										waituntil {scriptdone _scr};
									};
								};
							};
						}
						else
						{
							lbSetCurSel [2107, 0];
						};
						if(count xCam_Selected_Objects > 0) then
						{
							xCam_Last_Selected = xCam_Selected_Objects;
							{if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then {_x setVariable ["xCamOldData",(_x getvariable "xCamObjData"),false]}}	foreach xCam_Selected_Objects;
							xCam_Selected_Objects = [];xCam_Coordinates = [];
						};
						if((lbsize 4305) > 0) then {if(format["%1",(lbData[4305, 0])] == "") then {lbclear 4305}};
						if(count xCam_Filter_Arrays > 0) then
						{
							for "_a" from 0 to ((count xCam_Filter_Arrays) - 1) do
							{
								call compile format["%1 = nil",(xCam_Filter_Arrays select _a)];
							};
							xCam_Filter_Arrays = [];xCam_Filter_Objects = [];
						};
						if(!((ctrlText 4102) in ["Object groups","Prefabs","Filter types"])) then
						{
							lbclear 4105;ctrlSetText[4102, "Prefabs"];
							xCam_All_Prefabs = call xCam_fListPrefabs;
							{call compile format["%1 = nil",_x]} foreach xCam_Filter_Arrays;
							xCam_Filter_Arrays = [];
						};
						xCam_Select_Vis = false;xCam_DAC_Debug = [];xCam_Script_Debug = [];xCam_Pos_Array = [];xCam_Pre_Vis = [];xCam_Adapt_Dir = 0;
						xCam_West_Array = [];xCam_East_Array = [];xCam_Guer_Array = [];xCam_Civ_Array = [];xCam_Vis_Array = [];xCam_Object_Basics = [];
						xCam_Slo = false;xCam_List_Status set[6,0];{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [2750,5035];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
						if(count _this == 0) then {xCam_Object_Refresh = true};
						if(count _this < 7) then
						{
							if(!(xCam_Loading)) then
							{
								if((lbCurSel 2105) == 0) then
								{
									lbclear 2106;
								};
							}
							else
							{
								xCam_Loading = false;
							};
						}
						else
						{
							xCam_Loading = false;
						};
					};
				};
			};
	case 4:	{
				if(!(isNull xCam_Mouse_Object)) then
				{
					_obj = xCam_Mouse_Object;
					xCam_Key_Para set[3,0];
					
				}
				else
				{
					if(!(xCam_Unit_Selected == xCam_Logic)) then
					{
						_obj = xCam_Unit_Selected;
					}
					else
					{
						_obj = xCam_Logic;
					};
				};
				lbSetCurSel [2005, 0];
				{lbclear _x} foreach [2001,2002];
				xCam_Logic setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0];
				xCam_Unit_Selected = xCam_Logic;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;
				xCam_DAC_Debug = [];xCam_Script_Debug = [];xCam_Pos_Array = [];xCam_West_Array = [];xCam_East_Array = [];xCam_Guer_Array = [];xCam_Civ_Array = [];
			};
	case 5:	{
				xCam_Scene_Play = false;
			};
	Default {};
};
if(xCam_Selection_mode > 0) then {xCam_Selection_mode = 4};
ctrlshow [2750, false];ctrlenable [2750, false];xCam_Brush_Typ = 0;xCam_Brush_Array = [];xCam_Brush_Filter = [];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);