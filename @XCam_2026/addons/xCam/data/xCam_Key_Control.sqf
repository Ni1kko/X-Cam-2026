//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_keyID","_mode","_obj","_mPos","_temp","_delay","_type","_string","_data","_isA","_apos","_bpos","_dist","_dir"];

_keyID = _this select 1;_mode = _this select 5;_obj = objNull;_mPos = [];_temp = objNull;_type = [];_delay = (xCam_Cam_Delay select 0);
_string = "";_data = [];_isA = 0;_apos = [];_bpos = [];_dir = 0;_dist = 0;

//player globalchat str(_keyID);

if((!(ctrlVisible 1502)) || (_keyID in [17,31,32,30,57])) then
{
	if(_mode == 1) then
	{
		if(xCam_All_UI_Visible && !xCam_Key_Win) then
		{
			if(_keyID in [2,3,4,5,6,7,8,9,10,11,200,208,203,205]) then
			{
				[_keyID] execVM "\xCam\xCam\data\Keys\xCam_Key_Num.sqf";
			}
			else
			{
				if(_keyID in [71,72,75,77,79,80]) then
				{
					[_keyID] execVM "\xCam\xCam\data\Keys\xCam_Key_Pad.sqf";
				}
				else
				{
					switch (_keyID) do
					{
						case  17:	{
										if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then 
										{
											xCam_Key_Move = true;xCam_Cam_Move set [1, 1];
										}
										else
										{
											xCam_Key_Move = true;xCam_Move_Para = [0,0.01];
											if((xCam_Key_Para select 0) == 0) then
											{
												xCam_Logic setdir (direction xCam_Unit_Selected);xCam_Cam_Para set [7,direction xCam_Logic];xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);
											}
											else
											{
												xCam_Key_Para set[4,(direction xCam_Cam)];xCam_Basis_Dir = (direction xCam_Cam);
												if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setdir (direction xCam_Cam)};
											};
										};
									};
						case  31:	{
										if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then
										{
											xCam_Key_Move = true;xCam_Cam_Move set [1, 2];
										}
										else
										{
											xCam_Key_Move = true;xCam_Move_Para = [0,-0.01];
											if((xCam_Key_Para select 0) == 0) then
											{
												xCam_Logic setdir (direction xCam_Unit_Selected + 180);xCam_Cam_Para set [7,direction xCam_Logic];xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);
											}
											else
											{
												xCam_Key_Para set[4,(direction xCam_Cam + 180)];xCam_Basis_Dir = (direction xCam_Cam + 180);
												if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setdir (direction xCam_Cam + 180)};
											};
										};
									};
						case  32:	{
										if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then
										{
											xCam_Key_Move = true;xCam_Cam_Move set [0, 2];
										}
										else
										{
											xCam_Key_Move = true;xCam_Move_Para = [0.01,0];
											if((xCam_Key_Para select 0) == 0) then
											{
												xCam_Logic setdir (direction xCam_Unit_Selected + 90);xCam_Cam_Para set [7,direction xCam_Logic];xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);
											}
											else
											{
												xCam_Key_Para set[4,(direction xCam_Cam + 90)];xCam_Basis_Dir = (direction xCam_Cam + 90);
												if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setdir (direction xCam_Cam + 90)};
											};
										};
									};
						case  30:	{
										if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then
										{
											xCam_Key_Move = true;xCam_Cam_Move set [0, 1];
										}
										else
										{
											xCam_Key_Move = true;xCam_Move_Para = [-0.01,0];
											if((xCam_Key_Para select 0) == 0) then
											{
												xCam_Logic setdir (direction xCam_Unit_Selected + 270);xCam_Cam_Para set [7,direction xCam_Logic];xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);
											}
											else
											{
												xCam_Key_Para set[4,(direction xCam_Cam + 270)];xCam_Basis_Dir = (direction xCam_Cam + 270);
												if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setdir (direction xCam_Cam + 270)};
											};
										};
									};
						case  47:	{
										if(xCam_All_UI_Visible) then
										{
											xCam_All_UI_Visible = false;
											{
												if((ctrlFade ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) == 0) then
												{
													xCam_Vis_UI_Elements pushback _x;
													((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;
													((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3;
												};
											}	foreach xCam_All_UI_Elements;
										}
										else
										{
											xCam_All_UI_Visible = true;
											{
												((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;
												((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3;
											}	foreach xCam_Vis_UI_Elements;
											xCam_Vis_UI_Elements = [];
										};
									};
						case  37:	{if(count xCam_Selected_Objects == 0) then {[] execVM "\xCam\xCam\data\xCam_Damage_Object.sqf"}};
						case  44:	{[1] spawn xCam_fLoadPdat;if(((xCam_Visual_Val select 5) select 1) == 1) then {if(count xCam_Copied_Objects > 0) then {ctrlshow [5035, true]}}};
						case  45:	{[0] spawn xCam_fLoadPdat;if(((xCam_Visual_Val select 5) select 1) == 1) then {if(count xCam_Copied_Objects > 0) then {ctrlshow [5035, true]}}};
						case  58:	{xCam_Key_Para set[2,1]};
						case  19:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_R.sqf"};
						case  21:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_Z.sqf"};
						case  22:	{[(xCam_Key_Para select 0)] execVM "\xCam\xCam\data\Keys\xCam_Key_U.sqf"};
						case  23:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_I.sqf"};
						case  25:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_P.sqf"};
						case  34:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_G.sqf"};
						case 210:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_Ins.sqf"};
						case 46:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_C.sqf"};
						case 211:	{if(count xCam_Selected_Objects > 0) then {[] execVM "\xCam\xCam\data\Scripts\xCam_Delete_Selection.sqf"} else {[] execVM "\xCam\xCam\data\xCam_Delete_Object.sqf"}};
						case 199:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_Home.sqf"};
						case 207:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_End.sqf"};
						case  82:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_Num0.sqf"};
						case  18:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_E.sqf"};
						case  57:	{if(count _this == 8) then {[0] execVM "\xCam\xCam\data\Keys\xCam_Key_Space.sqf"} else {[] execVM "\xCam\xCam\data\Keys\xCam_Key_Space.sqf"}};
						case  28:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_Return.sqf"};
						case  48:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_B.sqf"};
						case  24:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_O.sqf"};
						case  14:	{[] execVM "\xCam\xCam\data\Keys\xCam_Key_BackSpace.sqf"};
						case  16:	{if(!(xCam_Key_Move)) then {xCam_Key_Move = true;[] execVM "\xCam\xCam\data\Keys\xCam_Key_Q.sqf"}};
						case  219:	{if((xCam_nMode) == 3) then {if(!(ctrlVisible 5002)) then {xCam_Key_Win = true;[] execVM "\xCam\xCam\data\Keys\xCam_Key_Win.sqf"}}};
						case  42:	{
										if((xCam_Key_Para select 0) == 0) then
										{
											xCam_Key_Para set[0,1];
											if((xCam_Mouse_Para select 4) == 0) then
											{
												if(count xCam_Selected_Objects > 0) then
												{
													if(count xCam_Axis_Move > 0) then
													{
														[(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),1] spawn xCam_fMoveObjects;
													}
													else
													{
														[(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),0] spawn xCam_fMoveObjects;
													};
												}
												else
												{
													if(!((xCam_Unit_Selected == xCam_Logic))) then
													{
														//if(count xCam_Basis_Pos == 0) then {xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),0]};
													}
													else
													{
														while{(((xCam_Key_Para select 0) == 1) && (!(isNull xCam_Mouse_Object)))} do {if((xCam_Mouse_Para select 4) == 0) then {xCam_Key_Para set[4,((xCam_Key_Para select 4) + (xCam_Global_Change select 0))];xCam_Basis_Dir = (xCam_Key_Para select 4);xCam_Global_Change = [0,0,0,0]};sleep 0.01};
														xCam_Global_Change = [0,0,0,0,0];
													};
												};
											};
										};
									};
						case  33:	{
										if((xCam_nMode) == 3) then
										{
											if(isNull xCam_Mouse_Object) then
											{
												[1] execVM "\xCam\xCam\data\xCam_Press_Favorit.sqf";
											};
										};
									};
						case  35:	{
										if(count xCam_Selected_Objects == 0) then
										{
											if(count xCam_Last_Selected > 0) then
											{
												xCam_Selected_Objects = xCam_Last_Selected;xCam_Ref_Obj = (xCam_Selected_Objects select 0);
												[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
											};
										}
										else
										{
											if(count xCam_Last_Selected > 0) then
											{
												_data = xCam_Last_Selected;
												xCam_Last_Selected = xCam_Selected_Objects;
												xCam_Selected_Objects = _data;xCam_Ref_Obj = (xCam_Selected_Objects select 0);
												[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
											};
										};
									};
						case  78:	{
										if((xCam_nMode) == 3) then
										{
											if(!((ctrlText 4002) == "Favorites")) then
											{
												if((lbCurSel 4005) > 0) then
												{
													_string = (lbText[4005, lbCurSel 4005]);
													_data = (call compile (lbData[4005, lbCurSel 4005]));
													xCam_Multi_Objects pushback [(_data select 0),(_data select 1),(_data select 2)];
													_isA = [_string,1] call xCam_fFindMulti;
													[27,1,_isA] spawn xCam_fMessageBox;
													lbsetcolor[4005, lbCurSel 4005, ((cXam_Color_Array select 9) select 0)];
												}
												else
												{
													[28,1] spawn xCam_fMessageBox;
												};
											}
											else
											{
												[18,1] spawn xCam_fMessageBox;
											};
										};
									};
						case  74:	{
										if((xCam_nMode) == 3) then
										{
											if(!((ctrlText 4002) == "Favorites")) then
											{
												if((lbCurSel 4005) > 0) then
												{
													_string = (lbText[4005, lbCurSel 4005]);
													_data = (call compile (lbData[4005, lbCurSel 4005]));
													_isA = [_string,0] call xCam_fFindMulti;
													if(!(_isA)) then
													{
														xCam_Multi_Objects = [_string,2] call xCam_fFindMulti;
														_isA = [_string,1] call xCam_fFindMulti;
														[27,1,_isA] spawn xCam_fMessageBox;
														if(_isA == 0) then {lbsetcolor[4005, lbCurSel 4005, ((cXam_Color_Array select 8) select 0)];};
													};
												}
												else
												{
													[28,1] spawn xCam_fMessageBox;
												};
											}
											else
											{
												[18,1] spawn xCam_fMessageBox;
											};
										};
									};
						case  56:	{
										if((xCam_Key_Para select 5) == 0) then
										{
											xCam_Key_Para set[5,1];xCam_Micro_Speed = (xCam_Edit_Values select 7);
											if((count xCam_Selected_Objects > 0) && ((xCam_Key_Para select 0) == 0) && ((xCam_Mouse_Para select 4) == 0)) then
											{
												if(xCam_Key_Move) then
												{
													xCam_Speed_Up = (xCam_Cam_Para select 13);
												}
												else
												{
													[(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1)] spawn xCam_fRotateObjects;
												};
											}
											else
											{
												xCam_Speed_Up = (xCam_Cam_Para select 13);
											};
										};
									};
						case  15:	{
										if((!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object == xCam_Ref_Obj)) && (!(xCam_Nearest_Object == xCam_Unit_Selected))) then
										{
											[] execVM "\xCam\xCam\data\Keys\xCam_Key_Tab.sqf";
										};
									};
						case  20:	{
										if(xCam_Brush_Typ == 0) then
										{
											if(count xCam_Selected_Objects == 0) then
											{
												if((xCam_nMode) == 3) then
												{
													if(!(xCam_Unit_Selected == xCam_Logic)) then
													{
														_type = [typeof xCam_Unit_Selected];
													}
													else
													{
														if(count xCam_PreSelected_Objects > 0) then
														{
															{if(!((typeof _x) in _type)) then {_type pushback (typeof _x)}} foreach xCam_PreSelected_Objects;
															xCam_PreSelected_Objects = [];
														};
													};
													if((xCam_Key_Para select 0) == 0) then
													{
														[0,_type] execVM "\xCam\xCam\data\xCam_Show_Brush.sqf";xCam_Nearest_Object = objNull;
													}
													else
													{
														[0] execVM "\xCam\xCam\data\xCam_Show_BrushV.sqf";xCam_Nearest_Object = objNull;xCam_Select_Vis = true;
													};
												};
											};
										};
									};
						case  38:	{
										if(xCam_Brush_Typ == 0) then
										{
											if(count xCam_Selected_Objects == 0) then
											{
												if((xCam_nMode) == 3) then
												{
													if(!(xCam_Unit_Selected == xCam_Logic)) then
													{
														_type = [typeof xCam_Unit_Selected];
													}
													else
													{
														if(count xCam_PreSelected_Objects > 0) then
														{
															{if(!((typeof _x) in _type)) then {_type pushback (typeof _x)}} foreach xCam_PreSelected_Objects;
															xCam_PreSelected_Objects = [];
														};
													};
													if((xCam_Key_Para select 0) == 0) then
													{
														[1,_type] execVM "\xCam\xCam\data\xCam_Show_Brush.sqf";xCam_Nearest_Object = objNull;
													}
													else
													{
														//[1] execVM "\xCam\xCam\data\xCam_Show_BrushV.sqf";xCam_Nearest_Object = objNull;xCam_Select_Vis = true;
													};
												};
											};
										};
									};
						case  29:	{
										if((xCam_Key_Para select 1) == 0) then
										{
											xCam_Key_Para set[1,1];
											if((xCam_Key_Para select 0) == 0) then
											{
												if(count xCam_Selected_Objects > 0) then
												{
													if(count xCam_Axis_Move == 0) then {[(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1)] call xCam_fcHeightObjects};
												}
												else
												{
													while{(((xCam_Key_Para select 1) == 1) && (!(isNull xCam_Mouse_Object)))} do 
													{
														if((xCam_Mouse_Para select 4) == 0) then 
														{
															if(xCam_Asl_Mode > 0) then 
															{
																if((xCam_Key_Para select 5) == 0) then {xCam_Asl_Value = xCam_Asl_Value + (xCam_Global_Change select 1)} else {xCam_Asl_Value = xCam_Asl_Value + ((xCam_Global_Change select 1) / 10)};
															}
															else
															{
																if((xCam_Key_Para select 5) == 0) then {xCam_Key_Para set[3,((xCam_Key_Para select 3) + (xCam_Global_Change select 1))]} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) + ((xCam_Global_Change select 1) / 10))]};
															};
															xCam_Global_Change = [0,0,0,0,0];
														};
														sleep 0.01;
													};
													xCam_Global_Change = [0,0,0,0,0];
												};
											};
										};
									};
						case  201:	{
										[_keyID] call xCam_fRotateLarge;
									};
						case  209:	{
										[_keyID] call xCam_fRotateLarge;
									};
						case  50:	{
										if(xCam_Map_Visible) then
										{
											xCam_Map_Visible = false;
											{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + 1,((_x select 0) select 2),((_x select 0) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.2} foreach xCam_Ctrl_Pos_Map;
											sleep 0.3;
											{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [7000,7001,7002,7003,7004,7005,7006,7007,7008,7009,7010,1901];
										}
										else
										{
											xCam_Map_Visible = true;
											{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [7000,7001,7002,7003,7004,7005,7006,7007,7008,7009,7010,1901];
											{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.2} foreach xCam_Ctrl_Pos_Map;
											[] spawn xCam_fDetectMapObj;
										};
									};
						case  197:	{
										if((xCam_Key_Para select 0) == 0) then
										{
											{[0,0,0,0,_x,3] spawn xCam_fPressList} foreach [0,1,2,3,4];
										}
										else
										{
											{[0,0,0,0,_x,4] spawn xCam_fPressList} foreach [0,1,2,3,4];
											[53,1] spawn xCam_fMessageBox;
										};
									};
						Default  	{};
					};
				};
			};
		}
		else
		{
			if(_keyID in [200,208]) then
			{
				[_keyID] execVM "\xCam\xCam\data\Keys\xCam_Key_Num.sqf";
			}
			else
			{
				switch (_keyID) do
				{
					case  17:	{
									if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then 
									{
										xCam_Key_Move = true;xCam_Cam_Move set [1, 1];
									}
									else
									{
										xCam_Key_Move = true;xCam_Move_Para = [0,0.01];
									};
								};
					case  31:	{
									if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then
									{
										xCam_Key_Move = true;xCam_Cam_Move set [1, 2];
									}
									else
									{
										xCam_Key_Move = true;xCam_Move_Para = [0,-0.01];
									};
								};
					case  32:	{
									if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then
									{
										xCam_Key_Move = true;xCam_Cam_Move set [0, 2];
									}
									else
									{
										xCam_Key_Move = true;xCam_Move_Para = [0.01,0];
									};
								};
					case  30:	{
									if((xCam_Unit_Selected == xCam_Logic) || (!(isNull xCam_Mouse_Object))) then
									{
										xCam_Key_Move = true;xCam_Cam_Move set [0, 1];
									}
									else
									{
										xCam_Key_Move = true;xCam_Move_Para = [-0.01,0];
									};
								};
					case  47:	{
									if(xCam_All_UI_Visible) then
									{
										xCam_All_UI_Visible = false;
										{
											if((ctrlFade ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) == 0) then
											{
												xCam_Vis_UI_Elements pushback _x;
												((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;
												((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3;
											};
										}	foreach xCam_All_UI_Elements;
									}
									else
									{
										xCam_All_UI_Visible = true;
										{
											((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;
											((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3;
										}	foreach xCam_Vis_UI_Elements;
										xCam_Vis_UI_Elements = [];
									};
								};
					case  56:	{
									if((xCam_Key_Para select 5) == 0) then
									{
										xCam_Key_Para set[5,1];xCam_Micro_Speed = (xCam_Edit_Values select 7);
										if((count xCam_Selected_Objects > 0) && ((xCam_Key_Para select 0) == 0) && ((xCam_Mouse_Para select 4) == 0)) then
										{
											[(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1)] call xCam_fRotateObjects;
										}
										else
										{
											xCam_Speed_Up = (xCam_Cam_Para select 13);
										};
									};
								};
					case  57:	{if(xCam_nMode == 5) then {[] execVM "\xCam\xCam\data\Keys\xCam_Key_Space.sqf"}};
					Default  	{};
				};
			};
		};
	}
	else
	{
		xCam_Key_Move = false;xCam_Key_Win = false;xCam_Axis_Move = [];xCam_Axis_Value = [0,0];xCam_Axis_Array = [];
		xCam_Cam_Move = [0,0];xCam_Move_Para = [0,0];xCam_Micro_Speed = 1;
		xCam_Key_Para = [0,0,0,(xCam_Key_Para select 3),(xCam_Key_Para select 4),0,0,0];
		xCam_Speed_Up = (xCam_Cam_Para select 14);xCam_Global_Change set[3,0];xCam_Global_Change set[4,0];xCam_Global_Change set[5,0];
		if(((xCam_Visual_Val select 5) select 1) == 1) then {ctrlshow [5035, false];ctrlenable [5035, false]};
		sleep 0.1;
		xCam_Key_Repeat = 0;
	};
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
};