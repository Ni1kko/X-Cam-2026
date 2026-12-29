//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_mode","_setting"];

_mode = _this select 0;_setting = [];

switch (_mode) do
{
	case 1:
	{
		_setting	=	[
							[
								"Camera Settings",
								["Save","Saves the changes of the camera settings",{[] execVM "\xCam\xCam\data\Scripts\xCam_Save_Camera_Settings.sqf"}],
								["Reset","Reset to default camera settings",{[] execVM "\xCam\xCam\data\Scripts\xCam_Reset_Cam_Values.sqf"}],
								["","",{}],
								["","",{}]
							],
							[
								"CameraSpeed",
								["NormalSpeed",[0.1,2,0.1,10],{(xCam_Cam_Para select 14)},{xCam_Cam_Para set[14,(sliderPosition 2054)]}],
								["FasterSpeed (Factor)",[2,8,1,0],{(xCam_Cam_Para select 13)},{xCam_Cam_Para set[13,(sliderPosition 2056)]}],
								["MouseSpeed",[0.5,3,0.1,10],{(xCam_Cam_Para select 15)},{xCam_Cam_Para set[15,(sliderPosition 2058)]}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraZoom",
								["ZoomMax",[100,10000,100,-10],{(xCam_Cam_Para select 8)},{xCam_Cam_Para set[8,(sliderPosition 2054)]}],
								["ZoomMin",[0,100,0.5,0],{(xCam_Cam_Para select 10)},{xCam_Cam_Para set[10,(sliderPosition 2056)]}],
								["ZoomSpeed",[0,100,10,-1],{(xCam_Cam_Para select 9)},{xCam_Cam_Para set[9,(sliderPosition 2058)]}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraFov",
								["FovValue",[0.1,2,0.1,10],{(xCam_Cam_Para select 16)},{xCam_Cam_Para set[16,(sliderPosition 2054)];xCam_Cam camSetFOV (xCam_Cam_Para select 16);xCam_Cam camCommit 0}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraRotation",
								["RotationSpeed",[1,10,1,0],{(xCam_Cam_Para select 11)},{xCam_Cam_Para set[11,(sliderPosition 2054)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraDelay",
								["UnitCamera",[0,1,0.01,100],{(xCam_Cam_Delay select 0)},{xCam_Cam_Delay set[0,(sliderPosition 2054)]}],
								["VehicleCamera",[0,1,0.01,100],{(xCam_Cam_Delay select 1)},{xCam_Cam_Delay set[1,(sliderPosition 2056)]}],
								["ObjectCamera",[0,1,0.01,100],{(xCam_Cam_Delay select 2)},{xCam_Cam_Delay set[2,(sliderPosition 2058)]}],
								["SystemCamera",[0,1,0.01,100],{(xCam_Cam_Delay select 3)},{xCam_Cam_Delay set[3,(sliderPosition 2060)]}],
								["",[],{},{}]
							],
							[
								"CameraControl",
								["Invert camera moving",[0,1,1,0],{(xCam_Camera_Control select 0)},{xCam_Camera_Control set[0,(sliderPosition 2054)]}],
								["Invert camera rotation",[0,1,1,0],{(xCam_Camera_Control select 1)},{xCam_Camera_Control set[1,(sliderPosition 2056)]}],
								["Invert camera pitch",[0,1,1,0],{(xCam_Camera_Control select 2)},{xCam_Camera_Control set[2,(sliderPosition 2058)]}],
								["Invert camera zoom",[0,1,1,0],{(xCam_Camera_Control select 3)},{xCam_Camera_Control set[3,(sliderPosition 2060)]}],
								["",[],{},{}]
							]
						];
	};
	case 2:
	{
		_setting	=	[
							[
								"Arma Settings",
								["ResetW","Reset wind",{if(format["%1",(lbData[2051, lbCurSel 2051])] == "SetWind") then {sliderSetPosition [2054, 0];sliderSetPosition [2056, 0];sliderSetPosition [2058, 1];{ctrlSetText[(_x select 0), (_x select 1)]} foreach [[2053,"WindX: 0"],[2055,"WindY: 0"],[2057,"Force: 0"]];setWind [(sliderPosition 2054), (sliderPosition 2056), false]}}],
								["ResetF","Reset fog",{if(format["%1",(lbData[2051, lbCurSel 2051])] == "FogArray") then {sliderSetPosition [2054, 0];sliderSetPosition [2056, 0];sliderSetPosition [2058, 0];{ctrlSetText[(_x select 0), (_x select 1)]} foreach [[2053,"FogValue: 0"],[2055,"FogDecay: 0"],[2057,"FogBase: 0"]];0 setFog [(sliderPosition 2054),(sliderPosition 2056),(sliderPosition 2058)]}}],
								["","",{}],
								["","",{}]
							],
							[
								"FogArray",
								["FogValue",[0,1,0.001,1],{(fogParams select 0)},{0 setFog [(sliderPosition 2054),(sliderPosition 2056),(sliderPosition 2058)]}],
								["FogDecay",[0,0.1,0.001,1],{(fogParams select 1)},{0 setFog [(sliderPosition 2054),(sliderPosition 2056),(sliderPosition 2058)]}],
								["FogBase",[-100,1000,0.001,1],{(fogParams select 2)},{0 setFog [(sliderPosition 2054),(sliderPosition 2056),(sliderPosition 2058)]}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"SetWind",
								["WindX",[-20,20,1,10],{(wind select 0)},{setWind [(sliderPosition 2054), (sliderPosition 2056), if((sliderPosition 2058) == 0) then {false} else {true}]}],
								["WindY",[-20,20,1,10],{(wind select 1)},{setWind [(sliderPosition 2054), (sliderPosition 2056), if((sliderPosition 2058) == 0) then {false} else {true}]}],
								["Force",[0,1,1,0],{},{setWind [(sliderPosition 2054), (sliderPosition 2056), if((sliderPosition 2058) == 0) then {false} else {true}]}],
								["",[],{},{}],
								["",[],{},{}]
							]
						];
	};
	case 3:
	{
		_setting	=	[
							[
								"DAC Settings",
								["","",{}],
								["","",{}],
								["","",{}],
								["","",{}]
							],
							[
								"Basics",
								["DAC_AI_Level",[1,4,1,0],{DAC_AI_Level},{DAC_AI_Level = (sliderPosition 2054)}],
								["DAC_Marker_Mode",[0,1,1,0],{if(DAC_Marker == 0) then {0} else {1}},{if((sliderPosition 2056) == 1) then {DAC_Marker = (sliderPosition 2058)} else {DAC_Marker = 0}}],
								["DAC_Marker_type",[1,10,1,0],{DAC_Marker},{}],
								["DAC_Reduce_Value",[0,10000,100,-10],{(DAC_Reduce_Value select 0)},{DAC_Reduce_Value set[0, (sliderPosition 2060)];DAC_Reduce_Value set[1, ((sliderPosition 2060) + 50)]}],
								["",[],{},{}]
							],
							[
								"DAC_Delete_Value (Men)",
								["Time_Factor (sec)",[0,1200,10,0],{((DAC_Delete_Value select 0) select 0)},{(DAC_Delete_Value select 0) set[0,  (sliderPosition 2054)]}],
								["Distance_Factor (mtr)",[0,1000,10,10],{((DAC_Delete_Value select 0) select 1)},{(DAC_Delete_Value select 0) set[1,  (sliderPosition 2056)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"DAC_Delete_Value (Veh)",
								["Time_Factor (sec)",[0,1200,10,0],{((DAC_Delete_Value select 1) select 0)},{(DAC_Delete_Value select 1) set[0,(sliderPosition 2054)]}],
								["Distance_Factor (mtr)",[0,1000,10,10],{((DAC_Delete_Value select 1) select 1)},{(DAC_Delete_Value select 1) set[1,(sliderPosition 2056)]}],
								["Delete_After_Destroy (sec)",[0,3600,10,10],{(DAC_Delete_Value select 2)},{DAC_Delete_Value set[2,(sliderPosition 2058)]}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"DAC_Com_Values",
								["DAC_System_Chat",[0,1,1,0],{(DAC_Com_Values select 0)},{DAC_Com_Values set[0,(sliderPosition 2054)]}],
								["DAC_Init_Chat",[0,2,1,0],{(DAC_Com_Values select 1)},{DAC_Com_Values set[1,(sliderPosition 2056)]}],
								["DAC_Radio_Chat",[0,3,1,0],{(DAC_Com_Values select 2)},{DAC_Com_Values set[2,(sliderPosition 2058)]}],
								["",[],{},{}],
								["",[],{},{}]
							]
						];
	};
	case 4:
	{
		_setting	=	[
							[
								"XCam Settings",
								["Reset","Reset the changes of the XCam Settings",{[] execVM "\xCam\xCam\data\Scripts\xCam_Reset_Edit_Settings.sqf"}],
								["Save","Saves the changes of the XCam Settings",{[] execVM "\xCam\xCam\data\Scripts\xCam_Save_Edit_Settings.sqf"}],
								["Path","Set a global save path for script and TerrainBuilder files",{[] execVM "\xCam\xCam\data\Scripts\xCam_Save_Path_Settings.sqf"}],
								["",[],{},{}]
							],
							[
								"RotateAndHeightChange",
								["Large_Rotate_Steps",[5,180,5,0],{(xCam_Edit_Values select 0)},{xCam_Edit_Values set[0,(sliderPosition 2054)]}],
								["Small_Rotate_Steps",[0.5,15,0.5,0],{(xCam_Edit_Values select 1)},{xCam_Edit_Values set[1,(sliderPosition 2056)]}],
								["Small_ChangeHeight_Steps",[0.1,5,0.1,10],{(xCam_Edit_Values select 2)},{xCam_Edit_Values set[2,(sliderPosition 2058)]}],
								["Stepless_Rotate_Speed",[1,100,1,10],{(xCam_Edit_Values select 3)},{xCam_Edit_Values set[3,(sliderPosition 2060)]}],
								["Stepless_HeightChange_Speed",[0.1,10,0.1,10],{(xCam_Edit_Values select 4)},{xCam_Edit_Values set[4,(sliderPosition 2062)]}]
							],
							[
								"Marker",
								["Object_Marker_Duration",[0,10,0.25,0],{(xCam_Edit_Values select 5)},{xCam_Edit_Values set[5,(sliderPosition 2054)]}],
								["Object_Marker_Size",[0,10,0.1,1],{(xCam_Edit_Values select 6)},{xCam_Edit_Values set[6,(sliderPosition 2056)]}],
								["Object_Marker_Type",[0,1,1,0],{(xCam_Edit_Values select 10)},{xCam_Edit_Values set[10,(sliderPosition 2058)]}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"Data",
								["Size of save packages",[1,10,1,0],{(xCam_Edit_Values select 8)},{xCam_Edit_Values set[8,(sliderPosition 2054)]}],
								["Mapframe left",[0,200000,200000,0],{(xCam_Edit_Values select 11)},{xCam_Edit_Values set[11,(sliderPosition 2056)]}],
								["Mapframe bottom",[0,200000,1000,0],{(xCam_Edit_Values select 12)},{xCam_Edit_Values set[12,(sliderPosition 2058)]}],
								["Visitor export format",[0,1,1,0],{(xCam_Edit_Values select 17)},{xCam_Edit_Values set[17,(sliderPosition 2060)]}],
								["Count BoundingBox objects",[0,10,1,0],{(xCam_Edit_Values select 13)},{xCam_Edit_Values set[13,(sliderPosition 2062)]}]
							],
							[
								"Misc",
								["Default viewdistance",[500,10000,100,0],{(xCam_Edit_Values select 15)},{xCam_Edit_Values set[15,(sliderPosition 2054)]}],
								["Min object count for showing dialog",[10,1000,10,0],{(xCam_Edit_Values select 16)},{xCam_Edit_Values set[16,(sliderPosition 2056)]}],
								["Slow_Movement_Factor",[1,10,1,0],{(xCam_Edit_Values select 7)},{xCam_Edit_Values set[7,(sliderPosition 2058)]}],
								["Basic grid size",[0,10,1,0],{(xCam_Edit_Values select 19)},{xCam_Edit_Values set[19,(sliderPosition 2060)]}],
								["",[],{},{}]
							]
						];
	};
	case 5:
	{
		//   xCam_Cam_Scene = [[],3,[],3,[],5,[],5,10,0.7,0];
		_setting	=	[
							[
								"Camera scene",
								["Set","Sets the position of the selected camera entry",{[0] execVM "\xCam\xCam\data\Scripts\xCam_Scene_Setup.sqf"}],
								["Play","Plays the current saved camera scene",{[] execVM "\xCam\xCam\data\Scripts\xCam_Scene_Play.sqf"}],
								["Clear","Clears the current selected camera position",{[1] execVM "\xCam\xCam\data\Scripts\xCam_Scene_Setup.sqf"}],
								["Save","Saves the current camera scene to HDD",{[2] execVM "\xCam\xCam\data\Scripts\xCam_Scene_Setup.sqf"}]
							],
							[
								"CameraStartPosition",
								["CameraHeight",[0,1000,1,10],{(xCam_Cam_Scene select 1)},{xCam_Cam_Scene set[1,(sliderPosition 2054)]}],
								["Camera_Scene_FOV",[0,1,0.01,1],{(xCam_Cam_Scene select 9)},{xCam_Cam_Scene set[9,(sliderPosition 2056)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraStartTarget",
								["TargetHeight",[-1000,1000,1,10],{(xCam_Cam_Scene select 3)},{xCam_Cam_Scene set[3,(sliderPosition 2054)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraEndPosition",
								["CameraHeight",[0,1000,1,10],{(xCam_Cam_Scene select 5)},{xCam_Cam_Scene set[5,(sliderPosition 2054)]}],
								["Camera_Scene_FOV",[0,1,0.01,1],{(xCam_Cam_Scene select 10)},{xCam_Cam_Scene set[10,(sliderPosition 2056)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraEndTarget",
								["TargetHeight",[-1000,1000,1,10],{(xCam_Cam_Scene select 7)},{xCam_Cam_Scene set[7,(sliderPosition 2054)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CameraSettings",
								["Camera_Scene_Duration",[0,120,1,0],{(xCam_Cam_Scene select 8)},{xCam_Cam_Scene set[8,(sliderPosition 2054)]}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							]
						];
	};
	case 6:
	{
		_setting	=	[
							[
								"Library Settings",
								["ROL","Rebuild Object Library",{[0] execVM "\xCam\xCam\data\Scripts\xCam_Rebuild_Objects.sqf"}],
								["RVL","Rebuild Vehicle Library",{[0] execVM "\xCam\xCam\data\Scripts\xCam_Rebuild_Vehicles.sqf"}],
								["","",{}],
								["","",{}]
							],
							[
								"Data",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							]
						];
	};
	case 7:
	{
		_setting	=	[
							[
								"Surface types",
								["GST","Load Config 'cfgSurfaces'",{[0] execVM "\xCam\xCam\data\Scripts\xCam_Surface_Data.sqf"}],
								["CST","Clear the list of Surface types",{[1] execVM "\xCam\xCam\data\Scripts\xCam_Surface_Data.sqf"}],
								["","",{}],
								["","",{}]
							],
							[
								"#Default",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							]
						];
	};
	case 8:
	{
		_setting	=	[
							[
								"Import/Export Data",
								["IMP","Import selected data type",{[] execVM "\xCam\xCam\data\Scripts\xCam_Import_Data.sqf"}],
								["DL","Download selected data type from server",{[88,1] spawn xCam_fMessageBox}],
								["UL","Upload selected data type to server",{[88,1] spawn xCam_fMessageBox}],
								["EXC","Export current used colorset",{[] execVM "\xCam\xCam\data\Scripts\xCam_Export_Color.sqf"}]
							],
							[
								"Project",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"Favorite",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"Prefab",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"Colorset",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							]						];
	};
	case 9:
	{
		_setting	=	[
							[
								"Init line data",
								["DID","Delete Init line data",{[0] execVM "\xCam\xCam\data\Scripts\xCam_Init_Data.sqf"}],
								["","",{}],
								["","",{}],
								["","",{}]
							],
							[
								"script = _obj | mission = this",
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							]
						];
	};
	case 10:
	{
		_setting = [0];
	};
	Default {_setting = [0]};
};

if(count _setting == 1) then
{
	_setting = [];
};
_setting