disableSerialization;

params [["_mode", 0, [0]]];

private _file = [
    ["Library_Obj", "_xCamLibraryObjects"],
    ["Library_Veh", "_xCamLibraryVehicles"]
];

private _blockedCategories = [
    ["emitters","locations","sides","modules","backpacks","weapons (launchers)","weapons (primary)","weapons (handguns)","items (vests)","items (headgear)","intel","explosives","sounds","mines"],
    ["emitters","locations","sides","modules","misc","objects","ammo","backpacks","objects (signs)","wrecks","structures (infrastructure)","structures","objects (sea)","objects (training)","tents","objects (construction)","men (army)","men (racs)","men (sla)","sounds","mines"]
] select _mode;

private _simAllTypes = [
    ["house","thing","thingx","thingeffect","flagcarrier","fire","fountain","vasi","church","house_f","wreck"],
    ["soldier","car","carx","tank","tankx","helicopterrtd","helicopterx","airplane","airplanex","ship","shipx","submarinex","uavpilot"]
] select _mode;

private _badModels = [
    "\a3\weapons_f\dummyweapon.p3d",
    "\a3\weapons_f\empty.p3d",
    "\core\default\default.p3d",
    "bmp"
];

private _fallbackIcon = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa";
private _cfgVehicles = configFile >> "CfgVehicles";
private _cfgVehClasses = configFile >> "CfgVehicleClasses";
private _cfgEdSub = configFile >> "CfgEditorSubcategories";
private _cfgEdCat = configFile >> "CfgEditorCategories";
private _cfgIcons = configFile >> "CfgVehicleIcons";

private _catOrder = [];
private _catMap = createHashMap;
private _itemMap = createHashMap;
private _totalCfg = count _cfgVehicles;
private _hasExtraArg = count _this > 1;
private _tick = 0;

for "_i" from 0 to (_totalCfg - 1) do {
    private _entry = _cfgVehicles select _i;
    if (isClass _entry) then {
        if (getNumber (_entry >> "scope") >= 1) then {
            private _classVeh = toLower (getText (_entry >> "vehicleClass"));
            if !(_classVeh in ["sounds", "mines"]) then {
                private _simType = toLower (getText (_entry >> "simulation"));
                if (_simType in _simAllTypes) then {
                    private _className = configName _entry;
                    private _dispName = getText (_entry >> "displayName");
                    private _model = getText (_entry >> "model");

                    if (_dispName isNotEqualTo "" && {_model isNotEqualTo ""} && {(_dispName find "'") < 0}) then {
                        private _modelLow = toLower _model;
                        if !(_modelLow in _badModels) then {
                            private _nameVeh = "";
                            private _edSub = getText (_entry >> "editorSubcategory");
                            if (_edSub isNotEqualTo "") then {
                                _nameVeh = getText (_cfgEdSub >> _edSub >> "displayName");
                            };
                            if (_nameVeh isEqualTo "" && {_classVeh isNotEqualTo ""}) then {
                                _nameVeh = getText (_cfgVehClasses >> _classVeh >> "displayName");
                            };
                            if (_nameVeh isEqualTo "") then {
                                private _edCat = getText (_entry >> "editorCategory");
                                if (_edCat isNotEqualTo "") then {
                                    _nameVeh = getText (_cfgEdCat >> _edCat >> "displayName");
                                };
                            };

                            if (_nameVeh isNotEqualTo "" && {!((toLower _nameVeh) in _blockedCategories)}) then {
                                if ((_model find ".") < 0) then {
                                    _model = _model + ".p3d";
                                };

                                private _pic = getText (_entry >> "icon");
                                private _prev = "";
                                if (count _pic >= 4 && {(_pic select [(count _pic) - 4, 1]) isEqualTo "."}) then {
                                    _prev = _pic;
                                } else {
                                    private _icon = getText (_cfgIcons >> _pic);
                                    if (count _icon >= 4 && {(_icon select [(count _icon) - 4, 1]) isEqualTo "."}) then {
                                        _prev = _icon;
                                    } else {
                                        _prev = _fallbackIcon;
                                    };
                                };

                                private _faction = getText (_entry >> "faction");
                                private _row = [_className, _nameVeh, _faction, _dispName, _prev, _model];
                                private _list = _catMap get _nameVeh;

                                if (isNil "_list") then {
                                    _catOrder pushBack _nameVeh;
                                    _catMap set [_nameVeh, [_className]];
                                    _itemMap set [_className, _row];
                                    ctrlSetText [1050, format ["Sorting classes ... %1", _nameVeh]];
                                    if (_hasExtraArg) then {
                                        ctrlSetText [1504, format ["Saving classes ... %1", _nameVeh]];
                                    };
                                } else {
                                    if (!(_className in _itemMap) && {((toLower _className) find "base") < 0}) then {
                                        _list pushBack _className;
                                        _itemMap set [_className, _row];
                                    };
                                };
                            };
                        };
                    };
                };
            };
        };
    };
    _tick = _tick + 1;
    if (_tick >= 250) then {
        _tick = 0;
        uiSleep 0.001;
    };
};

private _libDir = (_file select _mode) select 0;
private _libIndex = (_file select _mode) select 1;
private _savedCount = 0;

if (_mode == 0) then {
    xCam_Class_Filter = [];
    ["xCam\xCamSettings", "Class_Filter"] call iniDB_deletesection;
};
[format ["xCam\%1\%2", _libDir, _libIndex], _libIndex] call iniDB_deletesection;

for "_d" from 0 to ((count _catOrder) - 1) do {
    private _catName = _catOrder select _d;
    private _classes = _catMap get _catName;
    [format ["xCam\%1\%2", _libDir, _libIndex], _libIndex, format ["idx_%1", _d], [_catName, count _classes]] call iniDB_write;
    if (_mode == 0) then {
        ["xCam\xCamSettings", "Class_Filter", format ["idx_%1", _d], _catName] call iniDB_write;
        xCam_Class_Filter pushBack _catName;
    };

    private _catDb = format ["xCam\%1\%2", _libDir, _catName];
    [_catDb, _catName] call iniDB_deletesection;
    for "_e" from 0 to ((count _classes) - 1) do {
        private _cls = _classes select _e;
        [_catDb, _catName, format ["idx_%1", _e], _itemMap get _cls] call iniDB_write;
        _savedCount = _savedCount + 1;
    };

    ctrlSetText [2027, format [" Rebuild object library ... %1", _savedCount]];
    ctrlSetText [1050, format ["Saving library ... %1", _catName]];
    if (_hasExtraArg) then {
        ctrlSetText [1504, format ["Saving library ... %1", _catName]];
    };
    uiSleep 0.001;
};

[] call xCam_fnc_dbFlushNow;
if (_mode == 0) then { [68, 20, _savedCount] spawn xCam_fMessageBox; };
