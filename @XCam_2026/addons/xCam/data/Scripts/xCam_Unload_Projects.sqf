//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_dataBase","_string","_action1","_action2","_action3","_i","_c","_a","_e","_f","_isDB","_idx","_entry","_obj","_type","_pos","_dir","_data","_val"];

_dataBase = _this select 0;_string = "";_i = 0;_c = 0;_a = 0;_e = 0;_f = 0;_action1 = true;_isDB = false;
_idx = 0;_entry = "";_action2 = true;_action3 = true;_data = [];_val = [];_obj = objNull;_type = "";_pos = [];_dir = 0;

if(count _dataBase > 0) then
{
	{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
		sleep 0.5;
	};
	ctrlshow [2750, true];ctrlenable [2750, true];xCam_Prefab_Ids = [];
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Unloading project ..."];
	{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
	ctrlSetText[1504, "Deleting %1 objects ..."];
	
	lbclear 2107;_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];
	xCam_Cur_Pro_Name = "";ctrlSetText[1017, " Project:"];xCam_Cur_Obj_Group = "";
	
	sleep 0.1;
	
	for "_f" from 0 to ((count _dataBase) - 1) do
	{
		_string = (_database select _f);
		_entry = format["%1_%2_%3",xCam_World,_string,_i];
		ctrlSetText[2027, format[" Unloading project %1 ...",_string]];
		ctrlSetText[1504, format["Deleting %1 objects ...",(count (call compile _entry))]];
		{deletevehicle _x} foreach (call compile _entry);
		call compile format["%1 = nil",_entry];
		sleep 0.1;
	};
	
	ctrlshow [2750, false];ctrlenable [2750, false];
	sleep 0.1;
	{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	xCam_Active_Projects = [];
	if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
}
else
{
	hintc "No project found.";
};
if((ctrlText 4102) == "Object groups") then {lbclear 4105};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);