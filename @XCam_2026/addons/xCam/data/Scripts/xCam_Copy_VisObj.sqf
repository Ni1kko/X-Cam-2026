//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_pos","_obj","_type","_i","_data","_index","_selection","_dir","_pic","_model","_temp","_isOd","_od","_idPool","_curID","_idArray","_entry","_cData"];

_pos = [];_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;_dir = 0;_pic = "";_model = "";_temp = objNull;_od = -1;_isOd = false;_idPool = [];_curID = -1;_idArray = [];_entry = "";_cData = [];

if(count xCam_Vis_Array > 1) then
{
	ctrlshow [2750, true];ctrlenable [2750, true];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Copy selection ..."];
	{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
	{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
};

_selection = xCam_Vis_Array;_curID = [0] call xCam_fGetNextGroup;
xCam_Vis_Array = [];xCam_Selected_Objects = [];xCam_Coordinates = [];xCam_Select_Vis = false;

{
	_model = [str(_x),0] call xCam_fGetString;
	_entry = ["xCam\xCamP3D", _model, "_val", "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		_cData = (call compile _entry);
		if(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"]) then
		{
			_model = (_cData select 2);_pic = (_cData select 1);_dir = (direction _x);
			_data = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,_dir,xCam_Cur_Obj_Group];
			_temp = createVehicle [(_cData select 0), (getposATL _x), [], 0, "NONE"];
			if(!(xCam_Sim)) then {_temp allowDamage false;_temp enableSimulation false};
			_temp setposATL (getposATL _x);_temp setdir _dir;
			_temp setVariable ["xCamObjData",format["%1",_data],false];_temp setVariable ["xCamCreated","1",false];_temp setVariable ["xCamProName",xCam_Cur_Pro_Name,false];
			_temp setVariable ["xCamOldData",format["%1",_data],false];_temp setVariable ["xCamPicData",_pic,false];_temp setVariable ["xCamModData",_model,false];
			_temp setVariable ["xCamFirstData",format["%1",_data],false];_temp setVariable ["xCamFirstType",(typeof _temp),false];_temp setVariable ["xCamSimMode","1",false];
			_temp setVariable ["xCamScaleVal","1",false];_temp setVariable ["xCamSlopeVal","0",false];_temp setVariable ["xCamAslVal","-100",false];_temp setVariable ["xCamPitchVal","[0,0,0]",false];
			_temp setVariable ["xCamFirstValue",format["%1",[(call compile (_temp getvariable "xCamScaleVal")),(call compile (_temp getvariable "xCamAslVal")),(call compile (_temp getvariable "xCamPitchVal"))]],false];
			_temp setVariable ["xCamOldValue",format["%1",[(call compile (_temp getvariable "xCamScaleVal")),(call compile (_temp getvariable "xCamAslVal")),(call compile (_temp getvariable "xCamPitchVal"))]],false];
			xCam_Selected_Objects pushback _temp;
			call compile format["%1 pushback _temp",xCam_Cur_Obj_Group];
			if(_curID >= 0) then {_temp setVariable ["xCamPreId",format["%1",_curID],false]};
			_index = lbAdd [2107, format["%1",(_cData select 0)]];
			lbSetData [2107, _index, (_cData select 0)];
			lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
			lbSetPicture [2107, _index, _pic];
			lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _temp),(_temp getvariable "xCamScaleVal"),(_temp getvariable "xCamPitchVal"),(_temp getvariable "xCamAslVal")]];
			ctrlSetText[1504, str(_temp)];ctrlSetText[2027, format[" Copy selection ... %1",(count xCam_Selected_Objects)]];
		};
	};
	
}	foreach _selection;

if(_isOd) then
{
	if((ctrlText 4102) == "Object groups") then
	{
		if((lbsize 4105) == 0) then {_index = lbAdd [4105, ""];lbSetData [4105, _index, ""]};
		_index = lbAdd [4105, format["Group_%1",(lbsize 4105)]];lbSetData [4105, _index, format["%1",_od]];
		lbSetPicture [4105, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
		lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];
		lbsetcolor[4105, _index, ((cXam_Color_Array select 7) select 0)];
	};
};
if(count xCam_Selected_Objects > 1) then
{
	xCam_Ref_Obj = (xCam_Selected_Objects select 0);
	[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
	[73,1,(count xCam_Selected_Objects)] spawn xCam_fMessageBox;
};
if(count _selection > 1) then
{
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
};
xCam_Select_Vis = false;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);