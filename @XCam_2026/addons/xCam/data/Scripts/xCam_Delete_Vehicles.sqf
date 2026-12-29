//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_array","_obj","_type","_i","_data","_index"];

_mode = _this select 0;_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;
_array = (call compile "xCam_Veh_Array");
xCam_Selected_Objects = [];xCam_Coordinates = [];

if(count _array > 0) then
{
	ctrlshow [1051, true];ctrlenable [1051, true];
	switch (_mode) do
	{
		case "Delete single vehicle":	{
											[] execVM "\xCam\xCam\data\xCam_Delete_Object.sqf";
										};
		case "Delete all vehicles":		{
											if((lbCurSel 2007) > 0) then
											{
												lbSetCurSel [2007, 0];
												sleep 0.1;
											};
											lbclear 2007;
											{if(!(format["%1",(_x getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_x getvariable "xCamMarkerData")};deletevehicle _x} foreach _array;
											call compile format["%1 = []","xCam_Veh_Array"];
											_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0];
										};
		case "Delete type vehicles":	{
											if((lbCurSel 2007) > 0) then
											{
												_type = (typeof xCam_Unit_Selected);
												lbSetCurSel [2007, 0];
												sleep 0.1;
												for "_i" from 0 to ((count _array) - 1) do
												{
													_obj = (_array select _i);
													if((typeof _obj) == _type) then
													{
														if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
														deletevehicle _obj;call compile format["%1 set[_i, 0]","xCam_Veh_Array"];
													};
												};
												lbclear 2007;
												call compile format["%1 = %1 - [0]","xCam_Veh_Array"];
												_i = 0;
												_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0];
												for "_i" from 0 to ((count (call compile "xCam_Veh_Array")) - 1) do
												{
													_obj = ((call compile "xCam_Veh_Array") select _i);
													if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_obj getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
													_index = lbAdd [2007, format["%1",(typeof _obj)]];
													lbSetData [2007, _index, (typeof _obj)];
													lbsetcolor[2007, _index, ((cXam_Color_Array select 7) select 0)];
													lbSetPicture [2007, _index, _data];
													lbSetPictureColor [2007, _index, ((cXam_Color_Array select 36) select 0)];
													lbSetTooltip [2007, _index, _obj];
												};
											};
										};
		Default {};
	};
};
ctrlshow [1051, false];ctrlenable [1051, false];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);