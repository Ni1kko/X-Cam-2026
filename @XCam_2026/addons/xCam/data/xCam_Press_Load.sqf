//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_ctrls","_id","_a","_array","_pos","_iPos","_data","_action","_isDB","_string","_action","_entry","_index","_dbDel"];

_mode = _this select 4;_id = 0;_a = 0;_ctrls = [];_array = [];_data = [];_pos = [];_iPos = [];_action = true;_isDB = false;_string = "";_action = true;_entry = "";_index = 0;_dbDel = false;

if(!(xCam_Ctrl_Action)) then
{
	xCam_Ctrl_Action = true;
	switch (_mode) do
	{
		case 0:		{
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
						xCam_Load_ID = 0;
					};
		case 1:		{
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
						xCam_Load_ID = 0;
					};
		case 3059:	{
						if(!(ctrlenabled 3500)) then
						{
							if((format["%1",(lbData[2050, lbCurSel 2050])] == "Library Settings") && ((lbText[2051, lbCurSel 2051]) != "Data")) then
							{
								ctrlSetText	[3502,"Models"];xCam_Load_ID = 7;
								//["Color_Val"] call xCam_fLoadCtrlSize;
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
								{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
								
								lbclear 1511;_index = lbAdd [1511, ""];lbSetData [1511, _index, ""];
			
								//["List_Val"] call xCam_fLoadCtrlSize;
								
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
								ctrlSetText[1508, "xCam classes"];ctrlSetText[1509, "Set all"];
								
								while{_a < count xCam_CFG_Define} do
								{
									_index = lbAdd [1511, format["%1",((xCam_CFG_Define select _a) select 0)]];
									lbSetData [1511, _index, format["%1",((xCam_CFG_Define select _a) select 0)]];
									lbSetTooltip [1511, _index, format["%1",((xCam_CFG_Define select _a) select 0)]];
									lbSetPicture [1511, _index, ((xCam_CFG_Define select _a) select 1)];
									lbSetPictureColor [1511, _index, ((cXam_Color_Array select 36) select 0)];
									lbsetcolor[1511, _index, ((cXam_Color_Array select 7) select 0)];
									_a = _a + 1;
								};
								lbSetCurSel [1511, 0];
								sleep 0.2;
							}
							else
							{
								ctrlSetText	[3502,"Color sets"];
								lbclear 3505;_index = lbAdd [3505, ""];lbSetData [3505, _index, ""];xCam_Load_ID = 6;
								while{_a < count xCam_Color_InUse} do
								{
									_index = lbAdd [3505, (xCam_Color_InUse select _a)];lbSetData [3505, _index, (xCam_Color_InUse select _a)];
									lbSetTooltip [3505, _index, (xCam_Color_InUse select _a)];
									if((xCam_Color_InUse select _a) == xCam_Color_Active) then {_id = (_a + 1)};
									_a = _a + 1;
								};
								lbSetCurSel [3505, _id];
								
								//["Color_Val"] call xCam_fLoadCtrlSize;
								
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
								{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3500,3501,3502,3503,3505,3506,3507,3508,1894];
								sleep 0.2;
							};
						};
					};
		case 3653:	{
						if((ctrlText 3653) == "Delete every init code within the project") then
						{
							ctrlSetText	[3653,"Press this button again to confirm the delete action"];
							xCam_Ctrl_Action = false;
							sleep 2;
							ctrlSetText	[3653,"Delete every init code within the project"];
						}
						else
						{
							{
								if(!(format["%1",(_x getvariable "xCamInitLine")] in ["<null>","any"])) then
								{
									_x setVariable ["xCamInitLine",nil,false];
								};
							}	foreach (call compile xCam_Cur_Obj_Group);
							lbSetCurSel [3655, 0];ctrlSetText	[3653,"Delete every init code within the project"];
							[0,0] execVM "\xCam\xCam\data\xCam_Press_System.sqf";
						};
					};
		case 3023:	{
						if(!(ctrlenabled 3550)) then
						{
							ctrlSetText	[3552,"Button definitions"];
							lbclear 3555;_index = lbAdd [3555, ""];lbSetData [3555, _index, ""];xCam_Load_ID = 2;
							while{_action} do
							{
								_array = [_a] call xCam_fLoadSglDef2;
								if(count _array > 1) then
								{
									_index = lbAdd [3555, (_array select 0)];lbSetData [3555, _index, (_array select 0)];
									lbSetTooltip [3555, _index, (_array select 0)];
								}
								else
								{
									_action = false;
								};
								_a = _a + 1;
							};
							lbSetCurSel [3555, 0];
							
							//["Select_Val"] call xCam_fLoadCtrlSize;
							
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							sleep 0.2;
						};
					};
		case 3032:	{
						if(!(ctrlenabled 3550)) then
						{
							ctrlSetText	[3552,"Button definitions"];
							lbclear 3555;_index = lbAdd [3555, ""];lbSetData [3555, _index, ""];xCam_Load_ID = 3;
							while{_action} do
							{
								_array = [_a] call xCam_fLoadSglDef3;
								if(count _array > 1) then
								{
									_index = lbAdd [3555, (_array select 0)];lbSetData [3555, _index, (_array select 0)];
									lbSetTooltip [3555, _index, (_array select 0)];
								}
								else
								{
									_action = false;
								};
								_a = _a + 1;
							};
							lbSetCurSel [3555, 0];
							
							//["Select_Val"] call xCam_fLoadCtrlSize;
							
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							sleep 0.2;
						};
					};
		case 3154:	{
						if(!(ctrlenabled 3550)) then
						{
							ctrlSetText	[3552,"Button definitions"];
							lbclear 3555;_index = lbAdd [3555, ""];lbSetData [3555, _index, ""];xCam_Load_ID = 5;
							while{_action} do
							{
								_array = [_a] call xCam_fLoadSglDef5;
								if(count _array > 1) then
								{
									_index = lbAdd [3555, (_array select 0)];lbSetData [3555, _index, (_array select 0)];
									lbSetTooltip [3555, _index, (_array select 0)];
								}
								else
								{
									_action = false;
								};
								_a = _a + 1;
							};
							lbSetCurSel [3555, 0];
							
							//["Select_Val"] call xCam_fLoadCtrlSize;
							
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							sleep 0.2;
						};
					};
		case 3054:	{
						if(!(ctrlenabled 3550)) then
						{
							ctrlSetText	[3552,"Button definitions"];
							lbclear 3555;_index = lbAdd [3555, ""];lbSetData [3555, _index, ""];xCam_Load_ID = 4;
							while{_action} do
							{
								_array = [_a] call xCam_fLoadSglDef4;
								if(count _array > 1) then
								{
									_index = lbAdd [3555, (_array select 0)];lbSetData [3555, _index, (_array select 0)];
									lbSetTooltip [3555, _index, (_array select 0)];
								}
								else
								{
									_action = false;
								};
								_a = _a + 1;
							};
							lbSetCurSel [3555, 0];
							
							//["Select_Val"] call xCam_fLoadCtrlSize;
							
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3550,3551,3552,3553,3555,3556,3557,3558,1895];
							sleep 0.2;
						};
					};
		default		{};
	};
	xCam_Ctrl_Action = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);