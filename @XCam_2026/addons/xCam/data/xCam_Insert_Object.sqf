//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_type","_pos","_dir","_array","_obj","_i","_cdata","_index","_pic","_mod"];

_obj = _this select 0;_pos = _this select 1;_dir = _this select 2;_type = typeof _obj;_array = [];_i = 0;_cdata = [];_index = 0;_pic = "";_mod = "";
if(count _this > 3) then {_pic = _this select 3;_mod = _this select 4};

if(!(xCam_Cur_Obj_Group == "")) then
{
	call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
	if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
	_index = lbAdd [2107, _type];lbSetData [2107, _index, _type];
	lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
	if(count _this > 3) then
	{
		lbSetPicture [2107, _index, _pic];lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
		_obj setVariable ["xCamPicData",_pic,false];
		_obj setVariable ["xCamModData",_mod,false];
	}
	else
	{
		lbSetPicture [2107, _index,"\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
		_obj setVariable ["xCamPicData","\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa",false];
	};
	lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
	_cdata = [_pos call KK_fPositionToString,_dir,xCam_Cur_Obj_Group];
	_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamOldData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,false];
	lbSetTooltip [2107, _index, _obj];
};