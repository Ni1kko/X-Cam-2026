//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_wX","_wY","_mode"];

_wX = _this select 0;_wY = _this select 1;_mode = _this select 2;

switch (_mode) do
{
	case 5033:	{
					if((lbText[5031, lbCurSel 5031]) == "Setting range") then
					{
						if(_wY < 0) then
						{
							switch (ctrlText 5033) do
							{
								case "1":{xCam_Multi_List_V set[0, 0.1];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]]};
								case "0.1":{xCam_Multi_List_V set[0, 0.01];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]]};
								case "0.01":{xCam_Multi_List_V set[0, 0.001];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]]};
								Default {};
							};
						}
						else
						{
							switch (ctrlText 5033) do
							{
								case "0.1":{xCam_Multi_List_V set[0, 1];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]]};
								case "0.01":{xCam_Multi_List_V set[0, 0.1];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]]};
								case "0.001":{xCam_Multi_List_V set[0, 0.01];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]]};
								Default {};
							};
						};
					}
					else
					{
						if(xCam_Brush_Typ == 3) then
						{
							if((lbText[5031, lbCurSel 5031]) in ["NotOnWater","NoOtherObjects"]) then
							{
								if(_wY < 0) then
								{
									if((lbText[5031, lbCurSel 5031]) == "NoOtherObjects") then
									{
										if((xCam_Multi_List_V select 3) > 0) then {xCam_Multi_List_V set[3, ((xCam_Multi_List_V select 3) - (xCam_Multi_List_V select 0))]};
										if((xCam_Multi_List_V select 3) < 0) then {xCam_Multi_List_V set[3, 0]};
										ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 3)]];
									}
									else
									{
										if((xCam_Multi_List_V select 1) > 0) then {xCam_Multi_List_V set[1, ((xCam_Multi_List_V select 1) - (xCam_Multi_List_V select 0))]};
										if((xCam_Multi_List_V select 1) < 0) then {xCam_Multi_List_V set[1, 0]};
										ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 1)]];
									};
								}
								else
								{
									if((lbText[5031, lbCurSel 5031]) == "NoOtherObjects") then
									{
										xCam_Multi_List_V set[3, ((xCam_Multi_List_V select 3) + (xCam_Multi_List_V select 0))];
										ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 3)]];
									}
									else
									{
										xCam_Multi_List_V set[1, ((xCam_Multi_List_V select 1) + (xCam_Multi_List_V select 0))];
										ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 1)]];
									};
								};
							};
						}
						else
						{
							if(_wY < 0) then
							{
								if((lbCurSel 5031) > 0) then
								{
									if(!((ctrlText 5033) == "BoundingBoxSize")) then
									{
										ctrlsettext[5033, format["%1",((call compile (ctrlText 5033)) - (xCam_Multi_List_V select 0))]];
										if((call compile (ctrlText 5033)) < 0) then {ctrlsettext[5033, "BoundingBoxSize"]};
									};
								};
							}
							else
							{
								if((lbCurSel 5031) > 0) then
								{
									if((ctrlText 5033) == "BoundingBoxSize") then
									{
										ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]];
									}
									else
									{
										ctrlsettext[5033, format["%1",((call compile (ctrlText 5033)) + (xCam_Multi_List_V select 0))]];
									};
								};
							};
						};
					};
				};
	case 4105:	{
					if((ctrlText 4102) == "Filter types") then
					{
						if((lbText[4105, lbCurSel 4105]) == "Random grouping") then
						{
							if(_wY < 0) then
							{
								if(xCam_Random_Groups > 2) then {xCam_Random_Groups = xCam_Random_Groups - 1};
							}
							else
							{
								xCam_Random_Groups = xCam_Random_Groups + 1;
							};
							[51,1] spawn xCam_fMessageBox;
						}
						else
						{
							if((lbText[4105, lbCurSel 4105]) in ["Set random scaling","Set random PitchBank"]) then
							{
								[97,1] spawn xCam_fMessageBox;
							}
							else
							{
								if(!((lbText[4105, lbCurSel 4105]) == "Object type")) then
								{
									if(_wY < 0) then
									{
										switch ((xCam_Filter_Resolution) select 0) do
										{
											case 10:{xCam_Filter_Resolution = [1,1]};
											case 1:{xCam_Filter_Resolution = [0.1,10]};
											case 0.1:{xCam_Filter_Resolution = [0.01,100]};
											case 0.01:{xCam_Filter_Resolution = [0.001,1000]};
											Default {};
										};
									}
									else
									{
										switch ((xCam_Filter_Resolution) select 0) do
										{
											case 1:{xCam_Filter_Resolution = [10,0.1]};
											case 0.1:{xCam_Filter_Resolution = [1,1]};
											case 0.01:{xCam_Filter_Resolution = [0.1,10]};
											case 0.001:{xCam_Filter_Resolution = [0.01,100]};
											Default {};
										};
									};
									[98,1] spawn xCam_fMessageBox;
								}
								else
								{
									[52,1] spawn xCam_fMessageBox;
								};
							};
						};
					};
				};
	Default 	{};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);