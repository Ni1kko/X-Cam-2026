//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_dbDel","_c","_idx","_entry","_i"];

_string = _this select 0;_c = 0;_dbDel = true;_idx = "";_entry = "";_i = 0;

xCam_Button_Action = 0;
if(!((ctrlText 4002) == "Favorites")) then
{
	lbSetCurSel [4005, 0];
	[4005] execVM "\xCam\xCam\data\xCam_List_Ctrl.sqf";
};
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create new favorit from selection..."];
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
		if((lbsize 4005) == 0) then {_index = lbAdd [4005, ""];lbSetData [4005, _index, ""]};
		_index = lbAdd [4005, _string];lbSetData [4005, _index, _string];
		lbSetPicture [4005, _index, "\a3\ui_f\data\map\markers\nato\o_unknown.paa"];
		lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
		lbSetTooltip [4005, _index, _string];
		lbSetCurSel [4005, ((lbsize 4005) - 1)];
		for "_i" from 0 to ((count xCam_Selected_Objects) - 1) do
		{
			if(!(format["%1",((xCam_Selected_Objects select _i) getvariable "xCamObjData")] in ["<null>","any"])) then
			{
				_cdata = [(typeof (xCam_Selected_Objects select _i)),((xCam_Selected_Objects select _i) getvariable "xCamPicData"),((xCam_Selected_Objects select _i) getvariable "xCamModData")];
				if(!((_cdata select 0) in xCam_Cur_Favorite)) then
				{
					xCam_Cur_Favorite pushback (_cdata select 0);
					_entry = [format["xCam\Library_Fav\%1",_string], _string, format["idx_%1",((count xCam_Cur_Favorite) - 1)], _cdata] call iniDB_write;
				};
			};
		};
		[61,1] spawn xCam_fMessageBox;
		[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
	};
	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
};
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};