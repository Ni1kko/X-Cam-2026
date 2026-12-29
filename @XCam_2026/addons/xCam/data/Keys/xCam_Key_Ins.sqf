//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_cdata","_index","_list","_scr","_pID"];

_obj = objNull;_cdata = [];_index = 0;_list = 0;_scr = "";_pID = "0";

switch (xCam_nMode) do
{
	case 1:	{
				xCam_Mission_Player setposATL xCam_World_Pos;
			};
	case 2:	{
				if(xCam_Unit_Selected == xCam_Logic) then {xCam_Mission_Player setposATL xCam_World_Pos};
				if(((lbCurSel 2005) > 0) && ((lbCurSel 2006) > 0) && ((lbCurSel 2007) == 0)) then
				{
					if(!(xCam_Unit_Selected == xCam_Logic)) then
					{
						xCam_Loading = true;
						_obj = xCam_Unit_Selected;
						xCam_Logic setposATL (getPosATL _obj);
						_cdata = [[(getPosATL _obj select 0),(getPosATL _obj select 1),(xCam_Key_Para select 3)],(xCam_Key_Para select 4)];
						_obj setVariable ["xCamVehData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];
						xCam_Veh_Array pushback _obj;
						if((lbsize 2007) == 0) then {_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0]};
						_index = lbAdd [2007, format["%1",(typeof _obj)]];
						lbSetData [2007, _index, (typeof _obj)];
						lbsetcolor[2007, _index, ((cXam_Color_Array select 7) select 0)];
						lbSetPicture [2007, _index, lbPicture [2006, (lbCurSel 2006)]];
						lbSetPictureColor [2007, _index, ((cXam_Color_Array select 36) select 0)];
						lbSetTooltip [2007, _index, _obj];
						_obj setVariable ["xCamPicData",lbPicture [2006, (lbCurSel 2006)],false];
						xCam_Unit_Selected = xCam_Logic;
						sleep 0.1;
						xCam_Loading = false;
					};
				};
			};
	case 3:	{
				if(xCam_Unit_Selected == xCam_Logic) then
				{
					if(count xCam_Selected_Objects > 1) then
					{
						[] spawn xCam_fInstantMove;
					}
					else
					{
						if(isNull xCam_Working_Dummy) then
						{
							xCam_Mission_Player setposATL xCam_World_Pos;
						}
						else
						{
							xCam_Mission_Player setposATL (getposATL xCam_Working_Dummy);
						};
					};
				}
				else
				{
					if(!(xCam_Cur_Obj_Group == "")) then
					{
						if(xCam_Create_List == 0) then {_list = 2106} else {_list = 4005};
						if(!(isNull xCam_Unit_Selected)) then
						{
							if((lbCurSel 2107) == 0) then
							{
								xCam_Loading = true;
								_obj = xCam_Unit_Selected;
								if(format["%1",(_obj getvariable "xCamPreId")] in ["<null>","any"]) then {_pID = format["%1",[0] call xCam_fGetNextGroup]} else {_pID = (_obj getvariable "xCamPreId")};
								_obj setVariable ["xCamPreId",_pID,false];
								_cdata = [[((getPosATL _obj) select 0),((getPosATL _obj) select 1),(xCam_Key_Para select 3)] call KK_fPositionToString,(xCam_Key_Para select 4),xCam_Cur_Obj_Group];
								if(xCam_Asl_Mode == 0) then {_obj setVariable ["xCamAslVal","-100",false]} else {_obj setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false]};
								if(xCam_Slo) then {_obj setVariable ["xCamSlopeVal","1",false]} else {_obj setVariable ["xCamSlopeVal","0",false]};
								_obj setVariable ["xCamSimMode","1",false];
								_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamOldData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];
								xCam_Copied_Objects pushback _obj;
								
								if(count xCam_Copied_Objects > 0) then
								{
									_scr = [] spawn xCam_fSaveTemp;
									waituntil {scriptdone _scr};
								};
								/*
								xCam_Logic setposATL (getPosATL _obj);
								xCam_Unit_Selected = xCam_Logic;
								sleep 0.1;
								xCam_Loading = false;xCam_Key_Para set[3,0];
								*/
								[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
							}
							else
							{
								[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
							};
						};
					}
					else
					{
						[0,1] spawn xCam_fMessageBox;
					};
				};
			};
	Default {};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);