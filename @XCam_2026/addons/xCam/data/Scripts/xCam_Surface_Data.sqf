//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_id","_i","_isDB","_index","_configEntry","_string","_num","_configData"];

_mode = _this select 0;_id = 0;_i = 0;_isDB = false;_index = 0;
_configEntry = "";_string = "";_num = 0;_configData = [];

if(!(xCam_Ctrl_Action)) then
{
	xCam_Ctrl_Action = true;
	switch (_mode) do
	{
		case 0:		{
						ctrlSetText	[3502,"cfgSurface"];
						lbclear 3505;_index = lbAdd [3505, ""];lbSetData [3505, _index, ""];xCam_Load_ID = 8;_i = 1;
						
						_configData = configFile >> "cfgSurfaces";

						for "_i" from 1 to ((count _configData) - 1) do
						{
							_configEntry = str(_configData select _i);
							_string = [_configEntry] call xCam_fCutString;
							_index = lbAdd [3505, format["#%1",_string]];lbSetData [3505, _index, _string];
							lbSetTooltip [3505, _index, format["#%1",_string]];
						};
						lbSetCurSel [3505,0];
						
						//["Color_Val"] call xCam_fLoadCtrlSize;
						
						{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
						sleep 0.2;
					};
		case 1:		{
						lbclear 2051;
						_index = lbAdd [2051, "#Default"];lbSetData [2051, _index, "#Default"];lbSetCurSel [2051, 0];
						lbSetPicture [2051, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];
						lbSetPictureColor [2051, _index, ((cXam_Color_Array select 36) select 0)];
						lbsetcolor[2051, _index, ((cXam_Color_Array select 7) select 0)];
						_dbDel = ["xCam\xCamSettings", "Surface"] call iniDB_deletesection;
						xCam_Multi_List_E = ["Setting range","NotOnWater","NotOnRoad","NoOtherObjects"];xCam_Multi_List_V = [0.1,0,0,0];
					};
		default		{};
	};
	xCam_Ctrl_Action = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);