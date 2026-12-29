//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_dbDel","_c","_idx","_entry","_i","_data","_bbv"];

_string = _this select 0;_c = 0;_dbDel = true;_idx = "";_entry = "";_i = 1;_data = [];_bbv = [];

xCam_Button_Action = 0;
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, format[" Save '%1' as new favorit ...",(ctrlText 4002)]];
ctrlSetText[1504, "Please enter a valid favorit name"];
{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
waituntil{(xCam_Button_Action > 0)};

if(xCam_Button_Action == 1) then
{
	xCam_Button_Action = 0;
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	if((lbsize 4005) > 1) then
	{
		{ctrlenable [_x, false]}foreach [1502,1503];
		_string = (ctrlText 1504);xCam_Button_Action = 0;xCam_Cur_Favorite = [];xCam_Multi_Objects = [];
		if(([_string,1] call xCam_fAllowedName) && (!(_string == "Default"))) then
		{
			if(count xCam_All_Favorites == 0) then {xCam_All_Favorites = ["Default"]};
			xCam_All_Favorites pushback _string;
			_dbDel = "xCam\Library_Fav\_xCamFavorites" call iniDB_delete;
			for "_c" from 0 to ((count xCam_All_Favorites) - 1) do
			{
				_idx = (xCam_All_Favorites select _c);
				_entry = ["xCam\Library_Fav\_xCamFavorites", "Favorites", format["fav_%1",_c], _idx] call iniDB_write;
			};
			for "_i" from 1 to ((lbsize 4005) - 1) do
			{
				_data = (call compile (lbData[4005, _i]));
				if(count _data > 3) then
				{
					_entry = ["xCam\xCamObjects", (_data select 0), "val", (_data select 3)] call iniDB_write;
					_entry = [format["xCam\Library_Fav\%1",_string], _string, format["idx_%1",(_i - 1)], [(_data select 0),(_data select 1),(_data select 2)]] call iniDB_write;
				}
				else
				{
					_entry = [format["xCam\Library_Fav\%1",_string], _string, format["idx_%1",(_i - 1)], _data] call iniDB_write;
				};
			};
			[61,1] spawn xCam_fMessageBox;
			[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
			[1,4005] execVM "\xCam\xCam\data\xCam_List_MouseBtn.sqf";
		};
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	};
};
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};