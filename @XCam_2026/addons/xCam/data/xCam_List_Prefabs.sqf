//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_data","_entry","_action","_index"];

_data = [];_entry = "";_action = true;_i = 0;_index = 0;

while{_action} do
{
	_entry = ["xCam\Library_Pre\_xCamPrefabs", "Prefabs", format["pre_%1",_i], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(_entry in _data)) then
		{
			_data pushback _entry;
			if((lbsize 4105) == 0) then {_index = lbAdd [4105, ""];lbSetData [4105, _index, ""]};
			_index = lbAdd [4105, _entry];lbSetData [4105, _index, _entry];
			lbSetPicture [4105, _index, "\a3\ui_f\data\map\markers\nato\b_unknown.paa"];
			lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];
		};
		_i = _i + 1;
	}
	else
	{
		_action = false;
	};
	if((lbsize 4105) > 0) then {lbSetCurSel [4105, 0]};
};
_data

