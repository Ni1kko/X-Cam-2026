//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_array","_obj","_type","_i","_c","_data","_index","_selection","_db","_isPro"];

_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;_c = 0;_db = "";_isPro = false;_array = [];xCam_Button_Action = 0;

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Delete all selected objects ?"];
ctrlSetText[1504, format["%1 objects selected",count xCam_PreSelected_Objects]];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];

waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	{
		if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_cdata = call compile (_x getvariable "xCamObjData");
			_x setposATL (call compile (_cdata select 0));
			_x setdir (_cdata select 1);_x setVariable ["xCamDeleted",nil,false];
		};
	}	foreach xCam_PreSelected_Objects;
	ctrlshow [2750, false];ctrlenable [2750, false];xCam_PreSelected_Objects = [];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	_selection = xCam_PreSelected_Objects;{ctrlenable [_x, false]}foreach [1502,1503];
	xCam_PreSelected_Objects = [];xCam_Button_Action = 0;
	ctrlSetText[1504, "Prepare for delete ..."];
	for "_c" from 0 to ((count _selection) - 1) do
	{
		_obj = (_selection select _c);
		if(!(format["%1",(_obj getvariable "xCamProName")] in ["<null>","any"])) then
		{
			if(xCam_Prefab_Objects) then
			{
				_array = "xCam_Prefab_Data";_isPro = true;
			}
			else
			{
				_db = (_obj getvariable "xCamProName");
				_array = format["%1_%2_%3",xCam_World,_db,_i];
				if(_db == xCam_Cur_Pro_Name) then {_isPro = true};
			};
			call compile format["%1 = %1 - [_obj]",_array];
			deletevehicle _obj;
		};
	};
	if(_isPro) then
	{
		lbclear 2107;_c = 0;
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
	};
	if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};