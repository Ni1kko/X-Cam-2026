//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_mode","_i","_result","_array","_c","_action"];

_string = _this select 0;_mode = _this select 1;_i = 0;_result = true;_array = [];_c = 0;_action = true;

if(_mode == 5) then
{
	for [{_i = 0},{_i < count xCam_Temp_Favorite},{_i = _i + 1}] do
	{
		if(format["%1",((xCam_Temp_Favorite select _i) select 0)] == format["%1",_string]) then {_result = false;_i = count xCam_Temp_Favorite};
	};
}
else
{
	if(_mode == 0) then
	{
		for [{_i = 0},{_i < count xCam_Multi_Objects},{_i = _i + 1}] do
		{
			if(format["%1",((xCam_Multi_Objects select _i) select 0)] == format["%1",_string]) then {_result = false;_i = count xCam_Multi_Objects};
		};
	}
	else
	{
		if(_mode == 1) then
		{
			for [{_i = 0},{_i < count xCam_Multi_Objects},{_i = _i + 1}] do
			{
				if(((xCam_Multi_Objects select _i) select 0) == _string) then {_c = _c + 1};
			};
			_result = _c;
		}
		else
		{
			for [{_i = 0},{_i < count xCam_Multi_Objects},{_i = _i + 1}] do
			{
				if((((xCam_Multi_Objects select _i) select 0) == _string) && (_action)) then
				{
					_action = false;
				}
				else
				{
					_array pushback (xCam_Multi_Objects select _i);
				};
			};
			_result = _array;
		};
	};
};
_result