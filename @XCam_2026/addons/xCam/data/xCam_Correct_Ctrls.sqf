//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos1","_pos2","_i","_c","_array"];

_data = [[1862,1863,1864,1865,1866],[1867,1868,1869,1870],[1871,1872,1873,1874],[1875,1876,1877,1878],[1879,1880,1881,1882],[1883,1884,1885]];_i = 0;_c = 0;_pos1 = [];_pos2 = [];_array = [];

for[{_i = 0},{_i < (count _data)},{_i = _i + 1}] do
{
	_array = (_data select _i);_c = 1;
	for[{_c = 0},{_c < (count _array)},{_c = _c + 1}] do
	{
		_pos1 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_array select (_c - 1))));
		_pos2 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_array select _c)));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_array select _c)) ctrlSetPosition [(_pos2 select 0),((_pos1 select 1) + (((_pos2 select 3) / 2) * SafeZoneH)),(_pos2 select 2),(_pos2 select 3)];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_array select _c)) ctrlCommit 0;
	};
};