switch (typeName _this) do
{
    case "TEXT": {
        private _buf = missionNamespace getVariable ["xCam_Export_Buffer", []];
        _buf pushBack (str _this);
        missionNamespace setVariable ["xCam_Export_Buffer", _buf];
    };
    case "STRING": {
        private _buf = missionNamespace getVariable ["xCam_Export_Buffer", []];
        private _crlf = toString [13, 10];
        private _content = _buf joinString _crlf;
        private _lineCount = count _buf;

        copyToClipboard _content;

        private _archive = profileNamespace getVariable ["XCAM_2026_EXPORTS", []];
        if !(_archive isEqualType []) then { _archive = []; };
        _archive pushBack [_this, _lineCount, _content];
        if (count _archive > 8) then {
            _archive deleteRange [0, (count _archive) - 8];
        };
        profileNamespace setVariable ["XCAM_2026_EXPORTS", _archive];
        saveProfileNamespace;

        private _dllOk = false;
        private _probe = "make_file" callExtension "";
        if (!(_probe isEqualTo "") && {(count _content) < 9200}) then {
            private _res = "make_file" callExtension (_this + "|" + _content);
            if (_res isEqualTo "OK") then { _dllOk = true; };
        };

        if (_dllOk) then {
            systemChat format ["[X-Cam 2026] Exported %1 (%2 lines) to disk and Clipboard.", _this, _lineCount];
        } else {
            systemChat format ["[X-Cam 2026] Exported %1 (%2 lines) to Clipboard (press Ctrl+V to paste).", _this, _lineCount];
        };
        "OK"
    };
    case "ARRAY": {
        missionNamespace setVariable ["xCam_Export_Buffer", []];
        missionNamespace setVariable ["__temp", nil];
    };
};
