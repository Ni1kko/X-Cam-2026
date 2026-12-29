//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_string","_index","_c","_idx","_entry","_data","_i","_e","_obj"];

_mode = _this select 0;_c = 0;_string = "";_index = 0;_idx = 0;_entry = "";_data = [];_i = 0;_e = 0;_obj = objNull;

if(true) then
{
	switch (_mode) do
	{
		case 0:	{
					if(count _this == 2) then {{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
					lbclear 4305;
					if(count xCam_Selected_Objects > 0) then
					{
						if(xCam_Var_Filter == 0) then
						{
							xCam_Var_Filter = 1;
							_isDB = "xCam\xCamInitline" call iniDB_exists;
							if(_isDB) then
							{
								_index = lbAdd [4305, ""];lbSetData [4305, _index, ""];
								{
									if(_x == xCam_Ref_Obj) then {_e = _i};
									
									if(!(format["%1",(_x getvariable "xCamInitLine")] in ["<null>","any"])) then
									{
										_index = lbAdd [4305, format["Init data: %1",(_x getvariable "xCamInitLine")]];lbSetData [4305, _index, (_x getvariable "xCamInitLine")];
										lbSetTooltip [4305, _index, format["Init data: %1",(_x getvariable "xCamInitLine")]];
										lbsetcolor[4305, _index, ((cXam_Color_Array select 9) select 0)];
									}
									else
									{
										_index = lbAdd [4305, "Init var not found"];lbSetData [4305, _index, "Init var not found"];
										lbSetTooltip [4305, _index, "Init var not found"];
									};
									lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
									lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
								
								}	foreach xCam_Selected_Objects;
							};
						}
						else
						{
							xCam_Var_Filter = 0;
							_index = lbAdd [4305, ""];lbSetData [4305, _index, ""];
							{
								if(!(format["%1",(_x getvariable "xCamSimMode")] in ["<null>","any"])) then
								{
									if(format["%1",(_x getvariable "xCamSimMode")] == "0") then
									{
										_index = lbAdd [4305, "Simulation is OFF"];lbSetData [4305, _index, "Simulation is OFF"];
										lbSetTooltip [4305, _index, "Simulation is OFF"];
										lbsetcolor[4305, _index, ((cXam_Color_Array select 9) select 0)];
									}
									else
									{
										_index = lbAdd [4305, "Simulation is ON"];lbSetData [4305, _index, "Simulation is ON"];
										lbSetTooltip [4305, _index, "Simulation is ON"];
									};
								}
								else
								{
									_index = lbAdd [4305, "Simulation is ON"];lbSetData [4305, _index, "Simulation is ON"];
									lbSetTooltip [4305, _index, "Simulation is ON"];
								};
								lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
								lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
							
							}	foreach xCam_Selected_Objects;
						};
					}
					else
					{
						if(!(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"])) then
						{
							if(!(format["%1",(xCam_Unit_Selected getvariable "xCamObjData")] in ["<null>","any"])) then
							{
								_data = (call compile (xCam_Unit_Selected getvariable "xCamObjData"));
								_index = lbAdd [4305, format["Position = %1",(_data select 0)]];lbSetData [4305, _index, (_data select 0)];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (_data select 0)];
								_index = lbAdd [4305, format["Direction = %1",(_data select 1)]];lbSetData [4305, _index, format["%1",(_data select 1)]];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (_data select 1)];
								_index = lbAdd [4305, format["DataBase = %1",(_data select 2)]];lbSetData [4305, _index, (_data select 2)];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (_data select 2)];
								_index = lbAdd [4305, format["Var xCamPicData = %1",(xCam_Unit_Selected getvariable "xCamPicData")]];lbSetData [4305, _index, "xCamPicData"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamPicData")];
								_index = lbAdd [4305, format["Var xCamModData = %1",(xCam_Unit_Selected getvariable "xCamModData")]];lbSetData [4305, _index, "xCamModData"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamModData")];
								_index = lbAdd [4305, format["Var xCamProName = %1",(xCam_Unit_Selected getvariable "xCamProName")]];lbSetData [4305, _index, "xCamProName"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamProName")];
								_index = lbAdd [4305, format["Var xCamOldData = %1",(xCam_Unit_Selected getvariable "xCamOldData")]];lbSetData [4305, _index, "xCamOldData"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamOldData")];
								_index = lbAdd [4305, format["Var xCamFirstData = %1",(xCam_Unit_Selected getvariable "xCamFirstData")]];lbSetData [4305, _index, "xCamFirstData"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamFirstData")];
								_index = lbAdd [4305, format["Var xCamFirstType = %1",(xCam_Unit_Selected getvariable "xCamFirstType")]];lbSetData [4305, _index, "xCamFirstType"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamFirstType")];
								_index = lbAdd [4305, format["Var xCamFirstValue = %1",(xCam_Unit_Selected getvariable "xCamFirstValue")]];lbSetData [4305, _index, "xCamFirstValue"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamFirstValue")];
								_index = lbAdd [4305, format["Var xCamPreId = %1",(xCam_Unit_Selected getvariable "xCamPreId")]];lbSetData [4305, _index, "xCamPreId"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamPreId")];
								_index = lbAdd [4305, format["Var xCamScaleVal = %1",(xCam_Unit_Selected getvariable "xCamScaleVal")]];lbSetData [4305, _index, "xCamScaleVal"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamScaleVal")];
								_index = lbAdd [4305, format["Var xCamAslVal = %1",(xCam_Unit_Selected getvariable "xCamAslVal")]];lbSetData [4305, _index, "xCamAslVal"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamAslVal")];
								_index = lbAdd [4305, format["Var xCamPitchVal = %1",(xCam_Unit_Selected getvariable "xCamPitchVal")]];lbSetData [4305, _index, "xCamPitchVal"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamPitchVal")];
								_index = lbAdd [4305, format["Var xCamSlopeVal = %1",(xCam_Unit_Selected getvariable "xCamSlopeVal")]];lbSetData [4305, _index, "xCamSlopeVal"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamSlopeVal")];
								_index = lbAdd [4305, format["Var xCamSimMode = %1",(xCam_Unit_Selected getvariable "xCamSimMode")]];lbSetData [4305, _index, "xCamSimMode"];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4305, _index, (xCam_Unit_Selected getvariable "xCamSimMode")];
							}
							else
							{
								_index = lbAdd [4305, "No object data found"];lbSetData [4305, _index, "No data found"];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
							};
						}
						else
						{
							if(!(xCam_Cur_Obj_Group == "")) then
							{
								if(xCam_Var_Filter == 0) then
								{
									xCam_Var_Filter = 1;
									_isDB = "xCam\xCamInitline" call iniDB_exists;
									if(_isDB) then
									{
										_index = lbAdd [4305, ""];lbSetData [4305, _index, ""];
										{
											if(_x == xCam_Ref_Obj) then {_e = _i};
											
											if(!(format["%1",(_x getvariable "xCamInitLine")] in ["<null>","any"])) then
											{
												_index = lbAdd [4305, format["Init data: %1",(_x getvariable "xCamInitLine")]];lbSetData [4305, _index, (_x getvariable "xCamInitLine")];
												lbSetTooltip [4305, _index, format["Init data: %1",(_x getvariable "xCamInitLine")]];
												lbsetcolor[4305, _index, ((cXam_Color_Array select 9) select 0)];
											}
											else
											{
												_index = lbAdd [4305, "Init var not found"];lbSetData [4305, _index, "Init var not found"];
												lbSetTooltip [4305, _index, "Init var not found"];
											};
											lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
											lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
										
										}	foreach (call compile xCam_Cur_Obj_Group);
									};
								}
								else
								{
									xCam_Var_Filter = 0;
									_index = lbAdd [4305, ""];lbSetData [4305, _index, ""];
									{
										if(!(format["%1",(_x getvariable "xCamSimMode")] in ["<null>","any"])) then
										{
											if(format["%1",(_x getvariable "xCamSimMode")] == "0") then
											{
												_index = lbAdd [4305, "Simulation is OFF"];lbSetData [4305, _index, "Simulation is OFF"];
												lbSetTooltip [4305, _index, "Simulation is OFF"];
												lbsetcolor[4305, _index, ((cXam_Color_Array select 9) select 0)];
											}
											else
											{
												_index = lbAdd [4305, "Simulation is ON"];lbSetData [4305, _index, "Simulation is ON"];
												lbSetTooltip [4305, _index, "Simulation is ON"];
											};
										}
										else
										{
											_index = lbAdd [4305, "Simulation is ON"];lbSetData [4305, _index, "Simulation is ON"];
											lbSetTooltip [4305, _index, "Simulation is ON"];
										};
										lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
										lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
									
									}	foreach (call compile xCam_Cur_Obj_Group);
								};
							};
						};
					};
					lbSetCurSel [4305, 0];
					if(count _this == 2) then {if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]}};
				};
		case 1:	{
					execVM "\xCam\xCam\data\xCam_Get_Pictures.sqf";
				};
		case 2:	{
					lbclear 4305;
					if(count xCam_System_Messages > 0) then
					{
						while{_i < count xCam_System_Messages} do
						{
							_index = lbAdd [4305, format["%1 seconds ago = %2",round(time - ((xCam_System_Messages select _i) select 0)), ((xCam_System_Messages select _i) select 1)]];lbSetData [4305, _index, format["%1",_i]];
							lbSetPicture [4305, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
							lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
							_i = _i + 1;
						};
						lbSetCurSel [4305, ((lbsize 4305) - 1)];
					};
				};
		case 3:	{
					//not defined
				};
		case 4:	{
					//not defined
				};
		case 5:	{
					execVM "\xCam\xCam\data\xCam_Get_Keyboard.sqf";
				};
		default	{};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);