//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////
disableSerialization;

private ["_string","_od","_pos","_obj","_type","_i","_c","_a","_data","_index","_entry","_pref","_action1","_action2","_action3","_first","_prea","_dif","_height"];

_string = _this select 0;_mode = _this select 1;_pos = [];_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;_first = true;
_entry = "";_c = 0;_a = 0;_action1 = true;_action2 = true;_action3 = true;_od = -1;_prea = 0;_dif = 0;_height = 0;_ih = 0;

xCam_Selected_Objects = [];xCam_PreSelected_Objects = [];

_pref = [(getPosATL xCam_Logic select 0),(getPosATL xCam_Logic select 1),0];_height = ((ATLtoASL _pref) select 2);

xCam_Cur_Obj_Group = format["%1_%2_%3",xCam_World,xCam_Cur_Pro_Name,_i];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, format[" Insert prefab %1 ...",_string]];
{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];

if(_mode == 1) then
{
	xCam_Old_Obj_Group = xCam_Cur_Obj_Group;
	xCam_Old_Pro_Name = xCam_Cur_Pro_Name;
	xCam_Cur_Obj_Group = "xCam_Prefab_Data";
	xCam_Cur_Pro_Name = "Prefab";
	call compile format["%1 = []",xCam_Cur_Obj_Group];
	ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
	lbclear 2107;
}
else
{
	_od = [0] call xCam_fGetNextGroup;
};

