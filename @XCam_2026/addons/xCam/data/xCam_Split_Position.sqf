//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_i","_array","_data","_string","_action","_val","_pos1","_pos2","_pos3","_pos0","_p"];

_string = _this select 0;_data = [];_action = true;_array = [];_val = "";_pos1 = [];_pos2 = [];_pos3 = [];_p = 1;

_data = toArray(_string);_i = 0;

for "_i" from 0 to ((count _data) - 1) do
{
	if((_data select _i) == 44) then
	{
		_p = _p + 1;
	}
	else
	{
		if(!((_data select _i) in [91,93])) then {call compile format["_pos%1 pushback %2",_p,(_data select _i)]};
	};
};
_array = [(toString(_pos1)),(toString(_pos2)),(toString(_pos3))];
_array