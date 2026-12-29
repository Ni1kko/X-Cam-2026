//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_index","_isDB","_action","_c","_entry"];

_ctrl = _this select 1;_index = 0;_isDB = false;_action = true;_c = 0;_entry = "";

if((_this select 0) == 1) then
{
	switch (_ctrl) do
	{
		case 5031:	{
						if(xCam_Brush_Typ == 3) then
						{
							{
								if(_foreachIndex > 0) then
								{
									xCam_Multi_List_V set[_foreachIndex, 0];
									lbsetcolor[5031, _foreachIndex, ((cXam_Color_Array select 7) select 0)];
								};
							} 	foreach xCam_Multi_List_V;
							
							lbsetcolor[5031, (lbCurSel 5031), ((cXam_Color_Array select 18) select 0)];
						};
					};
		case 4005:	{
						if(!((ctrlText 4002) == "Favorites")) then
						{
							lbclear 4005;ctrlSetText[4002, "Favorites"];xCam_Cur_Favorite = [];xCam_Multi_Objects = [];
							_index = lbAdd [4005, ""];lbSetData [4005, _index, ""];
							_isDB = "xCam\Library_Fav\_xCamFavorites" call iniDB_exists;
							if(_isDB) then
							{
								while{_action} do
								{
									_entry = ["xCam\Library_Fav\_xCamFavorites", "Favorites", format["fav_%1",_c], "STRING"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										_index = lbAdd [4005, _entry];lbSetData [4005, _index, _entry];
										lbSetPicture [4005, _index, "\a3\ui_f\data\map\markers\nato\o_unknown.paa"];
										lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
										lbSetTooltip [4005, _index, _entry];
										_c = _c + 1;
									}
									else
									{
										_action = false;
									};
									if((lbsize 4005) > 0) then {lbSetCurSel [4005, 0]};
								};
							}
							else
							{
								[17,1,"xCam\Library_Fav\_xCamFavorites.ini"] spawn xCam_fMessageBox;
							};
						};
					};
		case 4105:	{
						if(!((ctrlText 4102) == "Prefabs")) then
						{
							if((ctrlText 4102) in ["Object groups","Filter types"]) then
							{
								lbclear 4105;ctrlSetText[4102, "Prefabs"];
								xCam_All_Prefabs = call xCam_fListPrefabs;
								if(count xCam_Filter_Arrays > 0) then
								{
									while{_c < count xCam_Filter_Arrays} do
									{
										call compile format["%1 = nil",(xCam_Filter_Arrays select _c)];
										_c = _c + 1;
									};
									xCam_Filter_Arrays = [];
								};
							}
							else
							{
								call xCam_fCreateFilterList;
							};
						};
					};
		Default {};
	};
};