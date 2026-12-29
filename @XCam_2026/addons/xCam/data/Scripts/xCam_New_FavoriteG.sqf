//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_dbDel","_c","_i","_a","_idx","_entry","_obj","_rad","_pos1","_pos2","_cdata","_bb","_pic","_model","_val","_cO","_curID","_bbv"];

_string = _this select 0;_c = 1;_i = 0;_dbDel = true;_idx = "";_entry = "";_rad = 0;_pos1 = [];_pos2 = [];_cdata = [];_bb = 0;_obj = xCam_Logic;_pic = "";_model = "";_val = [];_cO = 0;_a = 0;_bbv = [];

xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create object collection ..."];
ctrlSetText[1504, format["[ %1 , %2 , %3 , %4 , %5 ]",round ((direction xCam_Logic) + 180),(xCam_Collect_Val select 0),(xCam_Collect_Val select 1),(xCam_Collect_Val select 2),(xCam_Collect_Val select 3)]];
{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	{ctrlenable [_x, false]}foreach [1502,1503];
	_curID = [0] call xCam_fGetNextGroup;xCam_Button_Action = 0;
	_val = (call compile (ctrlText 1504));_cO = ((lbsize 4005) / (_val select 1));xCam_Collect_Val = [(_val select 1),(_val select 2),(_val select 3),(_val select 4)];
	if(!(xCam_Cur_Obj_Group == "")) then
	{
		for "_c" from 1 to ((lbsize 4005) - 1) do
		{
			_entry = call compile (lbData[4005, _c]);
			if(_i > _cO) then
			{
				_i = 0;_a = _a + 1;
				_pos1 = [(getPosATL xCam_Logic select 0) + (Sin ((_val select 0) + 90) * ((_val select 3) * _a)),(getPosATL xCam_Logic select 1) + (Cos ((_val select 0) + 90) * ((_val select 3) * _a)),0];
			}
			else
			{
				_pos1 = [(getPosATL _obj select 0),(getPosATL _obj select 1),0];
			};
			_bb = (((boundingBoxReal _obj select 1) select 0) * (_val select 2));
			_model = (_entry select 2);_pic = (_entry select 1);
			_obj = createVehicle [(_entry select 0),[0,0,0], [], 0, "NONE"];
			_obj setdir ((_val select 0) - 90);
			if((_val select 4) == 0) then
			{
				_pos2 = [(_pos1 select 0) + (Sin (_val select 0) * (((boundingBoxReal _obj select 1) select 0) + _bb)),(_pos1 select 1) + (Cos (_val select 0) * (((boundingBoxReal _obj select 1) select 0) + _bb)),0];
				_obj setposATL _pos2;_obj setVariable ["xCamAslVal","-100",false];
			}
			else
			{
				_pos2 = [(_pos1 select 0) + (Sin (_val select 0) * (((boundingBoxReal _obj select 1) select 0) + _bb)),(_pos1 select 1) + (Cos (_val select 0) * (((boundingBoxReal _obj select 1) select 0) + _bb)),(_val select 4)];
				_obj setposASL _pos2;_obj setVariable ["xCamAslVal",format["%1",(_val select 4)],false];
			};
			if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
			_cdata = [[(_pos2 select 0),(_pos2 select 1),(_pos2 select 2)] call KK_fPositionToString,(direction _obj),xCam_Cur_Obj_Group];
			_obj setVariable ["xCamObjData",format["%1",_cdata],true];_obj setVariable ["xCamOldData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","2",true];
			_obj setVariable ["xCamScaleVal","1",false];_obj setVariable ["xCamSlopeVal","0",false];
			_obj setVariable ["xCamPitchVal","[0,0,0]",false];_obj setVariable ["xCamSimMode","1",false];
			_obj setVariable ["xCamFirstData",format["%1",_cdata],true];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,true];_obj setVariable ["xCamFirstType",format["%1",(typeof _obj)],true];
			_obj setVariable ["xCamModData",_model,true];_obj setVariable ["xCamPicData",_pic,true];
			_obj setVariable ["xCamFirstValue","[1,0,[0,0,0]]",false];_obj setVariable ["xCamOldValue","[1,0,[0,0,0]]",false];
			if(_curID >= 0) then {_obj setVariable ["xCamPreId",format["%1",_curID],false]};
			call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
			
			_bbv = [_obj] call xCam_fLoadBBValue;
			if(count _bbv > 0) then {_obj setVariable ["xCamBBV",format["%1",_bbv],true]};
			
			if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0]};
			_index = lbAdd [2107, format["%1",(typeof _obj)]];
			lbSetData [2107, _index, (typeof _obj)];
			lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
			lbSetPicture [2107, _index, lbPicture [2106, _c]];
			lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
			_i = _i + 1;
		};
		[62,1] spawn xCam_fMessageBox;
	}
	else
	{
		[0,1] spawn xCam_fMessageBox;
	};
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
};
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};