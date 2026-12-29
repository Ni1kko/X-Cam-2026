//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_obj","_d","_index","_pic"];

_obj = objNull;_d = 0;_index = 0;_pic = "";

{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
ctrlshow [2750, true];ctrlenable [2750, true];xCam_PreSelected_Objects = [];lbSetCurSel [2107, 0];

{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Saving temporary objects ..."];ctrlSetText[1504, ""];
{ctrlenable [_x, false]}foreach [1502,1503];

while{_d < count xCam_Copied_Objects} do
{
	_obj = (xCam_Copied_Objects select _d);_pic = (_obj getvariable "xCamPicData");
	_obj setVariable ["xCamScaleVal","1",false];_obj setVariable ["xCamPitchVal","[0,0,0]",false];
	_obj setVariable ["xCamFirstData",(_obj getvariable "xCamObjData"),false];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,false];
	_obj setVariable ["xCamOldData",(_obj getvariable "xCamObjData"),false];_obj setVariable ["xCamFirstType",(typeof _obj),false];
	_obj setVariable ["xCamFirstValue",format["%1",[1,(call compile (_obj getvariable "xCamAslVal")),[0,0,0]]],false];
	_obj setVariable ["xCamOldValue",format["%1",[1,(call compile (_obj getvariable "xCamAslVal")),[0,0,0]]],false];
	call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
	if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
	_index = lbAdd [2107, (typeof _obj)];lbSetData [2107, _index, (typeof _obj)];
	lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
	lbSetPicture [2107, _index, _pic];
	lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
	lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
	ctrlSetText[1504, str(_obj)];ctrlSetText[2027, format[" Saving temporary objects ... %1",(_d + 1)]];
	_d = _d + 1;
};

ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};

xCam_Copied_Objects = [];