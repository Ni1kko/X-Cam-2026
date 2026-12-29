//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_t","_cData","_u","_ctrl","_action","_i","_repeat","_text"];

_t = time;_u = "";_action = true;_repeat = true;_i = 0;_ctrl = ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);_text = "";

_cData =
[
	[42,"Visualization of the current group           "],[43,"Visualize the connections of the units           "],[44,"Visualize the selected unit only           "],[45,"Visualize all other units of the group           "],[46,"Visualize the vehicles of the group           "],[47,"Visualize the area of the group           "],
	[48,"Visualization of the waypoints of the current group           "],[49,"Visualize the connection to the current WP           "],[50,"Visualize the position of the current WP           "],[51,"Visualize the connections to all Waypoints           "],[52,"Visualize the positions of all Waypoints           "],
	[53,"Visualization of the targets of the current group           "],[54,"Visualize the connections to the current targets           "],[55,"Visualize the positions of the current targets           "],[56,"Not defined           "],[57,"Not defined           "],
	[58,"Visualization of all other groups           "],[59,"Visualization of all groups on side WEST           "],[60,"Visualization of all groups on side EAST           "],[61,"Visualization of all groups on side GUER           "],[62,"Visualization of all groups on side CIVL           "],
	[63,"Visualization of objects           "],[64,"Visualize the selected object           "],[65,"Help tooltip ON/OFF           "],[67,"Detecting map objects ON/OFF           "],[66,"Object tooltip ON/OFF           "],
	[88,"Setting of user defined copy distance           "],[92,"Show / Hide working height slider           "],[2051,"Press [C] to copy color values // Press [P] to paste color values"],
	[600,"Press RMB to disable this function           "],[601,"Switch ASL automaticly ON / OFF           "],[602,"Switch between low / hight step size           "],[603,"Use current selected object as new working height"]
];

_tData =
[
	["Double left-click to select this object in normal mode","Press [B] to select this object in alternate mode","Press [G] select the respective object group","Press [Del] to delete this object","Press [R] to replace the selected object or the focused object"],
	["Double left-click to create a copy of this object."],
	["Press [Space] to de-select the object and save the data","Press [C] to copy this object","Press [Del] to delete this object","Press [X] or [Y] to restrict the movement to the respective axis","Press [Win] to show the extended options"],
	["Press [Space] to de-select the objects and save the data","Press [C] to copy all selected objects","Press [X] or [Y] to restrict the movement to the respective axis","Press [O] to start a multi brush session","Press [Del] to delete all selected objects","Press [Win] to show the extended options"],
	["Press [W, A, S, D] to move the camera","Press [W, A, S, D] + [Alt] to move the camera faster","Use [MouseWheel] to change the zoom of the camera","Press [RMB] an move your mouse to rotate the camera","Press [Home] to move the camera to the player position","Press [Ins] to place the player to the position of the mouse cursor"],
	["Press [Space] to de-select the object and detach the camera","Press [C] to copy this object","Press [B] to switch to the alternate moving mode","Press [G] to select the respective object group","Press [Q] to change the copy direction","Press [X] or [Y] to restrict the movement to the respective axis","Press [E] to place the object to the last known position","Press [Win] to show the extended options"],
	["Press [LMB] to copy // [Space] to cancel // [Return] to save.","Press [Win] to show the extended options"],
	["Press [LMB] to copy // [LMB] + [Alt] to delete // [Space] to cancel // [Return] to save","Hold down [Shift] and move [Wheel] to change size // Press [Win] to show the extended options"],
	["Double left-click to select this object in normal mode","Press [G] select the respective object group","Press [Tab] to get the orientation of this object"],
	["Press [Space] to delete the temporary object and detach the camera","Press [C] to create a copy of the temporary object","Press [B] to start a single brush session","Press [Ins] to save the temporary object and detach the camera","Press [Q] to change the copy direction","Press [X] or [Y] to restrict the movement to the respective axis","Press [E] to place the object to the last known position","Press [Win] to show the extended options"],
	["Press [LMB] to select // [LMB] + [Alt] to deselect // [Space] to cancel // [Return] to confirm.","Hold down [Shift] and move [Wheel] to change size // Hold down [Ctrl] and move [Wheel] to change height"],
	["Press [LMB] to delete // [Space] to cancel // [Return] to confirm.","Hold down [Shift] and move [Wheel] to change size // Hold down [Ctrl] and move [Wheel] to change height"],
	["Double left-click or press [B] to select this object.","Press [Tab] to get the orientation of this object","Press [R] to replace the selected object or the focused object"],
	["Double left-click or press [R] to set this object as the new reference object."],
	["Double left-click or press [G] to select the respective object group","Press [Tab] to get the orientation of this object","Press [R] to replace all selected objects with the focused object."],
	["Press [Tab] to get the orientation of this object","Press [R] to replace all selected objects with the focused object."],
	["Press [LMB] to save this object at this position.","Press [Space] to delete this object again."]
];

