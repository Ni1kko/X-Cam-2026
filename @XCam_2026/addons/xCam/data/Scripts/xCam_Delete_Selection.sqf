//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_array","_obj","_type","_i","_data","_index","_selection"];

_mode = _this select 0;_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;
_array = (call compile xCam_Cur_Obj_Group);

if(count xCam_Selected_Objects == 1) then {xCam_Button_Action = 2} else {xCam_Button_Action = 0};
{
	xCam_Button_Action = 2;
}
else
{
	xCam_Button_Action = 0;
};

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Delete all selected objects ?"];
ctrlSetText[1504, format["%1 objects selected",count xCam_Selected_Objects]];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];

waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	_selection = xCam_Selected_Objects;{ctrlenable [_x, false]}foreach [1502,1503];
	xCam_Selected_Objects = [];xCam_Coordinates = [];
	xCam_Button_Action = 0;
	lbSetCurSel [2107, 0];
	
	sleep 0.1;
	for "_i" from 0 to ((count _array) - 1) do
	{
		_obj = (_array select _i);
		if(_obj in _selection) then
		{
			if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
			if(_obj in xCam_Filter_Objects) then {xCam_Filter_Objects = xCam_Filter_Objects - [_obj]};
			deletevehicle _obj;call compile format["%1 set[_i, 0]",xCam_Cur_Obj_Group];
		};
	};
	lbclear 2107;
	call compile format["%1 = %1 - [0]",xCam_Cur_Obj_Group];
	_i = 0;
	_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0];

	for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
	{
		_obj = ((call compile xCam_Cur_Obj_Group) select _i);
		if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_obj getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
		_index = lbAdd [2107, format["%1",(typeof _obj)]];
		lbSetData [2107, _index, (typeof _obj)];
		lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
		lbSetPicture [2107, _index, _data];
		lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
		lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
		ctrlSetText[1504, format["%1",_obj]];
	};
	
	if(!((ctrlText 4102) in ["Prefabs","Object groups","Filter types"])) then
	{
		if(count xCam_Filter_Arrays > 0) then
		{
			call xCam_fCreateFilterList;
		};
	};
	
	if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
	ctrlshow [1051, false];ctrlenable [1051, false];ctrlshow [2750, false];ctrlenable [2750, false];
	xCam_Unit_Selected = xCam_Logic;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	xCam_List_Status set[5,0];xCam_Asl_Value = -100;xCam_Asl_Mode = 0;xCam_Slo = false;xCam_List_Status set[6,0];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3} foreach [1725,1726];
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};