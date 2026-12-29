// Function by Killzone_Kid

{ _this = if (_forEachIndex == 0 and _forEachIndex != 2) then [
	{_x call Lx_fFloatToString},
	{if (_forEachIndex ==1) then [{_this + "," + (_x call Lx_fFloatToString)},{_this + "," + (str _x)}]}];
} forEach +_this;
format["[%1]",_this]