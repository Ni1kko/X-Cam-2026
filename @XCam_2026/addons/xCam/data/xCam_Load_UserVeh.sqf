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
		if(_unit in xCam_Veh_Array) then
		{
			_data = [[(getPosATL _unit select 0),(getPosATL _unit select 1),(xCam_Key_Para select 3)],(xCam_Key_Para select 4)];
			_unit setVariable ["xCamVehData",format["%1",_data],false];_unit setVariable ["xCamCreated","1",false];
		}
		else
		{
			_del = true;
		};
	};
};

if((lbCurSel 2007) > 0) then
{
	if((lbCurSel 2006) > 0) then
	{
		xCam_Searching = true;
		lbSetCurSel [2006, 0];
		sleep 0.1;
		xCam_Searching = false;
	}
	else
	{
		if((lbsize 2006) == 1) then {lbclear 2006};
	};
	_temp = (xCam_Veh_Array select ((lbCurSel 2007) - 1));
	xCam_Unit_Selected = _temp;
	ctrlSetText[106, str(xCam_Unit_Selected getvariable "xCamVehData")];
	if(!(format["%1",(_temp getvariable "xCamVehData")] in ["<null>","any"])) then
	{
		_data = call compile (_temp getvariable "xCamVehData");
		xCam_Key_Para set[3, ((_data select 0) select 2)];xCam_Key_Para set[4, (_data select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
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
		if(format["%1",(_unit getvariable "xCamVehData")] in ["<null>","any"]) then
		{
			deletevehicle _unit;xCam_Temp_Created = objNull;
		};
	};
}
else
{
	if(!((lbsize 2006) == 1)) then {if(isNull xCam_Mouse_Object) then {if(!(xCam_Loading)) then {xCam_Unit_Selected = xCam_Logic}}};
	if(_del) then
	{
		if(format["%1",(_unit getvariable "xCamVehData")] in ["<null>","any"]) then
		{
			deletevehicle _unit;xCam_Temp_Created = objNull;
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	