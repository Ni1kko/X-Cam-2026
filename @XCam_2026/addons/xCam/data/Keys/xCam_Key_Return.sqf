//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_objects","_index","_temp","_ctrls","_coord","_frame","_aPos","_bPos","_cPos","_dPos","_mPos","_xPos","_data","_filter","_scr"];

_obj = objNull;_objects = [];_index = 0;_temp = objNull;_ctrls = [];_coord = [];_frame = [];_aPos = [];_bPos = [];_cPos = [];_dPos = [];_mPos = [];_xPos = [];_data = [];_filter = [];_scr = "";

if(xCam_nMode == 3) then
{
	if(count xCam_PreSelected_Objects > 0) then
	{
		ctrlshow [2750, true];ctrlenable [2750, true];
		if(xCam_Brush_Typ in [0,1]) then
		{
			xCam_Brush_Typ = 0;
			xCam_Selected_Objects = xCam_PreSelected_Objects;xCam_PreSelected_Objects = [];
			xCam_Ref_Obj = (xCam_Selected_Objects select 0);
			sleep 0.1;
			[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
		}
		else
		{
			if(xCam_Brush_Typ == 2) then {[] execVM "\xCam\xCam\data\Scripts\xCam_Delete_BrushObj.sqf"};
		};
	}
	else
	{
		if(count xCam_Pre_Vis > 0) then
		{
			xCam_Vis_Array = xCam_Pre_Vis;xCam_Pre_Vis = [];
			xCam_Brush_Typ = 0;
			sleep 0.1;
			_objects = [2] call xCam_fCreateMulti;
			_scr = [_objects,3] spawn xCam_fTempFavorite;
			waituntil {scriptdone _scr};
			xCam_Coordinates = xCam_Vis_Array call xCam_fSetObjectBox;
			[25,1,(count xCam_Vis_Array)] spawn xCam_fMessageBox;
			ctrlshow [2750, true];ctrlenable [2750, true];
		}
		else
		{
			if(ctrlVisible 1504) then
			{
				xCam_Button_Action = 2;
			}
			else
			{
				if(xCam_Brush_Typ == 0) then
				{
					if(count xCam_Selected_Objects == 0) then
					{
						if((!(xCam_Unit_Selected == xCam_Logic)) && ((lbCurSel 2107) == 0)) then
						{
							[76,1] spawn xCam_fMessageBox;
						}
						else
						{
							if((xCam_Key_Para select 0) == 1) then {xCam_Select_Vis = true};
							{_ctrls pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)]} foreach [1200,1201];
							{_frame pushback ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)} foreach [1202,1203,1204,1205,1206];

							if((lbCurSel 2107) > 0) then
							{
								_filter = [(typeof xCam_Unit_Selected)];
								lbSetCurSel [2107, 0];
								sleep 0.1;
							};

							if((xCam_Dialog_Size select 0) == 0) then
							{
								if(xCam_Selection_mode == 0) then
								{
									xCam_Selection_mode = 1;
									ctrlSetText[1206, ""];
									ctrlshow [2750, true];ctrlenable [2750, true];
									{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
									_temp = xCam_Unit_Selected;xCam_Logic setposATL [((getPosATL _temp) select 0),((getPosATL _temp) select 1),0];
									xCam_Unit_Selected = xCam_Logic;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor ((cXam_Color_Array select 1) select 0)} foreach [1200,1201];
									while{((xCam_Selection_mode in [1,2]) && (dialog))} do
									{
										if(xCam_Selection_mode == 1) then
										{
											((_ctrls select 0) select 1) ctrlSetPosition [(((_ctrls select 0) select 0) select 0),(xCam_Cam_Para select 4),(((_ctrls select 0) select 0) select 2),((((_ctrls select 0) select 0) select 3) * 1)];
											((_ctrls select 1) select 1) ctrlSetPosition [(xCam_Cam_Para select 3),(((_ctrls select 1) select 0) select 1),((((_ctrls select 1) select 0) select 2) * 1),(((_ctrls select 1) select 0) select 3)];
											{(_x select 1) ctrlCommit 0} foreach _ctrls;
										}
										else
										{
											if(count _coord == 0) then
											{
												_coord = [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4)];
												{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor [0,0,0,0]} foreach [1200,1201];
												{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor ((cXam_Color_Array select 31) select 0)} foreach [1202,1203,1204,1205];
												{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor ((cXam_Color_Array select 32) select 0)} foreach [1206];
											}
											else
											{
												if((xCam_Cam_Para select 3) > (_coord select 0)) then
												{
													if((xCam_Cam_Para select 4) > (_coord select 1)) then
													{
														(_frame select 0) ctrlSetPosition [(_coord select 0),(xCam_Cam_Para select 4) - ((xCam_Cam_Para select 4) - (_coord select 1)),0.005,((xCam_Cam_Para select 4) - (_coord select 1))];
														(_frame select 1) ctrlSetPosition [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4) - ((xCam_Cam_Para select 4) - (_coord select 1)),0.005,((xCam_Cam_Para select 4) - (_coord select 1)) + 0.005];
														(_frame select 2) ctrlSetPosition [(_coord select 0),(_coord select 1),((xCam_Cam_Para select 3) - (_coord select 0)) + 0.005,0.005];
														(_frame select 3) ctrlSetPosition [(_coord select 0),(xCam_Cam_Para select 4),((xCam_Cam_Para select 3) - (_coord select 0)) + 0.005,0.005];
														(_frame select 4) ctrlSetPosition [(_coord select 0)+0.005,(_coord select 1)+0.005,((xCam_Cam_Para select 3) - (_coord select 0))-0.005,((xCam_Cam_Para select 4) - (_coord select 1))-0.005];
														_aPos = screenToWorld [(_coord select 0),(_coord select 1)];_bPos = screenToWorld [(xCam_Cam_Para select 3),(_coord select 1)];_cPos = screenToWorld [(_coord select 0),(xCam_Cam_Para select 4)];_dPos = screenToWorld [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4)];
													}
													else
													{
														(_frame select 0) ctrlSetPosition [(_coord select 0),(xCam_Cam_Para select 4),0.005,((_coord select 1) - (xCam_Cam_Para select 4))];
														(_frame select 1) ctrlSetPosition [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),0.005,((_coord select 1) - (xCam_Cam_Para select 4)) + 0.005];
														(_frame select 2) ctrlSetPosition [(_coord select 0),(_coord select 1),((xCam_Cam_Para select 3) - (_coord select 0)) + 0.005,0.005];
														(_frame select 3) ctrlSetPosition [(_coord select 0),(xCam_Cam_Para select 4),((xCam_Cam_Para select 3) - (_coord select 0)) + 0.005,0.005];
														(_frame select 4) ctrlSetPosition [(_coord select 0)+0.005,((_coord select 1) - ((_coord select 1) - (xCam_Cam_Para select 4)))+0.005,((xCam_Cam_Para select 3) - (_coord select 0))-0.005,((_coord select 1) - (xCam_Cam_Para select 4))-0.005];
														_aPos = screenToWorld [(_coord select 0),(xCam_Cam_Para select 4)];_bPos = screenToWorld [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4)];_cPos = screenToWorld [(_coord select 0),(_coord select 1)];_dPos = screenToWorld [(xCam_Cam_Para select 3),(_coord select 1)];
													};
												}
												else
												{
													if((xCam_Cam_Para select 4) > (_coord select 1)) then
													{
														(_frame select 0) ctrlSetPosition [(_coord select 0),(xCam_Cam_Para select 4) - ((xCam_Cam_Para select 4) - (_coord select 1)),0.005,((xCam_Cam_Para select 4) - (_coord select 1))];
														(_frame select 1) ctrlSetPosition [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4) - ((xCam_Cam_Para select 4) - (_coord select 1)),0.005,((xCam_Cam_Para select 4) - (_coord select 1)) + 0.005];
														(_frame select 2) ctrlSetPosition [(xCam_Cam_Para select 3),(_coord select 1),((_coord select 0) - (xCam_Cam_Para select 3)) + 0.005,0.005];
														(_frame select 3) ctrlSetPosition [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),((_coord select 0) - (xCam_Cam_Para select 3)) + 0.005,0.005];
														(_frame select 4) ctrlSetPosition [(xCam_Cam_Para select 3)+0.005,(_coord select 1)+0.005,((_coord select 0) - (xCam_Cam_Para select 3))-0.005,((xCam_Cam_Para select 4) - (_coord select 1))-0.005];
														_aPos = screenToWorld [(xCam_Cam_Para select 3),(_coord select 1)];_bPos = screenToWorld [(_coord select 0),(_coord select 1)];_cPos = screenToWorld [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4)];_dPos = screenToWorld [(_coord select 0),(xCam_Cam_Para select 4)];
													}
													else
													{
														(_frame select 0) ctrlSetPosition [(_coord select 0),(xCam_Cam_Para select 4),0.005,((_coord select 1) - (xCam_Cam_Para select 4))];
														(_frame select 1) ctrlSetPosition [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),0.005,((_coord select 1) - (xCam_Cam_Para select 4)) + 0.005];
														(_frame select 2) ctrlSetPosition [(xCam_Cam_Para select 3),(_coord select 1),((_coord select 0) - (xCam_Cam_Para select 3)) + 0.005,0.005];
														(_frame select 3) ctrlSetPosition [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),((_coord select 0) - (xCam_Cam_Para select 3)) + 0.005,0.005];
														(_frame select 4) ctrlSetPosition [(xCam_Cam_Para select 3)+0.005,(xCam_Cam_Para select 4)+0.005,((_coord select 0) - (xCam_Cam_Para select 3))-0.005,((_coord select 1) - (xCam_Cam_Para select 4))-0.005];
														_aPos = screenToWorld [(xCam_Cam_Para select 3),(xCam_Cam_Para select 4)];_bPos = screenToWorld [(_coord select 0),(xCam_Cam_Para select 4)];_cPos = screenToWorld [(xCam_Cam_Para select 3),(_coord select 1)];_dPos = screenToWorld [(_coord select 0),(_coord select 1)];
													};
												};
												{_x ctrlCommit 0} foreach _frame;
											};
										};
										sleep 0.01;
									};
									if(xCam_Selection_mode > 2) then
									{
										if(xCam_Selection_mode == 3) then
										{
											ctrlSetText[1206, "Please wait ..."];
											sleep 0.01;
											_xPos = [(_aPos select 0) + (Sin((direction xCam_Logic) + 270) * ((_aPos distance _bPos) / 2)),(_aPos select 1) + (Cos((direction xCam_Logic) + 270) * ((_aPos distance _bPos) / 2))];
											_mPos = [(_xPos select 0) + (Sin((direction xCam_Logic) + 0) * ((_aPos distance _cPos) / 2)),(_xPos select 1) + (Cos((direction xCam_Logic) + 0) * ((_aPos distance _cPos) / 2))];
											
											if(!(xCam_Select_Vis)) then
											{
												xCam_Selected_Objects = [_aPos,_bPos,_cPos,_dPos,_mPos,_filter] call xCam_fSearchArea;
												if(count xCam_Selected_Objects > 0) then
												{
													xCam_Ref_Obj = (xCam_Selected_Objects select 0);
													[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
													[25,1,(count xCam_Selected_Objects)] spawn xCam_fMessageBox;
												}
												else
												{
													ctrlshow [2750, false];ctrlenable [2750, false];
												};
											}
											else
											{
												xCam_Vis_Array = [_aPos,_bPos,_cPos,_dPos,_mPos,_filter] call xCam_fSearchArea;
												if(count xCam_Vis_Array > 0) then
												{
													xCam_Ref_Obj = (xCam_Vis_Array select 0);
													_objects = [2] call xCam_fCreateMulti;
													_scr = [_objects,3] spawn xCam_fTempFavorite;
													waituntil {scriptdone _scr};
													[25,1,(count xCam_Vis_Array)] spawn xCam_fMessageBox;
													xCam_Coordinates = xCam_Vis_Array call xCam_fSetObjectBox;
													ctrlshow [2750, true];ctrlenable [2750, true];
												}
												else
												{
													ctrlshow [2750, false];ctrlenable [2750, false];
												};
											};
										};
									};
									xCam_Selection_mode = 0;
									if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackGroundColor ((cXam_Color_Array select 30) select 0)} foreach [1200,1201];
									{_x ctrlSetPosition [-1,-1,0,0];_x ctrlCommit 0} foreach _frame;
									((_ctrls select 0) select 1) ctrlSetPosition [(((_ctrls select 0) select 0) select 0),(((_ctrls select 0) select 0) select 1),(((_ctrls select 0) select 0) select 2),(((_ctrls select 0) select 0) select 3)];
									((_ctrls select 1) select 1) ctrlSetPosition [(((_ctrls select 1) select 0) select 0),(((_ctrls select 1) select 0) select 1),(((_ctrls select 1) select 0) select 2),(((_ctrls select 1) select 0) select 3)];
									{(_x select 1) ctrlCommit 0} foreach _ctrls;
								};
							};
						};
					}
					else
					{
						[30,1] spawn xCam_fMessageBox;
					};
				};
			};
		};
	};
};
if(xCam_Brush_Typ in [3,5]) then {xCam_Brush_Typ = 4} else {xCam_Brush_Typ = 0};
xCam_Brush_Array = [];xCam_Brush_Filter = [];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);