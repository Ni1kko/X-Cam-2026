//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_objects","_i","_obj","_xmin","_xmax","_ymin","_ymax","_bbxmax","_bbzmax","_zmax","_array"];

_objects = _this;_obj = objNull;_xmin = 1000000;_xmax = 0;_ymin = 1000000;_ymax = 0;_zmax = 0;_bbxmax = 0;_bbzmax = 0;_i = 0;_array = [];

for "_i" from 0 to ((count _objects) - 1) do
{
	_obj = (_objects select _i);
	if(((getPosATL _obj) select 0) < _xmin) then {_xmin = ((getPosATL _obj) select 0)};
	if(((getPosATL _obj) select 0) > _xmax) then {_xmax = ((getPosATL _obj) select 0)};
	if(((getPosATL _obj) select 1) < _ymin) then {_ymin = ((getPosATL _obj) select 1)};
	if(((getPosATL _obj) select 1) > _ymax) then {_ymax = ((getPosATL _obj) select 1)};
	if(((getPosATL _obj) select 2) > _zmax) then {_zmax = ((getPosATL _obj) select 2)};
	if(((boundingBoxReal _obj select 1) select 0) > _bbxmax) then {_bbxmax = ((boundingBoxReal _obj select 1) select 0)};
	if(((boundingBoxReal _obj select 1) select 1) > _bbxmax) then {_bbxmax = ((boundingBoxReal _obj select 1) select 1)};
	if(((boundingBoxReal _obj select 1) select 2) > _bbzmax) then {_bbzmax = ((boundingBoxReal _obj select 1) select 2)};
};
_array = [(_xmin - _bbxmax),(_xmax + _bbxmax),(_ymin - _bbxmax),(_ymax + _bbxmax),(_zmax + (_bbzmax * 2))];
_array

