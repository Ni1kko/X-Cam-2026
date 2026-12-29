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
	ctrlshow [1051, true];ctrlenable [1051, true];
	switch (_mode) do
	{
		case "Copy all objects":		{
											if((lbCurSel 2107) > 0) then
											{
												lbSetCurSel [2107, 0];
												sleep 0.1;
											};
											if(!(xCam_Cur_Obj_Group == "")) then
											{
												if(count (call compile xCam_Cur_Obj_Group) > 0) then
												{
													xCam_Selected_Objects = (call compile xCam_Cur_Obj_Group);
													xCam_Ref_Obj = (xCam_Selected_Objects select 0);
													[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
													[] call xCam_fCopySelection;
												};
											};
										};
		case "Copy type objects":		{
											if((lbCurSel 2107) > 0) then
											{
												_type = (typeof xCam_Unit_Selected);
												lbSetCurSel [2107, 0];
												sleep 0.1;
												for "_i" from 0 to ((count _array) - 1) do
												{
													_obj = (_array select _i);
													if((typeof _obj) == _type) then
													{
														if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then {deletemarkerlocal (_obj getvariable "xCamMarkerData")};
														if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_obj getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
														xCam_Selected_Objects pushback _obj;
														_index = lbAdd [2107, format["%1",(typeof _obj)]];
														lbSetData [2107, _index, (typeof _obj)];
														lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
														lbSetPicture [2107, _index, _data];
														lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
														lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
													};
												};
												xCam_Ref_Obj = (xCam_Selected_Objects select 0);
												[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
												[] call xCam_fCopySelection;
											}
											else
											{
												[12,1] spawn xCam_fMessageBox;
											};
										};
		Default {};
	};
};
ctrlshow [1051, false];ctrlenable [1051, false];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);