//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_data","_index","_obj"];

_data = [];_index = 0;_obj = objNull;

_i = 0;if((lbsize 2007) == 0) then {_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0]};

for[{_i = 0},{_i < (count xCam_Veh_Array)},{_i = _i + 1}] do
{
	_obj = (xCam_Veh_Array select _i);
	if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_obj getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
	_index = lbAdd [2007, format["%1",(typeof _obj)]];
	lbSetData [2007, _index, (typeof _obj)];
	lbsetcolor[2007, _index, ((cXam_Color_Array select 7) select 0)];
	lbSetPicture [2007, _index, _data];
	lbSetPictureColor [2007, _index, ((cXam_Color_Array select 36) select 0)];
	lbSetTooltip [2007, _index, _obj];
	ctrlSetText[1504, str(_obj)];
};

_i = 0;if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0]};
if(!(xCam_Cur_Obj_Group == "")) then
{
	for[{_i = 0},{_i < (count (call compile xCam_Cur_Obj_Group))},{_i = _i + 1}] do
	{
		_obj = ((call compile xCam_Cur_Obj_Group) select _i);
		if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_obj getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
		_index = lbAdd [2107, format["%1",(typeof _obj)]];
		lbSetData [2107, _index, (typeof _obj)];
		lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
		lbSetPicture [2107, _index, _data];
		lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
		lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
		ctrlSetText[1504, str(_obj)];
	};
};