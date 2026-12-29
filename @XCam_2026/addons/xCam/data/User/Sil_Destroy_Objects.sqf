//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_pos","_val","_i","_array"];

_pos = _this select 0;_val = call compile (_this select 1);_array = [];_i = 0;

_array = nearestObjects [_pos, [], _val];
if(count _array > 0) then {{_x setdamage 1} foreach _array};