//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_i","_data","_entry","_action","_index","_cData","_pos","_a","_pic"];

_string = _this select 0;_data = [];_entry = "";_action = true;_i = 0;_index = 0;_cData = [];_pos = "";_a = 0;lbclear 4305;_pic = "";

while{_action} do
{
	_entry = [format["xCam\Library_P3D\%1",_string], "Model", format["idx_%1",_a], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		_cData = (call compile _entry);
		//if((_cData select 1) == "<null>") then {_pic = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"} else {_pic = (_cData select 1)};
		_index = lbAdd [4305, format["%1",_cData]];
		lbSetData [4305, _index, format["%1",_cData]];
		lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
		lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
		lbSetTooltip [4305, _index, format["%1",_cData]];
		_a = _a + 1;
	}
	else
	{
		_action = false;
	};
};
lbSetCurSel [4305, 0];