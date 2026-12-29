//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_data","_entry","_action","_index","_cData","_pos"];

_data = [];_entry = "";_action = true;_i = 1;_index = 0;_cData = [];_pos = "";

while{_action} do
{
	_entry = ["xCam\xCamPositions", xCam_World, format["pos_%1",_i], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		_cData = call compile _entry;
		_pos = (_cData select 0);
		_data pushback _pos;
		if((lbsize 4205) == 0) then {_index = lbAdd [4205, ""];lbSetData [4205, _index, ""]};
		_index = lbAdd [4205, _pos];lbSetData [4205, _index, format["%1",_cData]];
		lbSetPicture [4205, _index, "\a3\ui_f_curator\data\logos\arma3_curator_eye_32_ca.paa"];
		lbSetPictureColor [4205, _index, ((cXam_Color_Array select 36) select 0)];
		_i = _i + 1;
	}
	else
	{
		_action = false;
	};
	if((lbsize 4205) > 0) then {lbSetCurSel [4205, 0]};
};
_data