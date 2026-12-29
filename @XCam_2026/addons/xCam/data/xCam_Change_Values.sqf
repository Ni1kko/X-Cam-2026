//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_entry","_data","_code","_action","_obj","_dbDel"];

_entry = "";_data = [];_code = -1;_action = true;_obj = objNull;_dbDel = false;

if(ctrlenabled 4217) then
{
	if((ctrlText 4202) == "Object info") then
	{
		if((lbsize 4217) > 0) then
		{
			if((lbCurSel 4217) > 0) then
			{
				if(count xCam_Selected_Objects > 0) then
				{
					_obj = (xCam_Selected_Objects select 0);
					if(!(format["%1",(_obj getvariable "xCamModData")] in ["<null>","any"])) then
					{
						switch (lbData[4217, lbCurSel 4217]) do
						{
							case "4":	{_code = [((getPosATL _obj) select 0)] call xCam_fConvertPos;_entry = "Position X"};
							case "5":	{_code = [((getPosATL _obj) select 1)] call xCam_fConvertPos;_entry = "Position Y"};
							case "6":	{_code = [((getPosATL _obj) select 2)] call xCam_fConvertPos;_entry = "Position Z"};
							case "7":	{_code = format["%1",(direction _obj)];_entry = "Orientation"};
							case "8":	{_code = [((getPosASL _obj) select 2)] call xCam_fConvertPos;_entry = "ASL"};
							case "9":	{_code = format["%1",(_obj getvariable "xCamScaleVal")];_entry = "Scale Value"};
							case "10":	{_code = format["%1",((call compile (_obj getvariable "xCamPitchVal")) select 0)];_entry = "Pitch Value"};
							case "11":	{_code = format["%1",((call compile (_obj getvariable "xCamPitchVal")) select 1)];_entry = "Bank Value"};
							case "16":	{_code = format["%1",(xCam_BB_Values select 0)];_entry = "Copy Distance Factor X"};
							case "17":	{_code = format["%1",(xCam_BB_Values select 1)];_entry = "Copy Distance Factor Y"};
							case "18":	{_code = format["%1",(xCam_BB_Values select 2)];_entry = "Copy Distance Factor Z"};
							case "19":	{_code = format["%1",(xCam_BB_Values select 4)];_entry = "Rotation Axis"};
							case "20":	{_code = if(!(format["%1",(_obj getvariable "xCamSimMode")] == "<null>")) then {(_obj getvariable "xCamSimMode")} else {"1"};_entry = "simulation"};
							Default 	{_action = false};
						};
						if(_action) then
						{
							xCam_Button_Action = 0;
							{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
							{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
							ctrlshow [2750, true];ctrlenable [2750, true];
							{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							ctrlSetText[2027, format[" Change object value '%1' ?",_entry]];
							ctrlSetText[1504, _code];
								
							waituntil{(xCam_Button_Action > 0)};
							ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
							
							if(xCam_Button_Action == 1) then
							{
								xCam_Button_Action = 0;
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
							}
							else
							{
								xCam_Button_Action = 0;
								ctrlshow [2750, false];ctrlenable [2750, false];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								
								{
									switch (lbData[4217, lbCurSel 4217]) do
									{
										case "4":	{
														_data = call compile (_x getvariable "xCamObjData");
														_data set[0,[(call compile (ctrlText 1504)),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString];
														_x setVariable ["xCamObjData",format["%1",_data],false];
													};
										case "5":	{
														_data = call compile (_x getvariable "xCamObjData");
														_data set[0,[((getPosATL _x) select 0),(call compile (ctrlText 1504)),((getPosATL _x) select 2)] call KK_fPositionToString];
														_x setVariable ["xCamObjData",format["%1",_data],false];
													};
										case "6":	{
														_data = call compile (_x getvariable "xCamObjData");
														_data set[0,[((getPosATL _x) select 0),((getPosATL _x) select 1),(call compile (ctrlText 1504))] call KK_fPositionToString];
														_x setVariable ["xCamObjData",format["%1",_data],false];
													};
										case "7":	{
														_data = call compile (_x getvariable "xCamObjData");
														_data set[1,(call compile (ctrlText 1504))];
														_x setVariable ["xCamObjData",format["%1",_data],false];
													};
										case "8":	{
														if(xCam_Asl_Mode == 0) then
														{
															_data = call compile (_x getvariable "xCamObjData");
															_data set[0,[((getPosATL _x) select 0),((getPosATL _x) select 1),((ASLtoATL [((getPosASL _x) select 0),((getPosASL _x) select 1),(call compile (ctrlText 1504))]) select 2)] call KK_fPositionToString];
															_x setVariable ["xCamObjData",format["%1",_data],false];
														}
														else
														{
															xCam_Asl_Value = (call compile (ctrlText 1504));
															_x setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false]
														};
													};
										case "9":	{_x setVariable ["xCamScaleVal",(ctrlText 1504),false]};
										case "10":	{_x setVariable ["xCamPitchVal",format["[%1,%2]",(call compile (ctrlText 1504)),((call compile (_x getvariable "xCamPitchVal")) select 1)],false]};
										case "11":	{_x setVariable ["xCamPitchVal",format["[%1,%2]",((call compile (_x getvariable "xCamPitchVal")) select 0),(call compile (ctrlText 1504))],false]};
										case "16":	{xCam_BB_Values set[0, (call compile (ctrlText 1504))];_entry = ["xCam\xCamObjects", format["%1",(typeof _x)], "val", format["%1",xCam_BB_Values]] call iniDB_write};
										case "17":	{xCam_BB_Values set[1, (call compile (ctrlText 1504))];_entry = ["xCam\xCamObjects", format["%1",(typeof _x)], "val", format["%1",xCam_BB_Values]] call iniDB_write};
										case "18":	{xCam_BB_Values set[2, (call compile (ctrlText 1504))];_entry = ["xCam\xCamObjects", format["%1",(typeof _x)], "val", format["%1",xCam_BB_Values]] call iniDB_write};
										case "19":	{xCam_BB_Values set[4, (call compile (ctrlText 1504))];_entry = ["xCam\xCamObjects", format["%1",(typeof _x)], "val", format["%1",xCam_BB_Values]] call iniDB_write};
										case "20":	{_x setVariable ["xCamSimMode",(ctrlText 1504),false]};
										Default 	{};
									};
								
									if((lbData[4217, lbCurSel 4217]) in ["4","5","6","7","8"]) then
									{
										_data = call compile (_x getvariable "xCamObjData");
										_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)];
										if((call compile (_x getvariable "xCamAslVal")) == -100) then
										{
											_x setposATL [(_bpos select 0),(_bpos select 1),((call compile (_data select 0)) select 2)];
										}
										else
										{
											_x setposASL [(_bpos select 0),(_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
										};
										_x setdir (_data select 1);
										if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
									}
									else
									{
										if((lbData[4217, lbCurSel 4217]) in ["16","17","18","19"]) then
										{
											if((({_x == 1} count [(xCam_BB_Values select 0),(xCam_BB_Values select 1),(xCam_BB_Values select 2)]) == 3) && ((xCam_BB_Values select 4) == 0)) then
											{
												_dbDel = ["xCam\xCamObjects", format["%1",(typeof xCam_Unit_Selected)]] call iniDB_deletesection;
											};
										};
									};
								}	foreach xCam_Selected_Objects;
								
								lbSetCurSel [4217, 0];
								[102,1] spawn xCam_fMessageBox;
							};
							{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
						}
						else
						{
							[100,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						[99,1] spawn xCam_fMessageBox;
					};
				};
			};
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);