{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 1)} foreach _cData;

while{dialog} do
{
	if(xCam_All_UI_Visible) then
	{
		if(xCam_Selection_mode > 0) then
		{
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade ((cXam_Color_Array select 21) select 0)} foreach [1000,1200,1201];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox ((cXam_Color_Array select 22) select 0)} foreach [1000,1200,1201];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText ((cXam_Color_Array select 23) select 0)} foreach [1000,1200,1201];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltip "Press and hold down the LMB to create a selection frame ..."} foreach [1000,1200,1201];
			sleep 0.1;
		}
		else
		{
			if(xCam_Brush_Typ > 0) then
			{
				if(((xCam_Visual_Val select 4) select 1) == 1) then
				{
					_action = true;_i = 0;
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade ((cXam_Color_Array select 21) select 0)} foreach [1000,1200,1201];
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox ((cXam_Color_Array select 22) select 0)} foreach [1000,1200,1201];
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText ((cXam_Color_Array select 23) select 0)} foreach [1000,1200,1201];
					switch (xCam_Brush_Typ) do
					{
						case 1:	{
									while{_action} do
									{
										_t = (time + 4);_repeat = true;_text = ((_tData select 10) select _i);
										while{_repeat} do
										{
											if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 1)) then
											{
												if(_t > time) then {{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltip _text} foreach [1000,1200,1201];sleep 0.1} else {_repeat = false};
											}
											else
											{
												_repeat = false;_action = false;
											};
										};
										_i = _i + 1;if(_i >= (count (_tData select 10))) then {_i = 0};
									};
								};
						case 2:	{
									while{_action} do
									{
										_t = (time + 4);_repeat = true;_text = ((_tData select 11) select _i);
										while{_repeat} do
										{
											if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 2)) then
											{
												if(_t > time) then {{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltip _text} foreach [1000,1200,1201];sleep 0.1} else {_repeat = false};
											}
											else
											{
												_repeat = false;_action = false;
											};
										};
										_i = _i + 1;if(_i >= (count (_tData select 11))) then {_i = 0};
									};
								};
						case 3:	{
									while{_action} do
									{
										_t = (time + 4);_repeat = true;_text = ((_tData select 7) select _i);
										while{_repeat} do
										{
											if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 3)) then
											{
												if(_t > time) then {{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltip _text} foreach [1000,1200,1201];sleep 0.1} else {_repeat = false};
											}
											else
											{
												_repeat = false;_action = false;
											};
										};
										_i = _i + 1;if(_i >= (count (_tData select 7))) then {_i = 0};
									};
								};
						case 5:	{
									while{_action} do
									{
										_t = (time + 4);_repeat = true;_text = ((_tData select 6) select _i);
										while{_repeat} do
										{
											if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 5)) then
											{
												if(_t > time) then {{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltip _text} foreach [1000,1200,1201];sleep 0.1} else {_repeat = false};
											}
											else
											{
												_repeat = false;_action = false;
											};
										};
										_i = _i + 1;if(_i >= (count (_tData select 6))) then {_i = 0};
									};
								};
						default		{};
					};
					sleep 0.1;
				}
				else
				{
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade [1, 1, 1, 0]} foreach [1000,1200,1201];
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox [1, 1, 1, 0]} foreach [1000,1200,1201];
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText [1, 1, 1, 0]} foreach [1000,1200,1201];
					sleep 1;
				};
			}
			else
			{
				if(xCam_Mouse_Move) then
				{
					if((!(isNull xCam_Nearest_Object)) && (((xCam_Visual_Val select 4) select 2) == 1)) then
					{
						_ctrl ctrlSetTooltipColorShade ((cXam_Color_Array select 21) select 0);
						_ctrl ctrlSetTooltipColorBox ((cXam_Color_Array select 22) select 0);
						_ctrl ctrlSetTooltipColorText ((cXam_Color_Array select 23) select 0);
						if((xCam_nMode) in [2,3]) then
						{
							_ctrl ctrlSetTooltip format["%1 (%2) // Dir: %3 // Height: %4 // Pro: %5",xCam_Nearest_Object,typeof xCam_Nearest_Object,(direction xCam_Nearest_Object),((getPosATL xCam_Nearest_Object) select 2),(xCam_Nearest_Object getvariable "xCamProName")];
						}
						else
						{
							_ctrl ctrlSetTooltip format["%1 (%2) // Skill: %3 // Dammage: %4",xCam_Nearest_Object,typeof xCam_Nearest_Object,skill xCam_Nearest_Object,getdammage xCam_Nearest_Object];
						};
					}
					else
					{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade [1, 1, 1, 0]} foreach [1000,1200,1201];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox [1, 1, 1, 0]} foreach [1000,1200,1201];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText [1, 1, 1, 0]} foreach [1000,1200,1201];
					};
					sleep 0.5;
				}
				else
				{
					if(((xCam_Visual_Val select 4) select 1) == 1) then
					{
						_ctrl ctrlSetTooltipColorShade ((cXam_Color_Array select 21) select 0);
						_ctrl ctrlSetTooltipColorBox ((cXam_Color_Array select 22) select 0);
						_ctrl ctrlSetTooltipColorText ((cXam_Color_Array select 23) select 0);
						if(!(isNull xCam_Nearest_Object)) then
						{
							if(((xCam_Visual_Val select 4) select 2) == 1) then
							{
								if((xCam_nMode) in [2,3]) then
								{
									_ctrl ctrlSetTooltip format["%1 (%2) // Dir: %3 // Height: %4 // Pro: %5",xCam_Nearest_Object,typeof xCam_Nearest_Object,(direction xCam_Nearest_Object),((getPosATL xCam_Nearest_Object) select 2),(xCam_Nearest_Object getvariable "xCamProName")];
								}
								else
								{
									_ctrl ctrlSetTooltip format["%1 (%2) // Skill: %3 // Dammage: %4",xCam_Nearest_Object,typeof xCam_Nearest_Object,skill xCam_Nearest_Object,getdammage xCam_Nearest_Object];
								};
							}
							else
							{
								_action = true;_i = 0;
								if(count xCam_Selected_Objects > 0) then
								{
									if(count xCam_Selected_Objects == 1) then
									{
										if(!(xCam_Nearest_Object == (xCam_Selected_Objects select 0))) then
										{
											if(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>") then
											{
												while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
												{
													_t = (time + 2);_repeat = true;_text = ((_tData select 15) select _i);
													while{_repeat} do
													{
														if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object == (xCam_Selected_Objects select 0))) && (count xCam_Selected_Objects == 1) && (format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
														{
															if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
														}
														else
														{
															_repeat = false;_action = false;
														};
													};
													_i = _i + 1;if(_i >= (count (_tData select 15))) then {_i = 0};
												};
											}
											else
											{
												while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
												{
													_t = (time + 2);_repeat = true;_text = ((_tData select 12) select _i);
													while{_repeat} do
													{
														if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object == (xCam_Selected_Objects select 0))) && (count xCam_Selected_Objects == 1) && (!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>"))) then
														{
															if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
														}
														else
														{
															_repeat = false;_action = false;
														};
													};
													_i = _i + 1;if(_i >= (count (_tData select 12))) then {_i = 0};
												};
											};
										}
										else
										{
											sleep 0.3;
										};
									}
									else
									{
										if(!(xCam_Nearest_Object == xCam_Ref_Obj)) then
										{
											if(xCam_Nearest_Object in xCam_Selected_Objects) then
											{
												while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
												{
													_t = (time + 2);_repeat = true;_text = ((_tData select 13) select _i);
													while{_repeat} do
													{
														if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object == xCam_Ref_Obj)) && (xCam_Nearest_Object in xCam_Selected_Objects) && (count xCam_Selected_Objects > 1)) then
														{
															if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
														}
														else
														{
															_repeat = false;_action = false;
														};
													};
													_i = _i + 1;if(_i >= (count (_tData select 13))) then {_i = 0};
												};
											}
											else
											{
												if(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>") then
												{
													while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
													{
														_t = (time + 2);_repeat = true;_text = ((_tData select 15) select _i);
														while{_repeat} do
														{
															if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object == xCam_Ref_Obj)) && (!(xCam_Nearest_Object in xCam_Selected_Objects)) && (count xCam_Selected_Objects > 1) && (format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
															{
																if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
															}
															else
															{
																_repeat = false;_action = false;
															};
														};
														_i = _i + 1;if(_i >= (count (_tData select 15))) then {_i = 0};
													};
												}
												else
												{
													while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
													{
														_t = (time + 2);_repeat = true;_text = ((_tData select 14) select _i);
														while{_repeat} do
														{
															if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object == xCam_Ref_Obj)) && (!(xCam_Nearest_Object in xCam_Selected_Objects)) && (count xCam_Selected_Objects > 1) && (!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>"))) then
															{
																if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
															}
															else
															{
																_repeat = false;_action = false;
															};
														};
														_i = _i + 1;if(_i >= (count (_tData select 14))) then {_i = 0};
													};
												};
											};
										}
										else
										{
											sleep 0.3;
										};
									};
								}
								else
								{
									if(!(xCam_Unit_Selected == xCam_Logic)) then
									{
										if(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>") then
										{
											while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
											{
												_t = (time + 2);_repeat = true;_text = ((_tData select 15) select _i);
												while{_repeat} do
												{
													if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Unit_Selected == xCam_Logic)) && (format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
													{
														if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
													}
													else
													{
														_repeat = false;_action = false;
													};
												};
												_i = _i + 1;if(_i >= (count (_tData select 15))) then {_i = 0};
											};
										}
										else
										{
											while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
											{
												_t = (time + 2);_repeat = true;_text = ((_tData select 8) select _i);
												while{_repeat} do
												{
													if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(xCam_Unit_Selected == xCam_Logic)) && (!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>"))) then
													{
														if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
													}
													else
													{
														_repeat = false;_action = false;
													};
												};
												_i = _i + 1;if(_i >= (count (_tData select 8))) then {_i = 0};
											};
										};
									}
									else
									{
										if(!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
										{
											while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
											{
												_t = (time + 2);_repeat = true;_text = ((_tData select 0) select _i);
												while{_repeat} do
												{
													if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (!(format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>"))) then
													{
														if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
													}
													else
													{
														_repeat = false;_action = false;
													};
												};
												_i = _i + 1;if(_i >= (count (_tData select 0))) then {_i = 0};
											};
										}
										else
										{
											while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
											{
												_t = (time + 2);_repeat = true;_text = ((_tData select 1) select _i);
												while{_repeat} do
												{
													if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(isNull xCam_Nearest_Object)) && (format["%1",(xCam_Nearest_Object getvariable "xCamProName")] == "<null>")) then
													{
														if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
													}
													else
													{
														_repeat = false;_action = false;
													};
												};
												_i = _i + 1;if(_i >= (count (_tData select 1))) then {_i = 0};
											};
										};
									};
								};
							};
							sleep 0.1;
						}
						else
						{
							_action = true;_i = 0;
							if(xCam_Unit_Selected == xCam_Logic) then
							{
								if(count xCam_Selected_Objects > 0) then
								{
									if(count xCam_Selected_Objects == 1) then
									{
										while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
										{
											_t = (time + 2);_repeat = true;_text = ((_tData select 2) select _i);
											while{_repeat} do
											{
												if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (isNull xCam_Nearest_Object) && (xCam_Unit_Selected == xCam_Logic) && (count xCam_Selected_Objects == 1)) then
												{
													if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
												}
												else
												{
													_repeat = false;_action = false;
												};
											};
											_i = _i + 1;if(_i >= (count (_tData select 2))) then {_i = 0};
										};
									}
									else
									{
										while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
										{
											_t = (time + 2);_repeat = true;_text = ((_tData select 3) select _i);
											while{_repeat} do
											{
												if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (isNull xCam_Nearest_Object) && (xCam_Unit_Selected == xCam_Logic) && (count xCam_Selected_Objects > 0)) then
												{
													if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
												}
												else
												{
													_repeat = false;_action = false;
												};
											};
											_i = _i + 1;if(_i >= (count (_tData select 3))) then {_i = 0};
										};
									};
								}
								else
								{
									if(count xCam_PreSelected_Objects > 0) then
									{
										_ctrl ctrlSetTooltip "Press [Space] to cancel // [Return] to create a proper selection.";
										sleep 0.1;
									}
									else
									{
										while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
										{
											_t = (time + 2);_repeat = true;_text = ((_tData select 4) select _i);
											while{_repeat} do
											{
												if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (isNull xCam_Nearest_Object) && (xCam_Unit_Selected == xCam_Logic) && (count xCam_Selected_Objects == 0) && (count xCam_PreSelected_Objects == 0)) then
												{
													if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
												}
												else
												{
													_repeat = false;_action = false;
												};
											};
											_i = _i + 1;if(_i >= (count (_tData select 4))) then {_i = 0};
										};
									};
								};
							}
							else
							{
								if(isNull xCam_Mouse_Object) then
								{
									if(!(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] == "<null>")) then
									{
										while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
										{
											_t = (time + 2);_repeat = true;_text = ((_tData select 5) select _i);
											while{_repeat} do
											{
												if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(xCam_Unit_Selected == xCam_Logic)) && (isNull xCam_Mouse_Object) && (!(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] == "<null>"))) then
												{
													if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
												}
												else
												{
													_repeat = false;_action = false;
												};
											};
											_i = _i + 1;if(_i >= (count (_tData select 5))) then {_i = 0};
										};
									}
									else
									{
										while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
										{
											_t = (time + 2);_repeat = true;_text = ((_tData select 9) select _i);
											while{_repeat} do
											{
												if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(xCam_Unit_Selected == xCam_Logic)) && (isNull xCam_Mouse_Object) && (format["%1",(xCam_Unit_Selected getvariable "xCamProName")] == "<null>")) then
												{
													if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
												}
												else
												{
													_repeat = false;_action = false;
												};
											};
											_i = _i + 1;if(_i >= (count (_tData select 9))) then {_i = 0};
										};
									};
								}
								else
								{
									while{((_action) && (((xCam_Visual_Val select 4) select 1) == 1))} do
									{
										_t = (time + 2);_repeat = true;_text = ((_tData select 16) select _i);
										while{_repeat} do
										{
											if((xCam_Selection_mode == 0) && (xCam_Brush_Typ == 0) && (!(xCam_Mouse_Move)) && (!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Mouse_Object)) && (format["%1",(xCam_Mouse_Object getvariable "xCamProName")] == "<null>")) then
											{
												if(_t > time) then {_ctrl ctrlSetTooltip _text;sleep 0.1} else {_repeat = false};
											}
											else
											{
												_repeat = false;_action = false;
											};
										};
										_i = _i + 1;if(_i >= (count (_tData select 16))) then {_i = 0};
									};
								};
							};
						};
					}
					else
					{
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade [1, 1, 1, 0]} foreach [1000,1200,1201];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox [1, 1, 1, 0]} foreach [1000,1200,1201];
						{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText [1, 1, 1, 0]} foreach [1000,1200,1201];
						sleep 1;
					};
				};
			};
		};
	}
	else
	{
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorShade [1, 1, 1, 0]} foreach [1000,1200,1201];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorBox [1, 1, 1, 0]} foreach [1000,1200,1201];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltipColorText [1, 1, 1, 0]} foreach [1000,1200,1201];
		sleep 1;
	};
};