//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_ctrls","_id","_a","_array","_isDB","_entry","_dbDel"];

_mode = _this select 0;_id = 0;_a = 0;_isDB = false;_entry = "";_dbDel = false;
_ctrls = [72,73,74,75,84,85];_array = [6,5,5,5,5,4];

if(_mode < 7) then
{
	switch (xCam_Visual_Val select 6) do
	{
		case 0:	{(xCam_Visual_Val select (xCam_Visual_Val select 6)) set[5,_mode];if(xCam_nMode == 1) then {if(_mode in [2,3,4]) then {((xCam_Visual_Val select 0) select 6) set[2,0]} else {((xCam_Visual_Val select 0) select 6) set[2,1]}}};
		case 1:	{(xCam_Visual_Val select (xCam_Visual_Val select 6)) set[4,_mode]};
		case 2:	{(xCam_Visual_Val select (xCam_Visual_Val select 6)) set[4,_mode];if(xCam_nMode == 1) then {if(_mode in [2,3,4]) then {((xCam_Visual_Val select 0) select 5) set[2,0]} else {((xCam_Visual_Val select 0) select 5) set[2,1]}}};
		case 3:	{(xCam_Visual_Val select (xCam_Visual_Val select 6)) set[4,_mode];if(xCam_nMode == 1) then {if(_mode in [2,3,4]) then {((xCam_Visual_Val select 0) select 5) set[2,0]} else {((xCam_Visual_Val select 0) select 5) set[2,1]}}};
		case 4:	{(xCam_Visual_Val select (xCam_Visual_Val select 6)) set[4,_mode]};
		case 5:	{(xCam_Visual_Val select (xCam_Visual_Val select 6)) set[3,_mode]};
		default	{};
	};
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor [1, 1, 1, 0.2]} foreach _ctrls;
	while{_a < _mode} do
	{
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select _a)) ctrlSetTextColor ((cXam_Color_Array select 10) select 0);
		_a = _a + 1;
	};
}
else
{
	switch (_mode) do
	{
		case 8:	{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 93) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 93) ctrlCommit 0;
					((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[0,((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 0) + (0.25 * xCam_Speed_Up))];
					((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[1,((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 1) + (0.25 * xCam_Speed_Up))];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 93) ctrlSetText str(((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 0);
				};
		case 7:	{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 93) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 93) ctrlCommit 0;
					if((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 0) >= 0) then
					{
						((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[0,((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 0) - (0.25 * xCam_Speed_Up))];
						((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[1,((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 1) - (0.25 * xCam_Speed_Up))];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 93) ctrlSetText str(((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 0);
					};
				};
		case 10:{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 94) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 94) ctrlCommit 0;
					((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[2,((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 2) + (0.25 * xCam_Speed_Up))];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 94) ctrlSetText str(((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 2);
				};
		case 9:	{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 94) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 94) ctrlCommit 0;
					if((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 2) >= 0) then
					{
						((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[2,((((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 2) - (0.25 * xCam_Speed_Up))];
						((uiNamespace getVariable "xCam_Ctrls") displayCtrl 94) ctrlSetText str(((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) select 2);
					};
				};
		case 11:{
					if((xCam_Visual_Val select 6) == 5) then
					{
						{sliderSetPosition [_x,1]} foreach [97,99,101,108];xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
						sliderSetspeed [108, 0.002, 0.002];sliderSetRange [108, -((boundingBoxReal xCam_Unit_Selected select 1) select 0), ((boundingBoxReal xCam_Unit_Selected select 1) select 0)];sliderSetPosition [108,(xCam_BB_Values select 4)];
						if((!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Unit_Selected))) then
						{
							_dbDel = ["xCam\xCamObjects", format["%1",(typeof xCam_Unit_Selected)]] call iniDB_deletesection;
						};
					}
					else
					{
						{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[_x, 1]} foreach [0,1,2];
					};
				};
		case 12:{
					if((xCam_Visual_Val select 6) == 5) then
					{
						//Load
						if((!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Unit_Selected))) then
						{
							if(!(ctrlVisible 95)) then
							{
								{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [95,96,97,98,99,100,101,104,105,150,1903,107,108];
								{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [95,96,97,98,99,100,101,104,105,150,1903,107,108];
							};
							_isDB = "xCam\xCamObjects" call iniDB_exists;
							if(_isDB) then
							{
								_entry = ["xCam\xCamObjects", format["%1",(typeof xCam_Unit_Selected)], "val", "STRING"] call iniDB_read;
								if(str(inidb_errno) == "true") then
								{
									xCam_BB_Values = (call compile _entry);
									if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1;ctrlSetText[107, "x-rota"]} else {xCam_rota_Axis = 2;ctrlSetText[107, "y-rota"]}} else {xCam_rota_Axis = 0};
									[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox;
								}
								else
								{
									xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
									[46,1] spawn xCam_fMessageBox;
								};
							}
							else
							{
								xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
								[46,1] spawn xCam_fMessageBox;
							};
							xCam_BB_Object = xCam_Unit_Selected;
							{sliderSetPosition [(_x select 0),(_x select 1)]} foreach [[97,(xCam_BB_Values select 0)],[99,(xCam_BB_Values select 1)],[101,(xCam_BB_Values select 2)]];
							sliderSetspeed [108, 0.002, 0.002];sliderSetRange [108, -((boundingBoxReal xCam_Unit_Selected select 1) select 0), ((boundingBoxReal xCam_Unit_Selected select 1) select 0)];sliderSetPosition [108,(xCam_BB_Values select 4)];
						}
						else
						{
							[45,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						if(ctrlVisible 95) then
						{
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [95,96,97,98,99,100,101,102,103,104,105,150,1903,107,108];
							sleep 0.1;
							{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [95,96,97,98,99,100,101,102,103,104,105,150,1903,107,108];
						}
						else
						{
							{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [95,96,97,98,99,100,101,102,103,104,105];
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [95,96,97,98,99,100,101,102,103,104,105];
						};
					};
				};
		case 13:{
					//Save
					if((!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Unit_Selected))) then
					{
						_entry = ["xCam\xCamObjects", format["%1",(typeof xCam_Unit_Selected)], "val", format["%1",xCam_BB_Values]] call iniDB_write;
						xCam_BB_Object = objNull;[47,1] spawn xCam_fMessageBox;
					}
					else
					{
						[45,1] spawn xCam_fMessageBox;
					};
				};
		case 14:{
					//Switch axis
					if((ctrlText 107) == "x-rota") then
					{
						ctrlSetText[107, "y-rota"];
						xCam_BB_Values set[4, 0];xCam_rota_Axis = 0;
						sliderSetspeed [108, 0.002, 0.002];sliderSetRange [108, -((boundingBoxReal xCam_Unit_Selected select 1) select 1), ((boundingBoxReal xCam_Unit_Selected select 1) select 1)];sliderSetPosition [108,(xCam_BB_Values select 4)];
					}
					else
					{
						ctrlSetText[107, "x-rota"];
						xCam_BB_Values set[4, 0];xCam_rota_Axis = 0;
						sliderSetspeed [108, 0.002, 0.002];sliderSetRange [108, -((boundingBoxReal xCam_Unit_Selected select 1) select 0), ((boundingBoxReal xCam_Unit_Selected select 1) select 0)];sliderSetPosition [108,(xCam_BB_Values select 4)];
					};
				};
		default	{};
	};
};
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 3} foreach [93,94];

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);