//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_data1","_data2","_data3","_data4","_data5","_data6","_i","_value1","_value2","_value3","_value4","_value5","_c","_mode"];

_data3 = "0";_i = 0;_data4 = [];_data5 = [];_data6 = [];_value1 = "";_value2 = 0;_value3 = "0";_value4 = "0";_c = 2;_mode = 0;_value5 = 0;

_data1 = format["%1",(_this select 0)];_data2 = toArray(_data1);

if(!(46 in _data2)) then
{
	_data3 = format["%1",(_this select 0)];
}
else
{
	if(count _data2 > 0) then
	{
		for [{_i = 0},{_i < count _data2},{_i = _i + 1}] do
		{
			if((_data2 select _i) != 46) then
			{
				_data4 pushback (_data2 select _i);
			}
			else
			{
				_value1 = toString(_data4);_value2 = call compile _value1;
				if(format["%1",((_this select 0) - _value2)] != "0") then
				{
					_value3 = format["%1",((_this select 0) - _value2)];_data5 = toArray(_value3);_c = 2;
					while{_c < count _data5} do {if((_data5 select _c) != 46) then {if((count _data6) < 3) then {_data6 pushback (_data5 select _c)} else {_c = count _data5}};_c = _c + 1};
					_value4 = toString(_data6);_i = (count _data2);
					if(((_this select 0) - _value2) < 1) then {_data3 = format["%1.%2",_value2,_value4]} else {_data3 = format["%1.%2",(_value2 + 1),_value4]};
				}
				else
				{
					_i = (count _data2);_data3 = format["%1",(_this select 0)];
				};
			};
		};
	};
};
_data3