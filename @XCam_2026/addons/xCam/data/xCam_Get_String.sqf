//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_i","_array","_data","_String","_action","_val","_back"];

_String = _this select 0;_data = [];_action = true;_array = [];_val = "";_back = true;

_data = toArray(_String);_i = ((count _data) - 1);

while{(_action && (_i >= 0))} do
{
	if((_data select _i) == 32) then
	{
		if(count _this == 1) then
		{
			while{(_back && (_i < count _data))} do
			{
				_i = _i + 1;
				_array pushback (_data select _i);
			};
		}
		else
		{
			while{(_back && (_i < ((count _data) - 5)))} do
			{
				_i = _i + 1;
				_array pushback (_data select _i);
			};
		};
		_val = toString(_array);_action = false;_back = false;
	}
	else
	{
		_i = _i - 1;
	};
};

_val