while{_action1} do
{
	_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], format["obj_%1",_c], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		_action2 = true;_a = 0;_data = [];xCam_File_Load = true;
		while{_action2} do
		{
			_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], format["dat_%1",_a], "STRING"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_data pushback (call compile _entry);
				_a = _a + 1;
			}
			else
			{
				_action2 = false;
			};
		};
		_action3 = true;_c = 0;
		while{_action3} do
		{
			_entry = [format["xCam\Library_Pre\%1",_string], format["%1",_string], format["obj_%1",_c], "STRING"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_val = (call compile _entry);
				if(_first) then 
				{
					_first = false;
					_type = ((_data select ((_val select 0) select 0)) select 0);
					_obj = createVehicle [_type, [(_pref select 0),(_pref select 1),((call compile ((_val select 0) select 1)) select 2)], [], 0, "NONE"];
					if(!(xCam_Sim)) then {_obj enableSimulation false;_obj allowDamage false};
					_obj setdir ((_val select 0) select 2);
					if((count (_val select 0)) == 3) then
					{
						_obj setposATL [(_pref select 0),(_pref select 1),((call compile ((_val select 0) select 1)) select 2)];
						_obj setVariable ["xCamScaleVal","1",false];_obj setVariable ["xCamAslVal","-100",false];_obj setVariable ["xCamPitchVal","[0,0,0]",false];
						_obj setVariable ["xCamSimMode","1",false];_obj setVariable ["xCamSlopeVal","0",false];
						_obj setVariable ["xCamFirstValue","[1,0,[0,0,0]]",false];_obj setVariable ["xCamOldValue","[1,0,[0,0,0]]",false];
					}
					else
					{
						if(((_val select 0) select 4) == -100) then
						{
							_obj setposATL [(_pref select 0),(_pref select 1),((call compile ((_val select 0) select 1)) select 2)];
							_obj setVariable ["xCamAslVal","-100",false];
						}
						else
						{
							_obj setposASL [(_pref select 0),(_pref select 1),(_height + ((call compile ((_val select 0) select 1)) select 2))];
							_obj setVariable ["xCamAslVal",format["%1",(_height + ((call compile ((_val select 0) select 1)) select 2))],false];
						};
						_obj setVariable ["xCamScaleVal",format["%1",((_val select 0) select 3)],false];_obj setVariable ["xCamPitchVal",format["%1",((_val select 0) select 5)],false];
						_obj setVariable ["xCamSimMode",format["%1",((_val select 0) select 6)],false];_obj setVariable ["xCamSlopeVal",format["%1",((_val select 0) select 7)],false];
						_obj setVariable ["xCamFirstValue",format["[%1,%2,%3]",((_val select 0) select 3),_height,((_val select 0) select 5)],false];
						_obj setVariable ["xCamOldValue",format["[%1,%2,%3]",((_val select 0) select 3),((_val select 0) select 4),((_val select 0) select 5)],false];
					};
					_obj setVectorUp [0,0,1];_prea = ((ATLtoASL (getPosATL _obj)) select 2);
					xCam_Selected_Objects pushback _obj;
					call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
					if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
					_index = lbAdd [2107, _type];lbSetData [2107, _index, _type];
					lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
					lbSetPicture [2107, _index, ((_data select ((_val select 0) select 0)) select 1)];
					lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
					lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
					_obj setVariable ["xCamPicData",((_data select ((_val select 0) select 0)) select 1),true];
					_obj setVariable ["xCamModData",((_data select ((_val select 0) select 0)) select 2),true];
					_cdata = [[(_pref select 0),(_pref select 1),((call compile ((_val select 0) select 1)) select 2)] call KK_fPositionToString,((_val select 0) select 2),xCam_Cur_Obj_Group];
					_obj setVariable ["xCamObjData",format["%1",_cdata],true];_obj setVariable ["xCamOldData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",true];
					_obj setVariable ["xCamFirstData",format["%1",_cdata],true];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,true];_obj setVariable ["xCamFirstType",format["%1",(typeof _obj)],true];
					_obj setVariable ["xCamOldValue",format["%1",[(call compile (_obj getvariable "xCamScaleVal")),(call compile (_obj getvariable "xCamAslVal")),(call compile (_obj getvariable "xCamPitchVal"))]],false];
					ctrlSetText[1504, str(_obj)];
					if(_od >= 0) then
					{
						_obj setVariable ["xCamPreId",format["%1",_od],false];
						if((ctrlText 4102) == "Object groups") then
						{
							if((lbsize 4105) == 0) then {_index = lbAdd [4105, ""];lbSetData [4105, _index, ""]};
							_index = lbAdd [4105, format["Group_%1 ( id %2 )",(lbsize 4105),_od]];lbSetData [4105, _index, format["%1",_od]];
							lbSetPicture [4105, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
							lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];
							lbsetcolor[4105, _index, ((cXam_Color_Array select 7) select 0)];
						};
					};
				};
				{
					if((_foreachIndex == 0) && (_c == 0)) then
					{
						//nothing todo
					}
					else
					{
						_type = ((_data select (_x select 0)) select 0);
						_pos = [((_pref select 0) + ((call compile (_x select 1)) select 0)),((_pref select 1) + ((call compile (_x select 1)) select 1)),((call compile (_x select 1)) select 2)];
						_obj = createVehicle [_type, _pos, [], 0, "NONE"];
						if(!(xCam_Sim)) then {_obj enableSimulation false;_obj allowDamage false};
						_obj setdir (_x select 2);
						
						
						if(count _x == 3) then
						{
							_obj setposATL _pos;
							_obj setVariable ["xCamScaleVal","1",false];_obj setVariable ["xCamAslVal","-100",false];_obj setVariable ["xCamPitchVal","[0,0,0]",false];
						}
						else
						{
							if((_x select 4) == -100) then
							{
								_obj setposATL _pos;_dif = 0;
								_obj setVariable ["xCamAslVal","-100",false];
							}
							else
							{
								_obj setposASL [(_pos select 0),(_pos select 1),(_prea + (_x select 4))];
								_dif = ((ATLtoASL (getPosATL _obj)) select 2);
								_obj setVariable ["xCamAslVal",format["%1",_dif],false];
							};
							_obj setVariable ["xCamScaleVal",format["%1",(_x select 3)],false];_obj setVariable ["xCamPitchVal",format["%1",(_x select 5)],false];
						};
						
						_obj setVariable ["xCamSlopeVal","0",false];
						_obj setVectorUp [0,0,1];
						xCam_Selected_Objects pushback _obj;
						call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
						if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
						_index = lbAdd [2107, _type];lbSetData [2107, _index, _type];
						lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
						lbSetPicture [2107, _index, ((_data select (_x select 0)) select 1)];
						lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
						lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
						_obj setVariable ["xCamPicData",((_data select (_x select 0)) select 1),true];_obj setVariable ["xCamModData",((_data select (_x select 0)) select 2),true];_obj setVariable ["xCamSimMode",format["%1",((_val select 0) select 6)],false];
						_cdata = [_pos call KK_fPositionToString,(_x select 2),xCam_Cur_Obj_Group];
						_obj setVariable ["xCamObjData",format["%1",_cdata],true];_obj setVariable ["xCamOldData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",true];
						_obj setVariable ["xCamFirstData",format["%1",_cdata],true];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,true];_obj setVariable ["xCamFirstType",format["%1",(typeof _obj)],true];
						_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_obj getvariable "xCamScaleVal")),(call compile (_obj getvariable "xCamAslVal")),(call compile (_obj getvariable "xCamPitchVal"))]],false];
						_obj setVariable ["xCamOldValue",format["%1",[(call compile (_obj getvariable "xCamScaleVal")),(call compile (_obj getvariable "xCamAslVal")),(call compile (_obj getvariable "xCamPitchVal"))]],false];
						ctrlSetText[1504, str(_obj)];ctrlSetText[2027, format[" Insert prefab %1 ... %2",_string,(count xCam_Selected_Objects)]];
						if((xCam_Edit_Values select 5) > 0) then {[_obj,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel};
						if(_od >= 0) then
						{
							_obj setVariable ["xCamPreId",format["%1",_od],false];
						};
					};
				}	foreach _val;
				if(xCam_File_Load) then {_c = _c + 1} else {_action1 = false;_action3 = false};
			}
			else
			{
				_action3 = false;
			};
		};
		if(!(xCam_File_Load)) then 
		{
			{deletevehicle _x} foreach xCam_Selected_Objects;
			xCam_Selected_Objects = [];
		}
		else
		{
			if((count xCam_Selected_Objects > 0) && (_mode == 0)) then
			{
				xCam_Ref_Obj = (xCam_Selected_Objects select 0);
				[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
			}
			else
			{
				xCam_Selected_Objects = [];[60,1] spawn xCam_fMessageBox;
			};
			xCam_File_Load = false;
		};
	}
	else
	{
		_action1 = false;
	};
};
if(_c == 0) then {[35,1] spawn xCam_fMessageBox;};xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};