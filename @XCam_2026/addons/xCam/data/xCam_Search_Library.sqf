//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_mode","_string","_lib","_entry","_data","_index","_array","_action1","_action1","_isDB","_i","_c","_searchStrg"];

_mode = _this select 0;_string = _this select 1;_data = [];_array = [];_index = 0;_action1 = true;_action2 = true;_isDB = false;_i = 0;_c = 0;_lib = "";_entry = "";_searchStrg = "";

_isDB = "xCam\Library_Obj\_xCamLibraryObjects" call iniDB_exists;
if(_isDB) then
{
	while{_action1 && xCam_File_Load} do
	{
		_lib = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",_i], "ARRAY"] call iniDB_read;_c = 0;_action2 = true;
		if(str(inidb_errno) == "true") then
		{
			while{_action2 && xCam_File_Load} do
			{
				_entry = (_lib select 0);
				_data = [format["xCam\Library_Obj\%1",_entry], _entry, format["idx_%1",_c], "ARRAY"] call iniDB_read;
				if(str(inidb_errno) == "true") then
				{
					switch (_mode) do
					{
						case 0:	{_searchStrg = (_data select 3)};
						case 1:	{_searchStrg = (_data select 0)};
						case 2:	{_searchStrg = (_data select 5)};
						Default {};
					};
					ctrlSetText[1504, str(_data select 0)];
					if([_string, _searchStrg, false] call BIS_fnc_inString) then
					{
						_index = lbAdd [4405, (_data select 0)];lbSetData [4405, _index, format["%1",[(_data select 0),(_data select 4),(_data select 5)]]];
						lbSetPicture [4405, _index, (_data select 4)];
						lbSetPictureColor [4405, _index, ((cXam_Color_Array select 36) select 0)];
						lbSetTooltip [4405, _index, format["%1",[(_data select 0),(_data select 3),(_data select 4),(_data select 5)]]];
						ctrlSetText[1504, str(_data select 0)];
					};
					_c = _c + 1;
				}
				else
				{
					_i = _i + 1;_action2 = false;
				};
			};
		}
		else
		{
			_action1 = false;
		};
	};
}
else
{
	player globalchat "X-Cam object library not found";
};
[106,1,((lbsize 4405) - 1)] spawn xCam_fMessageBox;