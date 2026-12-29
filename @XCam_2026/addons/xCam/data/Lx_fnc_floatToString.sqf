// Function by Killzone_Kid

private "_arr";
_arr = toArray str (_this % 1);
_arr set [0, 'x'];
_arr = _arr - ['x'];
toString (toArray str (_this - _this % 1) + _arr)