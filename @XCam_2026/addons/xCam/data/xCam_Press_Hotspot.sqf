//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_dbDel","_index","_c","_idx","_entry","_data","_i","_e","_pos","_dText","_dI","_isDB","_action","_isRef = true","_obj"];

_mode = _this select 0;_c = 0;_dbDel = false;_index = 0;_idx = 0;_entry = "";_data = [];_i = 0;_e = -1;_pos = "";_dI = 0;_isDB = false;_action = true;_isRef = false;_obj = objNull;
_dText = 	[
				[format[" Delete position '%1' ?",(lbText[4205, lbCurSel 4205])],"Press [Ok] to delete this position from list."],
				[" Delete all positions ?","Press [Ok] to delete all positions from list."]
			];

switch (_mode) do
{
	case 0:	{
				if(xCam_Unit_Selected == xCam_Logic) then
				{
					if((ctrlText 4202) == "Positions") then
					{
						_pos = format["[%1,%2]",round(xCam_curPos select 0),round(xCam_curPos select 1)];
						if(!(_pos in xCam_Positions)) then
						{
							xCam_Positions pushback _pos;_c = 1;
							_dbDel = ["xCam\xCamPositions", xCam_World] call iniDB_deletesection;
							if(_dbDel) then
							{
								if((lbsize 4205) == 0) then {_index = lbAdd [4205, ""];lbSetData [4205, _index, ""]};
								_index = lbAdd [4205, _pos];lbSetData [4205, _index, format["%1",[_pos,[(xCam_curPos select 0),(xCam_curPos select 1),0],[(xCam_Cam_Para select 0),(xCam_Cam_Para select 1),(xCam_Cam_Para select 2),(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),(xCam_Cam_Para select 5),(xCam_Cam_Para select 6),(xCam_Cam_Para select 7)]]]];
								lbSetPicture [4205, _index, "\a3\ui_f_curator\data\logos\arma3_curator_eye_32_ca.paa"];
								lbSetPictureColor [4205, _index, ((cXam_Color_Array select 36) select 0)];
								
								while{_c < (lbsize 4205)} do
								{
									_data = (lbData[4205, _c]);
									_entry = ["xCam\xCamPositions", xCam_World, format["pos_%1",_c], _data] call iniDB_write;
									_c = _c + 1;
								};
							};
						};

					}
					else
					{
						[40,1] spawn xCam_fMessageBox;
					};
				}
				else
				{
					[30,1] spawn xCam_fMessageBox;
				};
			};
	case 1:	{
				if((ctrlText 4202) == "Positions") then
				{
					if((lbCurSel 4205) > 0) then
					{
						_pos = format["[%1,%2]",round(xCam_curPos select 0),round(xCam_curPos select 1)];_c = 1;
						xCam_Positions set[(lbCurSel 4205), _pos];
						lbSetData [4205, (lbCurSel 4205), format["%1",[_pos,[(xCam_curPos select 0),(xCam_curPos select 1),0],[(xCam_Cam_Para select 0),(xCam_Cam_Para select 1),(xCam_Cam_Para select 2),(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),(xCam_Cam_Para select 5),(xCam_Cam_Para select 6),(xCam_Cam_Para select 7)]]]];
						_dbDel = ["xCam\xCamPositions", xCam_World] call iniDB_deletesection;
						if(_dbDel) then
						{
							while{_c < (lbsize 4205)} do
							{
								_data = (lbData[4205, _c]);
								_entry = ["xCam\xCamPositions", xCam_World, format["pos_%1",_c], _data] call iniDB_write;
								_c = _c + 1;
							};
						};
						[42,1] spawn xCam_fMessageBox;
					}
					else
					{
						[41,1] spawn xCam_fMessageBox;
					};
				}
				else
				{
					[40,1] spawn xCam_fMessageBox;
				};
			};
	case 2:	{
				if((ctrlText 4202) == "Positions") then
				{
					if((lbCurSel 4205) == 0) then {_dI = 1};
					
					xCam_Button_Action = 0;
					{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
					ctrlshow [2750, true];ctrlenable [2750, true];
					{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
					ctrlSetText[2027, ((_dText select _dI) select 0)];
					ctrlSetText[1504, ((_dText select _dI) select 1)];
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
						xCam_Button_Action = 0;{ctrlenable [_x, false]}foreach [1502,1503];
						if((lbCurSel 4205) > 0) then
						{
							_e = (lbCurSel 4205);
							_pos = (lbText[4205, lbCurSel 4205]);
							xCam_Positions set[(lbCurSel 4205), 0];
							lbSetCurSel [4205, 0];
							xCam_Positions = xCam_Positions - [0];
							lbDelete [4205, _e];
						}
						else
						{
							xCam_Positions = [];lbclear 4205;
							_dbDel = ["xCam\xCamPositions", xCam_World] call iniDB_deletesection;
							if(_dbDel) then {[43,1] spawn xCam_fMessageBox};
						};
						ctrlshow [2750, false];ctrlenable [2750, false];
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
					};
					if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
				}
				else
				{
					[40,1] spawn xCam_fMessageBox;
				};
			};
	case 3:	{
				if((ctrlText 4202) == "Object info") then
				{
					if(xCam_Object_Refresh) then
					{
						xCam_Object_Refresh = false;
						[103,1] spawn xCam_fMessageBox;
						if((!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Unit_Selected))) then
						{
							if(!(format["%1",(xCam_Unit_Selected getvariable "xCamObjData")] in ["<null>","any"])) then
							{
								_obj = xCam_Unit_Selected;
								[_obj] execVM "\xCam\xCam\data\Keys\xCam_Key_B.sqf";
							};
						};
					}
					else
					{
						xCam_Object_Refresh = true;
						[104,1] spawn xCam_fMessageBox;
					};
				};
			};
	case 4:	{
				if((ctrlText 4202) == "Positions") then
				{
					ctrlSetText[4202, "Object info"];
					xCam_Info_Status = 0;lbclear 4217;
					ctrlshow [4217, true];ctrlenable [4217, true];ctrlshow [4205, false];ctrlenable [4205, false];
				}
				else
				{
					if((ctrlText 4202) == "Adaptation") then
					{
						if(xCam_Info_Status == 0) then
						{
							ctrlSetText[4202, "Object info"];lbclear 4217;
						}
						else
						{
							ctrlSetText[4202, "Positions"];
							lbclear 4205;xCam_Positions = [];
							_isDB = "xCam\xCamPositions" call iniDB_exists;
							if(_isDB) then {xCam_Positions = call xCam_fListPositions} else {[39,1,"xCam\xCamPositions.ini"] spawn xCam_fMessageBox};
							ctrlshow [4217, false];ctrlenable [4217, false];ctrlshow [4205, true];ctrlenable [4205, true];
						};
					}
					else
					{
						ctrlSetText[4202, "Positions"];
						xCam_Info_Status = 1;
						ctrlshow [4217, false];ctrlenable [4217, false];ctrlshow [4205, true];ctrlenable [4205, true];
					};
				};
			};
	case 5:	{
				if((!(xCam_Unit_Selected == xCam_Logic)) || (count xCam_Selected_Objects > 0)) then
				{
					xCam_Button_Action = 0;_i = -1;
					{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
					ctrlshow [2750, true];ctrlenable [2750, true];
					{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
					ctrlSetText[2027, " Init code for object(s)"];
					
					if(!(xCam_Unit_Selected == xCam_Logic)) then
					{
						if(!(format["%1",(xCam_Unit_Selected getvariable "xCamInitLine")] in ["<null>","any"])) then
						{
							_e = (xCam_Unit_Selected getvariable "xCamInitLine");
						};
					};
					
					lbclear 3655;_index = lbAdd [3655, ""];lbSetData [3655, _index, ""];
					
					_isDB = "xCam\xCamInitline" call iniDB_exists;
					if(_isDB) then
					{
						while{_action} do
						{
							_entry = ["xCam\xCamInitline", "xCamInitline", format["init_%1",_dI], "STRING"] call iniDB_read;
							if(str(inidb_errno) == "true") then
							{
								_index = lbAdd [3655, format["%1",_entry]];lbSetData [3655, _index, format["%1",_entry]];lbSetTooltip [3655, _index, format["%1",_entry]];
								if(format["%1",_entry] == format["%1",_e]) then {_idx = ((lbsize 3655) - 1)};
								_dI = _dI + 1;
							}
							else
							{
								_action = false;
							};
						};
						lbSetCurSel [3655, _idx];
						{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3650,3651,3652,3653,3655,3656,3657,3658,1908];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3650,3651,3652,3653,3655,3656,3657,3658,1908];
					}
					else
					{
						ctrlSetText[1504, ""];
					};
					
					{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
					ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
					waituntil{(xCam_Button_Action > 0)};
					
					if(xCam_Button_Action == 1) then
					{
						xCam_Button_Action = 0;
						ctrlshow [2750, false];ctrlenable [2750, false];
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [3650,3651,3652,3653,3655,3656,3657,3658,1908];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3650,3651,3652,3653,3655,3656,3657,3658,1908];
					}
					else
					{
						xCam_Button_Action = 0;{ctrlenable [_x, false]}foreach [1502,1503];_e = (ctrlText 1504);_action = true;
						if((lbsize 4305) > 0) then {if(format["%1",(lbData[4305, 0])] == "") then {if((lbCurSel 4305) > 0) then {_isRef = true}}};
						if(!(_e == "")) then
						{
							_isDB = "xCam\xCamInitline" call iniDB_exists;
							if(_isDB) then
							{
								while{_action} do
								{
									_entry = ["xCam\xCamInitline", "xCamInitline", format["init_%1",_c], "STRING"] call iniDB_read;
									if(str(inidb_errno) == "true") then
									{
										if(_entry == _e) then
										{
											_i = _c;_dbDel = true;_action = false;
										};
										_c = _c + 1;
									}
									else
									{
										_action = false;
										if(_i < 0) then {_i = _c};
									};
								};
								if(!(_dbDel)) then
								{
									_entry = ["xCam\xCamInitline", "xCamInitline", format["init_%1",_i], format["%1",_e]] call iniDB_write;
								};
							}
							else
							{
								_entry = ["xCam\xCamInitline", "xCamInitline", "init_0", format["%1",_e]] call iniDB_write;
							};
						};
						if(!(xCam_Unit_Selected == xCam_Logic)) then
						{
							if(!(_e == "")) then {xCam_Unit_Selected setVariable ["xCamInitLine",format["%1",_e],false]} else {xCam_Unit_Selected setVariable ["xCamInitLine",nil,false]};
						}
						else
						{
							if(_isRef) then
							{
								if(!(_e == "")) then {if(!(isNull xCam_Ref_Obj)) then {xCam_Ref_Obj setVariable ["xCamInitLine",format["%1",_e],false]}} else {if(!(isNull xCam_Ref_Obj)) then {xCam_Ref_Obj setVariable ["xCamInitLine",nil,false]}};
							}
							else
							{
								if(!(_e == "")) then {{_x setVariable ["xCamInitLine",format["%1",_e],false]} foreach xCam_Selected_Objects} else {{_x setVariable ["xCamInitLine",nil,false]} foreach xCam_Selected_Objects};
							};
							if(xCam_Var_Filter == 0) then {xCam_Var_Filter = 1} else {xCam_Var_Filter = 0};
						};
						[0,0,0] execVM "\xCam\xCam\data\xCam_Press_System.sqf";
						ctrlshow [2750, false];ctrlenable [2750, false];
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [3650,3651,3652,3653,3655,3656,3657,3658,1908];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3650,3651,3652,3653,3655,3656,3657,3658,1908];
					};
					if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
				};
			};
	default	{};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);