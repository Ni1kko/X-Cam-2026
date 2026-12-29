//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_array","_obj","_type","_i","_data","_index"];

_mode = _this select 0;_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;
_array = (call compile xCam_Cur_Obj_Group);
xCam_Selected_Objects = [];xCam_Coordinates = [];

if(count _array > 0) then
{
	xCam_Button_Action = 0;xCam_LB_Action = false;
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
	ctrlshow [1051, true];ctrlenable [1051, true];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Delete objects"];ctrlSetText[1504, format[" Please wait ...",(count xCam_Selected_Objects)]];
	{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
	sleep 0.1;
	switch (_mode) do
	{
		case "Delete all objects":		{
											if((lbCurSel 2107) > 0) then
											{
												lbSetCurSel [2107, 0];
												sleep 0.1;
											};
											lbclear 2107;
											{if(!(format["%1",(_x getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_x getvariable "xCamMarkerData")};deletevehicle _x} foreach _array;
											call compile format["%1 = []",xCam_Cur_Obj_Group];
											_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0];
											if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
										};
		case "Delete type objects":		{
											if((lbCurSel 2107) > 0) then
											{
												_type = (typeof xCam_Unit_Selected);
												lbSetCurSel [2107, 0];
												sleep 0.1;
												for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
												{
													_obj = (_array select _i);
													if((typeof _obj) == _type) then
													{
														if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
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
												};
												if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
											}
											else
											{
												[12,1] spawn xCam_fMessageBox;
											};
										};
		Default {};
	};
};
ctrlshow [1051, false];ctrlenable [1051, false];ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);