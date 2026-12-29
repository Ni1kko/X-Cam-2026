if (isNil "xCam_DB_Store") then {
    xCam_DB_Store = createHashMap;
    xCam_DB_Dirty = false;
    xCam_DB_FlushHandle = scriptNull;

    private _saved = profileNamespace getVariable ["XCAM_2026_DB", []];
    if (_saved isEqualType []) then {
        {
            _x params [["_dbName", ""], ["_secPairs", []]];
            private _secMap = createHashMap;
            {
                _x params [["_secName", ""], ["_kvPairs", []]];
                private _kvMap = createHashMap;
                {
                    _x params [["_k", ""], "_v"];
                    _kvMap set [_k, _v];
                } forEach _kvPairs;
                _secMap set [_secName, _kvMap];
            } forEach _secPairs;
            xCam_DB_Store set [_dbName, _secMap];
        } forEach _saved;
    };

    {
        if !(_x in xCam_DB_Store) then {
            xCam_DB_Store set [_x, createHashMap];
        };
    } forEach [
        "xcam\xcampositions",
        "xcam\library_pro\_xcamprojects",
        "xcam\library_pre\_xcamprefabs"
    ];
};

inidb_errno = false;

xCam_fnc_dbNormKey = {
    params [["_s", ""]];
    if !(_s isEqualType "") then { _s = str _s; };
    toLower (_s trim [" \t\r\n\", 0])
};

xCam_fnc_dbFlushNow = {
    if !(missionNamespace getVariable ["xCam_DB_Dirty", false]) exitWith { true };
    xCam_DB_Dirty = false;
    private _dump = [];
    {
        private _dbName = _x;
        private _secMap = _y;
        private _secArr = [];
        {
            private _secName = _x;
            private _kvMap = _y;
            private _kvArr = [];
            {
                _kvArr pushBack [_x, _y];
            } forEach _kvMap;
            _secArr pushBack [_secName, _kvArr];
        } forEach _secMap;
        _dump pushBack [_dbName, _secArr];
    } forEach xCam_DB_Store;
    profileNamespace setVariable ["XCAM_2026_DB", _dump];
    saveProfileNamespace;
    true
};

xCam_fnc_dbScheduleFlush = {
    xCam_DB_Dirty = true;
    if (isNull (missionNamespace getVariable ["xCam_DB_FlushHandle", scriptNull])) then {
        xCam_DB_FlushHandle = [] spawn {
            uiSleep 0.4;
            [] call xCam_fnc_dbFlushNow;
            xCam_DB_FlushHandle = scriptNull;
        };
    };
};

iniDB_exists = {
    private _db = [_this] call xCam_fnc_dbNormKey;
    if (_db in xCam_DB_Store) exitWith { true };
    false
};

iniDB_read = {
    params [
        ["_dbRaw", ""],
        ["_secRaw", ""],
        ["_keyRaw", ""],
        ["_type", "STRING"]
    ];
    private _db = [_dbRaw] call xCam_fnc_dbNormKey;
    private _sec = [_secRaw] call xCam_fnc_dbNormKey;
    private _key = [_keyRaw] call xCam_fnc_dbNormKey;

    private _secMap = xCam_DB_Store get _db;
    if (isNil "_secMap") exitWith {
        inidb_errno = false;
        switch (toUpper _type) do {
            case "ARRAY": { [] };
            case "SCALAR";
            case "NUMBER": { 0 };
            case "BOOL": { false };
            default { "" };
        }
    };

    private _kvMap = _secMap get _sec;
    if (isNil "_kvMap" || {!(_key in _kvMap)}) exitWith {
        inidb_errno = false;
        switch (toUpper _type) do {
            case "ARRAY": { [] };
            case "SCALAR";
            case "NUMBER": { 0 };
            case "BOOL": { false };
            default { "" };
        }
    };

    private _val = _kvMap get _key;
    inidb_errno = true;

    switch (toUpper _type) do {
        case "ARRAY": {
            if (_val isEqualType []) exitWith { +_val };
            if (_val isEqualType "") exitWith {
                private _parsed = call compile _val;
                if (isNil "_parsed" || {!(_parsed isEqualType [])}) then { [] } else { _parsed }
            };
            []
        };
        case "SCALAR";
        case "NUMBER": {
            if (_val isEqualType 0) exitWith { _val };
            if (_val isEqualType "") exitWith { parseNumber _val };
            0
        };
        case "BOOL": {
            if (_val isEqualType true) exitWith { _val };
            if (_val isEqualType "") exitWith { (toLower _val) isEqualTo "true" };
            false
        };
        default {
            if (_val isEqualType "") exitWith { _val };
            str _val
        };
    }
};

iniDB_write = {
    params [
        ["_dbRaw", ""],
        ["_secRaw", ""],
        ["_keyRaw", ""],
        ["_val", ""]
    ];
    private _db = [_dbRaw] call xCam_fnc_dbNormKey;
    private _sec = [_secRaw] call xCam_fnc_dbNormKey;
    private _key = [_keyRaw] call xCam_fnc_dbNormKey;

    private _secMap = xCam_DB_Store get _db;
    if (isNil "_secMap") then {
        _secMap = createHashMap;
        xCam_DB_Store set [_db, _secMap];
    };
    private _kvMap = _secMap get _sec;
    if (isNil "_kvMap") then {
        _kvMap = createHashMap;
        _secMap set [_sec, _kvMap];
    };

    if (_val isEqualType []) then {
        _kvMap set [_key, +_val];
    } else {
        _kvMap set [_key, _val];
    };

    [] call xCam_fnc_dbScheduleFlush;
    true
};

iniDB_deletesection = {
    params [["_dbRaw", ""], ["_secRaw", ""]];
    private _db = [_dbRaw] call xCam_fnc_dbNormKey;
    private _sec = [_secRaw] call xCam_fnc_dbNormKey;
    private _secMap = xCam_DB_Store get _db;
    if (!isNil "_secMap") then {
        _secMap deleteAt _sec;
        [] call xCam_fnc_dbScheduleFlush;
    };
    true
};

iniDB_delete = {
    private _db = [_this] call xCam_fnc_dbNormKey;
    xCam_DB_Store deleteAt _db;
    [] call xCam_fnc_dbScheduleFlush;
    true
};
