//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_id","_data"];

_id = _this select 0;_data = [];

switch (_id) do
{
//-------------------------------------------------------------------------------------------------------------------------
	case 0:
	{
		_data =	[
					[1,"Count objects","Count objects",{if(count xCam_Selected_Objects < 2) then {((lbsize 2107) - 1)} else {count xCam_Selected_Objects}}],
					[0,"Distance to player","Distance to player",{((round ((xCam_Unit_Selected distance player) * 10)) / 10)}],
					[0,"Distance to cursor","Distance to cursor",{((round ((xCam_Unit_Selected distance xCam_World_Pos) * 10)) / 10)}],
					[0,"Distance to leader","Distance to leader",{((round ((xCam_Unit_Selected distance (leader (group xCam_Unit_Selected))) * 10)) / 10)}],
					[0,"Distance to waypoint","Distance to WP",{((round ((xCam_Unit_Selected distance (waypointPosition [(group xCam_Unit_Selected), (currentWaypoint (group xCam_Unit_Selected))])) * 10)) / 10)}],
					[0,"Max cargo capacity","Max cargo capacity",{getNumber (configFile >> "CfgVehicles" >> (typeof xCam_Nearest_Object) >> "transportSoldier")}],
					[0,"Count BuildingPos","Count BuildingPos",{[xCam_Nearest_Object] call Sil_fBuildingPos}],
					[0,"Get Turrets","Get Turrets",{if(xCam_Unit_Selected == (vehicle xCam_Unit_Selected)) then {xCam_Unit_Selected call xCam_fGetTurret} else {(vehicle xCam_Unit_Selected) call xCam_fGetTurret}}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 1:
	{
		_data =	[
					[1,"Frames per second","Frames per second",{round diag_fps}],
					[0,"Knowsabout player","Knowsabout player",{xCam_Unit_Selected knowsabout player}],
					[0,"Someammo unit","Someammo unit",{someammo xCam_Unit_Selected}],
					[0,"Skill unit","Skill unit",{skill xCam_Unit_Selected},[0.1,-0.1],"xCam_Unit_Selected setskill ((skill xCam_Unit_Selected) + _value)"],
					[0,"Damage unit","Damage unit",{getdammage xCam_Unit_Selected},[0.1,-0.1],"xCam_Unit_Selected setdammage ((damage xCam_Unit_Selected) + _value)"],
					[0,"Damage Mouse Object","Damage obj",{getdammage xCam_Nearest_Object}],
					[0,"Current Height","Current Height",{((round ((xCam_Key_Para select 3) * 10)) / 10)}],
					[0,"Camera Height","Camera Height",{((round ((xCam_Cam distance xCam_Logic) * 10)) / 10)}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 2:
	{
		_data =	[
					[1,"Unit position X","PosX",{if(xCam_Brush_Typ == 0) then {[((getPosATL xCam_Unit_Selected) select 0)] call xCam_fConvertPos} else {[(xCam_World_Pos select 0)] call xCam_fConvertPos}}],
					[0,"Cursor position X","CurX",{[(xCam_World_Pos select 0)] call xCam_fConvertPos}],
					[0,"Dialog position X","DlgX",{(xCam_Cam_Para select 3)}],
					[0,"BoundingBox X","BBX",{((boundingBoxReal xCam_Unit_Selected select 1) select 0)}],
					[0,"Velocity unit X","VelX",{((velocity xCam_Unit_Selected) select 0)}],
					[0,"Count all groups","Grp",{count allGroups}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 3:
	{
		_data =	[
					[1,"Unit position Y","PosY",{if(xCam_Brush_Typ == 0) then {[((getPosATL xCam_Unit_Selected) select 1)] call xCam_fConvertPos} else {[(xCam_World_Pos select 1)] call xCam_fConvertPos}}],
					[0,"Cursor position Y","CurY",{[(xCam_World_Pos select 1)] call xCam_fConvertPos}],
					[0,"Dialog position Y","DlgX",{(xCam_Cam_Para select 4)}],
					[0,"BoundingBox Y","BBY",{((boundingBoxReal xCam_Unit_Selected select 1) select 1)}],
					[0,"Velocity unit Y","VelY",{((velocity xCam_Unit_Selected) select 1)}],
					[0,"Count all units","Uni",{count allUnits}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 4:
	{
		_data =	[
					[1,"Cursor ASL position","ASL",{((round (getTerrainHeightASL (xCam_Mouse_Pos) * 1000)) / 1000)}],
					[0,"Unit ASL position","ASL",{((round (((getPosASL xCam_Unit_Selected) select 2) * 1000)) / 1000)}],
					[0,"Unit ATL position","ATL",{((round (((getPosATL  xCam_Unit_Selected) select 2) * 1000)) / 1000)}],
					[0,"BoundingBox Z","BBZ",{((boundingBoxReal xCam_Unit_Selected select 1) select 2)}],
					[0,"Velocity unit Z","VelZ",{((round (((velocity xCam_Unit_Selected) select 2) * 1000)) / 1000)}],
					[0,"Camera orientation","CDir",{(getDir xCam_Cam)}],
					[0,"Count all dead","Dea",{count allDead}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 5:
	{
		_data =	[
					[1,"Distance to cursor","Dist",{((round ((xCam_Unit_Selected distance xCam_World_Pos) * 10)) / 10)}],
					[0,"Surface type","Sur",{surfaceType [(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),0]}],
					[0,"Placement methode","PLM",{(configFile >> "CfgVehicles" >> (typeof xCam_Unit_Selected) >> "placement") call BIS_fnc_GetCfgData}],
					[0,"DAC Debug String","DAC",{xCam_Debug_String}],
					[0,"Save Path","SPA",{(xCam_Edit_Values select 14)}],
					[0,"Refresh","REF",{(xCam_Object_Refresh)}],
					[0,"Visuals parameter","VIS",{(xCam_Visual_Val select 6)}],
					[0,"Group getVariable ""DAC_Excluded""","Var",{xCam_Group_Selected getVariable "DAC_Excluded"}],
					[0,"Group getVariable ""isreduced""","Var",{xCam_Group_Selected getVariable "isreduced"}],
					[0,"Destruction Type","DType",{getText (configFile >> "CfgVehicles" >> (typeof xCam_Nearest_Object) >> "destrType")}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 6:
	{
		_data =	[
					[0,"Mission time","MTime",{round time}],
					[0,"Acceleration time","ATime",{accTime},[0.1,-0.1],{setacctime (acctime + _value)},{setacctime 1}],
					[0,"Daytime","DTime",{((round (daytime * 100)) / 100)},[0.2,-0.2],{skiptime _value},{skiptime -(dayTime - xCam_Daytime_Fact)}],
					[1,"Detection Distance","dDist",{(xCam_Edit_Values select 9)}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 7:
	{
		_data =	[
					[1,"ViewDistance","VDist",{viewdistance},[500,-500],{setviewdistance (viewdistance + _value)},{setviewdistance (xCam_Edit_Values select 15)}],
					[0,"ShadowDistance","SDist",{getShadowDistance},[25,-25],{setshadowdistance (getShadowDistance + _value)},{setshadowdistance 0}],
					[0,"TerrainGrid","TGrid",{0},[0.78125,1.5625,3.125,6.25,12.5,25,50],{setterraingrid _value},{setterraingrid 12.5}],
					[0,"Overcast","OCast",{((round (overcast * 1000)) / 1000)},[0.1,-0.1],"skipTime -24;86400 setOvercast (overcast + _value);skipTime 24;simulWeatherSync;0 setfog 0","skipTime -24;86400 setOvercast 0;skipTime 24;simulWeatherSync;0 setfog 0"],
					[0,"Fog","Fog",{fog},[0.05,-0.05],"0 setfog (fog + _value)","0 setfog 0"],
					[0,"WindDir","WindD",{windDir}],
					[0,"Rain","Rain",{rain},[0.02,-0.02],"0 setrain (rain + _value)","0 setrain 0"],
					[0,"Next weather change","NWC",{nextWeatherChange}]
				];
	};
//-------------------------------------------------------------------------------------------------------------------------
	Default {};
};
_data