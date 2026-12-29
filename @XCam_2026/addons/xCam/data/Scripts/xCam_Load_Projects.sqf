//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_dataBase","_string","_action1","_action2","_action3","_i","_c","_a","_e","_isDB","_idx","_entry","_obj","_type","_pos","_dir","_data","_val","_first","_f","_dStr","_cdata","_pfi","_pic","_result"];

_dataBase = xCam_Preload_Pro;_string = "";_i = 0;_c = 0;_a = 0;_e = 0;_action1 = true;_isDB = false;_idx = 0;_pfi = [];_pic = "";_result = false;
_entry = "";_action2 = true;_action3 = true;_data = [];_val = [];_first = true;_f = 0;_dStr = "";_cdata = [];_obj = objNull;_type = "";_pos = [];_dir = 0;

if(!(xCam_Prefab_Objects)) then
{
	if(count _dataBase > 0) then
	{
		if(!(xCam_Unit_Selected == xCam_Logic)) then
		{
			[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
			sleep 0.5;
		};
		ctrlshow [2750, true];ctrlenable [2750, true];xCam_File_Load = true;xCam_Prefab_Ids = [];
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		ctrlSetText[2027, " Loading project ..."];
		{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
		{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
		
		for "_f" from 0 to ((count _dataBase) - 1) do
		{
			_string = (_dataBase select _f);_action1 = true;_i = 0;_c = 0;_pfi = [];
			if(!(_string in xCam_Active_Projects)) then
			{
				xCam_Cur_Obj_Group = format["%1_%2_%3",xCam_World,_string,_i];
				ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
				call compile format["%1 = []",xCam_Cur_Obj_Group];
				if(_f == ((count _dataBase) - 1)) then
				{
					xCam_Cur_Pro_Name = _string;
					lbclear 2107;_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];
				};
				
				xCam_Active_Projects pushback _string;
				
				_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], "lastpos", "STRING"] call iniDB_read;
				if(str(inidb_errno) == "true") then
				{
					_data = (call compile _entry);
					
					xCam_curPos set[0, ((_data select 1) select 0)];xCam_curPos set[1, ((_data select 1) select 1)];
					xCam_Cam_Para set[0, ((_data select 2) select 0)];xCam_Cam_Para set[1, ((_data select 2) select 1)];xCam_Cam_Para set[2, ((_data select 2) select 2)];xCam_Cam_Para set[3, ((_data select 2) select 3)];
					xCam_Cam_Para set[4, ((_data select 2) select 4)];xCam_Cam_Para set[5, ((_data select 2) select 5)];xCam_Cam_Para set[6, ((_data select 2) select 6)];xCam_Cam_Para set[7, ((_data select 2) select 7)];
					
					xCam_Logic setpos (_data select 1);xCam_Logic setdir (xCam_Cam_Para select 7);
					
					xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);xCam_c = (call compile xCam_d);
					xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
					xCam_Cam camsetpos xCam_p;
					xCam_Cam camCommit 0;
					sleep 0.1;
				};
				
				while{_action1 && xCam_File_Load} do
				{
					_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], format["obj_%1",_c], "STRING"] call iniDB_read;
					if(str(inidb_errno) == "true") then
					{
						_action2 = true;_a = 0;_data = [];
						while{_action2} do
						{
							_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], format["dat_%1",_a], "STRING"] call iniDB_read;
							if(str(inidb_errno) == "true") then
							{
								_array = (call compile _entry);
								if((_array select 1) == "<null>") then {_array pushback "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
								_data pushback _array;
								_a = _a + 1;
							}
							else
							{
								_action2 = false;
							};
						};
						_action3 = true;_c = 0;
						while{_action3 && xCam_File_Load} do
						{
							_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], format["obj_%1",_c], "STRING"] call iniDB_read;
							if(str(inidb_errno) == "true") then
							{
								_val = (call compile _entry);
								{
									_type = ((_data select (_x select 0)) select 0);
									_obj = createVehicle [_type, (call compile (_x select 4)), [], 0, "NONE"];
									if(!(xCam_Sim)) then {_obj enableSimulation false;_obj allowDamage false};
									_obj setdir (_x select 1);
									if((_x select 5) == -100) then {_obj setposATL (call compile (_x select 4))} else {_obj setposASL [((call compile (_x select 4)) select 0),((call compile (_x select 4)) select 1),(_x select 5)]};
									if((_x select 7) == 0) then {_obj setVectorUp [0,0,1]} else {_obj setVectorUp (surfacenormal (getPosATL _obj))};
									if(_f == ((count _dataBase) - 1)) then
									{
										call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
										if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
										_index = lbAdd [2107, _type];lbSetData [2107, _index, _type];
										lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
										lbSetPicture [2107, _index, ((_data select (_x select 0)) select 1)];
										lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
										_obj setVariable ["xCamPicData",((_data select (_x select 0)) select 1),false];
										_obj setVariable ["xCamModData",((_data select (_x select 0)) select 2),false];
										_obj setVariable ["xCamScaleVal",format["%1",(_x select 3)],false];
										_obj setVariable ["xCamAslVal",format["%1",(_x select 5)],false];
										_obj setVariable ["xCamPitchVal",format["%1",(_x select 6)],false];
										_obj setVariable ["xCamSlopeVal",format["%1",(_x select 7)],false];
										_obj setVariable ["xCamSimMode",format["%1",(_x select 8)],false];
										_cdata = [(call compile (_x select 4)) call KK_fPositionToString,(_x select 1),xCam_Cur_Obj_Group];
										_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamOldData",format["%1",_cdata],false];
										_obj setVariable ["xCamFirstData",format["%1",_cdata],false];_obj setVariable ["xCamProName",xCam_Cur_Pro_Name,false];_obj setVariable ["xCamFirstType",(typeof _obj),false];
										_obj setVariable ["xCamFirstValue",format["%1",[(_x select 3),(_x select 5),(_x select 6)]],false];_obj setVariable ["xCamOldValue",format["%1",[(_x select 3),(_x select 5),(_x select 6)]],false];
										lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _obj),(_obj getvariable "xCamScaleVal"),(_obj getvariable "xCamPitchVal"),(_obj getvariable "xCamAslVal")]];
									}
									else
									{
										call compile format["%1 pushback _obj",xCam_Cur_Obj_Group];
										_obj setVariable ["xCamPicData",((_data select (_x select 0)) select 1),false];
										_obj setVariable ["xCamModData",((_data select (_x select 0)) select 2),false];
										_obj setVariable ["xCamScaleVal",format["%1",(_x select 3)],false];
										_obj setVariable ["xCamAslVal",format["%1",(_x select 5)],false];
										_obj setVariable ["xCamPitchVal",format["%1",(_x select 6)],false];
										_obj setVariable ["xCamSlopeVal",format["%1",(_x select 7)],false];
										_obj setVariable ["xCamSimMode",format["%1",(_x select 8)],false];
										_cdata = [(call compile (_x select 4)) call KK_fPositionToString,(_x select 1),xCam_Cur_Obj_Group];
										_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamOldData",format["%1",_cdata],false];
										_obj setVariable ["xCamFirstData",format["%1",_cdata],false];_obj setVariable ["xCamProName",_string,false];_obj setVariable ["xCamFirstType",(typeof _obj),false];
										_obj setVariable ["xCamFirstValue",format["%1",[(_x select 3),(_x select 5),(_x select 6)]],false];_obj setVariable ["xCamOldValue",format["%1",[(_x select 3),(_x select 5),(_x select 6)]],false];
									};
									if((_x select 2) >= 0) then
									{
										if(!((_x select 2) in _pfi)) then
										{
											_pfi pushback (_x select 2);
											_obj setVariable ["xCamPreId",format["%1",((count _pfi) - 1)],false];
											xCam_Prefab_Ids pushback (count xCam_Prefab_Ids);
										}
										else
										{
											_e = (_pfi find (_x select 2));
											_obj setVariable ["xCamPreId",format["%1",_e],false];
										};
									};
									if((xCam_Edit_Values select 5) > 0) then {[_obj,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel};
									ctrlSetText[2027, format[" Loading project %1 ... %2",xCam_Cur_Obj_Group,(count (call compile xCam_Cur_Obj_Group))]];
									ctrlSetText[1504, str(_obj)];
									
								}	foreach _val;
								
								_c = _c + 1;
							}
							else
							{
								_action3 = false;
							};
						};
						if(!(xCam_File_Load)) then {_action3 = false};
					}
					else
					{
						_action1 = false;
					};
				};
				if(!(xCam_File_Load)) then {_action1 = false;_f = (count _dataBase)};
			};
		};
		ctrlshow [2750, false];ctrlenable [2750, false];
		sleep 0.3;
		{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
	}
	else
	{
		hintc "No project found.";
	};
}
else
{
	[29,1] spawn xCam_fMessageBox;
};
xCam_Preload_Pro = [];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);