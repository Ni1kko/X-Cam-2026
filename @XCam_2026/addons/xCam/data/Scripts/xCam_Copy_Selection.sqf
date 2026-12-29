//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_pos","_obj","_type","_i","_data","_index","_selection","_dir","_pic","_model","_temp","_isOd","_od","_idPool","_curID","_idArray","_isRef","_isOne","_action","_string"];

_pos = [];_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;_dir = 0;_pic = "";_model = "";_temp = objNull;_string = "";
_od = -1;_isOd = false;_idPool = [];_curID = -1;_idArray = [];xCam_Loading = true;_isRef = -1;_isOne = true;_action = true;

_selection = xCam_Selected_Objects;xCam_Save_Mode = 0;
xCam_Selected_Objects = [];xCam_Coordinates = [];

if(count _selection > 1) then
{
	ctrlshow [2750, true];ctrlenable [2750, true];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	if(({(_x getvariable "xCamProName") != xCam_Cur_Pro_Name} count _selection) == 0) then
	{
		ctrlSetText[2027, " Copy selection ..."];
		{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
		{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
	}
	else
	{
		ctrlSetText[2027, " Objects from different projects selected ..."];
		ctrlSetText[1504, "Where do you want to save the copied objects?"];
		{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
		
		_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) + 0.05];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) + 0.05];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetPosition [(_ctrlPosC select 0) + 0.04,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetPosition [(_ctrlPosC select 0) + 0.46,(_ctrlPosC select 1) + 0.08,(_ctrlPosC select 2),(_ctrlPosC select 3)];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [1499,1500,1534,1535];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetActiveColor ((cXam_Color_Array select 8) select 0);
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetActiveColor ((cXam_Color_Array select 3) select 0);
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1534) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1535) ctrlSetTextColor ((cXam_Color_Array select 3) select 0);
		sleep 0.2;
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1534,1535];
		xCam_Button_Action = 0;xCam_Preload_Mode = 0;_isOne = false;

		waituntil{(xCam_Button_Action > 0)};

		if(xCam_Button_Action == 1) then
		{
			_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1534,1535];
			ctrlshow [2750, false];ctrlenable [2750, false];xCam_Button_Action = 0;_action = false;
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		}
		else
		{
			xCam_Button_Action = 0;
			_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499));_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500));
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1499) ctrlSetPosition [(_ctrlPosC select 0),(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3) - 0.05];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1500) ctrlSetPosition [(_ctrlPosD select 0),(_ctrlPosD select 1),(_ctrlPosD select 2),(_ctrlPosD select 3) - 0.05];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [1499,1500];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1534,1535];
		};
	};
};
if(_action) then
{
	{
		_type = (typeof _x);
		if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			if(!(format["%1",(_x getvariable "xCamModData")] in ["<null>","any"])) then
			{
				_data = call compile (_x getvariable "xCamObjData");
				_x setVariable ["xCamOldData",format["%1",_data],false];
				if(_x == xCam_Ref_Obj) then {_isRef = _foreachIndex};
				if(!(format["%1",(_x getvariable "xCamPreId")] in ["<null>","any"])) then
				{
					if(count _selection == 1) then
					{
						_curID = call compile (_x getvariable "xCamPreId");
					}
					else
					{
						if(!((_x getvariable "xCamPreId") in _idPool)) then
						{
							_curID = [0] call xCam_fGetNextGroup;
							_idPool pushback (_x getvariable "xCamPreId");
							_idArray pushback _curID;
						}
						else
						{
							_curID = _idArray select (_idPool find (_x getvariable "xCamPreId"));
						};
					};
				}
				else
				{
					_curID = -1;
				};
				if(_isOne) then {_data set[2, xCam_Cur_Obj_Group]} else {_string = (_x getvariable "xCamProName");_data set[2, format["%1_%2_0",xCam_World,_string]]};
				_model = (_x getvariable "xCamModData");
				_pos = (call compile (_data select 0));
				_dir = (_data select 1);
				_temp = createVehicle [_type, _pos, [], 0, "NONE"];
				if(!(xCam_Sim)) then {_temp allowDamage false;_temp enableSimulation false};
				if((call compile (_x getvariable "xCamAslVal")) == -100) then {_temp setposATL _pos;_temp setdir _dir} else {_temp setposASL [(_pos select 0),(_pos select 1),(call compile (_x getvariable "xCamAslVal"))];_temp setdir _dir};
				if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_temp setVectorUp [0,0,1];_temp setVariable ["xCamSlopeVal","0",false]} else {_temp setVectorUp (surfacenormal (getPosATL _temp));_temp setVariable ["xCamSlopeVal","1",false]};
				if(!(format["%1",(_x getvariable "xCamPicData")] in ["<null>","any"])) then {_pic = (_x getvariable "xCamPicData")} else {_pic = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
				if(_isOne) then {_temp setVariable ["xCamProName",xCam_Cur_Pro_Name,false]} else {_temp setVariable ["xCamProName",_string,false]};
				_temp setVariable ["xCamObjData",format["%1",_data],false];_temp setVariable ["xCamCreated","1",false];
				_temp setVariable ["xCamOldData",format["%1",_data],false];_temp setVariable ["xCamPicData",_pic,false];_temp setVariable ["xCamModData",_model,false];
				_temp setVariable ["xCamFirstData",format["%1",_data],false];_temp setVariable ["xCamFirstType",(typeof _temp),false];
				if(!(format["%1",(_x getvariable "xCamScaleVal")] in ["<null>","any"])) then {_temp setVariable ["xCamScaleVal",(_x getvariable "xCamScaleVal"),false]} else {_temp setVariable ["xCamScaleVal","1",false]};
				if(!(format["%1",(_x getvariable "xCamAslVal")] in ["<null>","any"])) then {_temp setVariable ["xCamAslVal",(_x getvariable "xCamAslVal"),false]} else {_temp setVariable ["xCamAslVal","-100",false]};
				if(!(format["%1",(_x getvariable "xCamPitchVal")] in ["<null>","any"])) then {_temp setVariable ["xCamPitchVal",(_x getvariable "xCamPitchVal"),false]} else {_temp setVariable ["xCamPitchVal","[0,0,0]",false]};
				if(!(format["%1",(_x getvariable "xCamSimMode")] in ["<null>","any"])) then {_temp setVariable ["xCamSimMode",(_x getvariable "xCamSimMode"),false]} else {_temp setVariable ["xCamSimMode","1",false]};
				_temp setVariable ["xCamFirstValue",format["%1",[(call compile (_temp getvariable "xCamScaleVal")),(call compile (_temp getvariable "xCamAslVal")),(call compile (_temp getvariable "xCamPitchVal"))]],false];
				_temp setVariable ["xCamOldValue",format["%1",[(call compile (_temp getvariable "xCamScaleVal")),(call compile (_temp getvariable "xCamAslVal")),(call compile (_temp getvariable "xCamPitchVal"))]],false];
				xCam_Selected_Objects pushback _temp;
				if(_isOne) then {call compile format["%1 pushback _temp",xCam_Cur_Obj_Group]} else {call compile format["%1 pushback _temp",(_data select 2)]};
				if(_curID >= 0) then {_temp setVariable ["xCamPreId",format["%1",_curID],false]};
				_index = lbAdd [2107, format["%1",(typeof _x)]];
				lbSetData [2107, _index, _type];
				lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
				lbSetPicture [2107, _index, _pic];
				lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
				lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _temp),(_temp getvariable "xCamScaleVal"),(_temp getvariable "xCamPitchVal"),(_temp getvariable "xCamAslVal")]];
				ctrlSetText[1504, str(_temp)];ctrlSetText[2027, format[" Copy selection ... %1",(count xCam_Selected_Objects)]];
			};
		};
		
	}	foreach _selection;

	if(count xCam_Selected_Objects > 1) then
	{
		if(_isRef >= 0) then {xCam_Ref_Obj = (xCam_Selected_Objects select _isRef)} else {xCam_Ref_Obj = (xCam_Selected_Objects select 0)};
		[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
		[73,1,(count xCam_Selected_Objects)] spawn xCam_fMessageBox;
	};
	if(count _selection > 1) then
	{
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Key_Repeat = 0;xCam_Loading = false;