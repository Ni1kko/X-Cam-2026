//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_sting","_array","_val","_char"];

_char = [65533,45,33,36,37,38,47,40,41,61,63,92,39,32,44,46,58,59,42,43,96,123,125,94,60,62,64];

_string = _this select 0;_val = true;
_array = toArray(_string);

if(count _array > 0) then
{
	if(({_x in _array} count _char) > 0) then {_val = false};
}
else
{
	_val = false;
};
_val