//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_data","_array","_i"];

_data = (_this select 0);_array = [];_i = ((count _data) - 1);

while{_i >= 0} do
{
	_array pushback (_data select _i);_i = _i - 1;
};
_array