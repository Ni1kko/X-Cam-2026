//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_dbDel","_i","_isDB","_idx","_entry"];

_string = _this select 0;_i = 0;_dbDel = true;_isDB = false;_idx = "";_entry = "";

_isDB = "xCam\Library_Pro\_xCamProjects" call iniDB_exists;
if(_isDB) then
{
	_dbDel = ["xCam\Library_Pro\_xCamProjects", xCam_World] call iniDB_deletesection;
};
if(_dbDel) then
{
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
		sleep 0.5;
	};
	xCam_All_Projects pushback _string;xCam_Cur_Pro_Name = _string;
	xCam_Active_Projects pushback xCam_Cur_Pro_Name;
	xCam_Cur_Obj_Group = format["%1_%2_%3",xCam_World,_string,xCam_Obj_Cur_ID];
	ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
	call compile format["%1 = []",xCam_Cur_Obj_Group];
	lbclear 2107;_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];
	for "_i" from 0 to ((count xCam_All_Projects) - 1) do
	{
		_idx = (xCam_All_Projects select _i);
		_entry = ["xCam\Library_Pro\_xCamProjects", xCam_World, format["pro_%1",_i], _idx] call iniDB_write;
	};
	_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,xCam_Cur_Pro_Name], "Group_0", "count", 0] call iniDB_write;
};

[] execVM "\xCam\xCam\data\xCam_Close_List.sqf";

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);