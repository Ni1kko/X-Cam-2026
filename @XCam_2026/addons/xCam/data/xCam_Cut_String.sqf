//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_string","_array","_val","_char","_i","_action","_data"];

_string = _this select 0;_val = "";_action = true;
_array = toArray(_string);_char = 0;_data = [];
_i = ((count _array) - 1);

while{_action} do
{
	_char = (_array select _i);
	if(_char == 47) then
	{
		_i = _i + 1;
		while{_i < count _array} do
		{
			_data pushback (_array select _i);
			_i = _i + 1;
		};
		_val = toString(_data);
		_action = false;
	}
	else
	{
		_i = _i - 1;
		if(_i < 0) then {_action = false};
	};
};
_val