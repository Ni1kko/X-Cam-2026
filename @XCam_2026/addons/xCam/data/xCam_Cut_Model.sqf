//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_string","_array","_val","_char","_i","_action","_data"];

_string = _this select 0;_val = "";_action = true;
_array = toArray(_string);_char = 0;_data = [];_i = 1;

if(count _array > 1) then
{
	while{_action} do
	{
		_char = (_array select _i);
		if(_char == 46) then
		{
			_val = toString(_data);
			_action = false;
		}
		else
		{
			_data pushback (_array select _i);
			_i = _i + 1;
		};
	};
};
_val