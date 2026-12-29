//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_data","_i","_c","_a","_ctrls"];

_data = [];_i = 0;_c = 0;_a = 0;_ctrls = [37,39,28,30,32,34,24,26];

while{_i < count xCam_Status_Index} do
{
	_c = 0;_a = 0;
	_data = [_i] call xCam_fLoadSglStat;
	for "_c" from 0 to ((count _data) - 1) do
	{
		if(((_data select _c) select 0) == 1) then {_a = _c};
	};
	(xCam_Status_Index select _i) set[0, _a];
	xCam_Status_Data set [(count xCam_Status_Data), _data];
	ctrlSetText[(_ctrls select _i), (((xCam_Status_Data select _i) select ((xCam_Status_Index select _i) select 0)) select 2)];
	_i = _i + 1;
};