//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_string","_val","_char","_array","_mode","_data"];

_string = _this select 0;_mode = _this select 1;_val = false;
_char = [65533,45,33,36,37,38,47,40,41,61,63,92,39,32,44,46,58,59,42,43,96,123,125,94,60,62,64];
_data = [xCam_All_Projects,xCam_All_Favorites,xCam_All_Prefabs,[]];
_array = toArray(_string);

if(!(_string in (_data select _mode))) then
{
	if(count _array > 0) then
	{
		if(({_x in _array} count _char) == 0) then {_val = true};
	};
};
_val