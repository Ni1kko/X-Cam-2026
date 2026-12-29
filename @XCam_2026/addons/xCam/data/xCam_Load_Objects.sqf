//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_mode","_list1","_list2","_list3","_value","_index","_i","_action","_file","_obj","_BB_Values"];

_mode = _this select 0;_list1 = _this select 1;_list2 = _this select 2;_list3 = _this select 3;_obj = objNull;_BB_Values = [];
_value = [];_index = 0;_i = 0;_action = true;_file = ["Library_Obj","Library_Veh"];

if(!(xCam_Unit_Selected == xCam_Logic)) then
{
	if((format["%1",(xCam_Unit_Selected getvariable "xCamObjData")] in ["<null>","any"]) && (format["%1",(xCam_Unit_Selected getvariable "xCamVehData")] in ["<null>","any"])) then
	{
		_obj = xCam_Unit_Selected;xCam_Logic setposATL (getPosATL _obj);
	};
};

if((lbCurSel _list1) > 0) then
{
	[0,0] spawn xCam_fDisableUI;
	[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
	sleep 0.1;
	xCam_Unit_Selected = xCam_Logic;
	xCam_Group_Selected = grpNull;
	xCam_Mouse_Object = objNull;
	lbclear _list2;_index = lbAdd [_list2, ""];lbSetData [_list2, _index, ""];
	while{_action} do
	{
		_value = [format["xCam\%1\%2",(_file select _mode),(lbData[_list1, lbCurSel _list1])], format["%1",(lbData[_list1, lbCurSel _list1])], format["idx_%1",_i], "ARRAY"] call iniDB_read;
		if(str(inidb_errno) == "true") then
		{
			//if(!(["base", str(_value select 0), false] call BIS_fnc_inString)) then
			if(true) then
			{
				if((_mode == 0) || ((_mode == 1) && (!((_value select 2) == "Default")))) then
				{
					_index = lbAdd [_list2, format["%1",(_value select 0)]];
					if(_mode == 1) then {lbSetData [_list2, _index, (_value select 0)]} else {lbSetData [_list2, _index, str(_value)]};
					lbSetPicture [_list2, _index, (_value select 4)];
					lbSetPictureColor [_list2, _index, ((cXam_Color_Array select 36) select 0)];
					lbSetTooltip [_list2, _index, (_value select 5)];
					_BB_Values = [(_value select 0),0] call xCam_fLoadBBValue;
					if(count _BB_Values > 0) then {lbsetcolor[_list2, _index, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[_list2, _index, ((cXam_Color_Array select 7) select 0)]};
				};
			};
			_i = _i + 1;
		}
		else
		{
			_action = false;
		};
	};
	lbSetCurSel [_list2, 0];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	[1,0] spawn xCam_fDisableUI;
}
else
{
	xCam_Unit_Selected = xCam_Logic;
	xCam_Group_Selected = grpNull;
	xCam_Mouse_Object = objNull;
	lbclear _list2;
	lbSetCurSel [_list3, 0];
};
if(!(isNull _obj)) then {deletevehicle _obj};