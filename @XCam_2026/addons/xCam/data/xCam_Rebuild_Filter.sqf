//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	[
			"_i","_index","_isDB","_dbDel","_array","_mode","_data","_array1",
			"_id","_name","_file","_dispName","_c","_entry","_cData","_action","_strM"
		];

_mode = _this select 0;_data = _this select 1;_i = 0;_array1 = [];_id = 0;_index = "";_name = "";_c = 0;_entry = "";_cData = [];_isDB = false;_dbDel = false;_action = true;_strM = "";

if(_mode == 0) then
{
	while{_c < count xCam_Library_Filter} do
	{
		_name = (xCam_Library_Filter select _c);
		ctrlSetText[1504, format["%1",_name]];
		if(_name in _data) then
		{
			_entry = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_c], "ARRAY"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_cData pushback _entry;
			};
		}
		else
		{
			_isDB = "xCam\xCamP3D" call iniDB_exists;
			if(_isDB) then
			{
				_i = 0;_action = true;
				_isDB = format["xCam\Library_Obj\%1",_name] call iniDB_exists;
				if(_isDB) then
				{
					while{_action} do
					{
						_entry = [format["xCam\Library_Obj\%1",_name], _name, format["idx_%1",_i], "ARRAY"] call iniDB_read;
						if(str(inidb_errno) == "true") then
						{
							_strM = [(_entry select 5)] call xCam_fGetModel;
							_dbDel = ["xCam\xCamP3D", _strM] call iniDB_deletesection;
							_i = _i + 1;
						}
						else
						{
							_action = false;
						};
					};
					_dbDel = format["xCam\Library_Obj\%1",_name] call iniDB_delete;
				};
			};
		};
		_c = _c + 1;
	};
}
else
{
	while{_c < count xCam_Library_Filter} do
	{
		_name = (xCam_Library_Filter select _c);
		ctrlSetText[1504, format["%1",_name]];
		if(!(format["%1",_name] == format["%1",_data])) then
		{
			_entry = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_c], "ARRAY"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_cData pushback _entry;
			};
		}
		else
		{
			_isDB = "xCam\xCamP3D" call iniDB_exists;
			if(_isDB) then
			{
				_i = 0;_action = true;
				_isDB = format["xCam\Library_Obj\%1",_name] call iniDB_exists;
				if(_isDB) then
				{
					while{_action} do
					{
						_entry = [format["xCam\Library_Obj\%1",_name], _name, format["idx_%1",_i], "ARRAY"] call iniDB_read;
						if(str(inidb_errno) == "true") then
						{
							_strM = [(_entry select 5)] call xCam_fGetModel;
							_dbDel = ["xCam\xCamP3D", _strM] call iniDB_deletesection;
							_i = _i + 1;
						}
						else
						{
							_action = false;
						};
					};
					_dbDel = format["xCam\Library_Obj\%1",_name] call iniDB_delete;
				};
			};
		};
		_c = _c + 1;
	};
};
_isDB = "xCam\Library_Obj\_xCamLibraryObjects" call iniDB_exists;
if(_isDB) then
{
	_i = 0;
	_dbDel = "xCam\Library_Obj\_xCamLibraryObjects" call iniDB_delete;
	if(_dbDel) then
	{
		while{_i < count _cData} do
		{
			_entry = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_i], (_cData select _i)] call iniDB_write;
			ctrlSetText[1504, format["%1",(_cData select _i)]];
			_i = _i + 1;
		};
		[] call xCam_fLoadFilter;
	};
};