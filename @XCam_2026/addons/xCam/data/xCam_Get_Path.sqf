//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_i","_array","_data","_String","_action","_val","_text"];

_String = _this select 0;_data = [];_action = true;_array = [];_val = "";_text = [];

_data = toArray(_String);_i = 1;

while{(_action && (_i < count _data))} do
{
	if((_data select _i) == 92) then
	{
		_array pushback toLower(toString(_text));
		if(count _array == 3) then
		{
			_action = false;
		}
		else
		{
			_text = [];_i = _i + 1;
		};
	}
	else
	{
		_text pushback (_data select _i);
		_i = _i + 1;
	};
};
if(count _array == 1) then {_array set[1,"x"]};
if(count _array == 2) then {_array set[2,"y"]};
_array