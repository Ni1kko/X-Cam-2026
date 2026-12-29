disableSerialization;

xCam_Font_Set = [];
private _configData = configFile >> "CfgFontFamilies";

for "_i" from 0 to ((count _configData) - 1) do {
    private _entry = _configData select _i;
    if (isClass _entry) then {
        private _fname = configName _entry;
        if !(_fname in xCam_Font_Set) then {
            xCam_Font_Set pushBack _fname;
        };
    };
};

private _prefIdx = xCam_Font_Set find "RobotoCondensed";
if (_prefIdx < 0) then { _prefIdx = xCam_Font_Set find "PuristaMedium"; };
if (_prefIdx >= 0 && {!isNil "cXam_Color_Array"}) then {
    {
        if (_x < count cXam_Color_Array) then {
            private _pair = (cXam_Color_Array select _x) select 0;
            if (_pair isEqualType [] && {count _pair == 2}) then {
                _pair set [0, _prefIdx];
            };
        };
    } forEach [24, 25, 26, 27, 28, 29];
};
