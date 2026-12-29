//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_mode","_data","_c","_index","_cData"];

_obj = _this select 0;_mode = _this select 1;_data = [];_c = 0;_index = 0;_cData = [];

ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, format[" Switch project %1 ...",(_obj getvariable "xCamProName")]];
{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];

lbclear 2107;_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];
xCam_Cur_Obj_Group = format["%1_%2_%3",xCam_World,(_obj getvariable "xCamProName"),_c];
xCam_Cur_Pro_Name = format["%1",(_obj getvariable "xCamProName")];

_cData = (call compile xCam_Cur_Obj_Group);
{
	if(!(format["%1",(_x getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_x getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
	_index = lbAdd [2107, format["%1",(typeof _x)]];
	lbSetData [2107, _index, (typeof _x)];
	lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
	lbSetPicture [2107, _index, _data];
	lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
	lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _x),(_x getvariable "xCamScaleVal"),(_x getvariable "xCamPitchVal"),(_x getvariable "xCamAslVal")]];
	ctrlSetText[1504, str(_x)];
}	foreach _cData;

ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];

if(_mode == 0) then
{
	[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
}
else
{
	[_obj] spawn xCam_fStartSingle;
};