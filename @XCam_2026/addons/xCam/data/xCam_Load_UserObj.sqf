//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_type","_temp","_data","_del"];

_i = 0;_unit = objNull;_group = grpNull;_temp = objNull;_type = "";_data = [];_del = false;

if(!(xCam_Unit_Selected == xCam_Logic)) then
{
	_unit = xCam_Unit_Selected;
	if(!(isNull _unit)) then
	{
		if(!(format["%1",(_unit getvariable "xCamProName")] == "<null>")) then
		{
			_data = call compile (_unit getvariable "xCamObjData");
			_data set[0,[((getPosATL _unit) select 0),((getPosATL _unit) select 1),((getPosATL _unit) select 2)] call KK_fPositionToString];_data set[1, (direction _unit)];
			_unit setVariable ["xCamObjData",format["%1",_data],false];_unit setVariable ["xCamCreated","1",false];
		}
		else
		{
			_del = true;
		};
	};
};

if((lbCurSel 2107) > 0) then
{
	if((lbCurSel 2106) > 0) then
	{
		/*
		xCam_Searching = true;
		lbSetCurSel [2106, 0];
		sleep 0.1;
		xCam_Searching = false;
		*/
	}
	else
	{
		if((lbsize 2106) == 1) then {lbclear 2106};
	};
	_temp = ((call compile xCam_Cur_Obj_Group) select ((lbCurSel 2107) - 1));
	xCam_Unit_Selected = _temp;
	
	[xCam_Unit_Selected] call xCam_fCheckASL;
	
	if(!(format["%1",(xCam_Unit_Selected getvariable "xCamSlopeVal")] in ["<null>","any"])) then
	{
		if((call compile (xCam_Unit_Selected getvariable "xCamSlopeVal")) == 1) then
		{
			xCam_Slo = true;xCam_List_Status set[6,1];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		}
		else
		{
			xCam_Slo = false;xCam_List_Status set[6,0];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		};
	}
	else
	{
		xCam_Slo = false;xCam_List_Status set[6,0];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
	};
	if(((xCam_Visual_Val select 5) select 0) == 1) then
	{
		xCam_BB_Values = [xCam_Unit_Selected] call xCam_fLoadBBValue;
		if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
	}
	else
	{
		xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
	};
	if(!(format["%1",(_temp getvariable "xCamObjData")] in ["<null>","any"])) then
	{
		_data = call compile (_temp getvariable "xCamObjData");
		if(xCam_Asl_Value == -100) then {xCam_Key_Para set[3, ((call compile (_data select 0)) select 2)]} else {xCam_Key_Para set[3, 0]};
		xCam_Key_Para set[4, (_data select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
		xCam_Temp_Data = [(typeof _temp),lbPicture [2107, (lbCurSel 2107)]];
		xCam_Object_Basics = [(typeof _temp),lbPicture [2107, (lbCurSel 2107)],(_temp getvariable "xCamModData")];
	}
	else
	{
		xCam_Object_Basics = [];
	};
	if(xCam_Old_Pos) then
	{
		xCam_Old_Pos = false;
	}
	else
	{
		xCam_Logic setposATL [((getPosATL xCam_Unit_Selected) select 0),((getPosATL xCam_Unit_Selected) select 1),0];
	};
	if(_del) then
	{
		if(format["%1",(_unit getvariable "xCamObjData")] in ["<null>","any"]) then
		{
			deletevehicle _unit;xCam_Temp_Created = objNull;
		};
	};
}
else
{
	if(!((lbsize 2106) == 1)) then {if(isNull xCam_Mouse_Object) then {if(!(xCam_Loading)) then {xCam_Unit_Selected = xCam_Logic}}};
	if(_del) then
	{
		if(format["%1",(_unit getvariable "xCamObjData")] in ["<null>","any"]) then
		{
			deletevehicle _unit;xCam_Temp_Created = objNull;
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	