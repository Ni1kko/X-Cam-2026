//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_sting","_array","_val","_data"];

_string = _this;_val = "";_data = [];_array = toArray(_string);

{if(_forEachIndex < ((count _array) - 2)) then {_data pushback _x}} foreach _array;
_val = toString(_data);

_val