//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_scr","_center","_string","_sxcam"];

_scr = "";_center = [];_string = "";_sxcam = true;

if(!(isDedicated)) then
{
	if (!isNil "xCam_Initialized") exitWith {};
	xCam_Initialized = true;
	waitUntil {!isNull player && isPlayer player};
	
	if(!(isNil 'xcam_allowed')) then {if(typename xcam_allowed == "ARRAY") then {if(!((name player) in xcam_allowed)) then {_sxcam = false}}};

	if(_sxcam) then
	{
		call compile preprocessFileLineNumbers "\xCam\xCam\data\xCam_Storage.sqf";
		call compile preprocessFileLineNumbers "\xCam\xCam\data\xCam_Process_Files.sqf";
		call compile preprocessFileLineNumbers "\xCam\xCam\data\User\_User_Processing.sqf";

		_string = str(configfile >> "cfgworlds" >> worldname);
		xCam_World = [_string] call xCam_fCutString;xCam_Sim = false;xCam_Slo = false;
		xCam_All_Projects = [];xCam_Active_Projects = [];xCam_Cur_Obj_Group = "";xCam_Cur_Pro_Name = "";
		xCam_Obj_Grp_ID = 0;xCam_Obj_Cur_ID = 0;xCam_Mouse_Moving = false;xCam_Copy = false;
			
		_center = getArray(configFile >> "CfgWorlds" >> worldName >> "centerPosition");
		xCam_Trigger = createTrigger ["EmptyDetector", _center];
		xCam_Trigger setTriggerActivation ["Any", "PRESENT", true];
		xCam_Trigger setTriggerArea [((_center select 0) * 4), ((_center select 1) * 4), 0, true ];
		xCam_Trigger setTriggerType "NONE";xCam_Trigger setTriggerStatements ["this", "", ""];

		xCam_Logic = createTrigger ["EmptyDetector", (getPosATL player)];

		xCam_Daytime_Fact = dayTime;xCam_Unit_Selected = xCam_Logic;xCam_Group_Selected = group xCam_Logic;xCam_Player_Array = [];xCam_Multi_Temp = objNull;
		xCam_Temp_Created = objNull;xCam_Temp_Data = [];xCam_Selected_Objects = [];xCam_Last_Selected = [];xCam_PreSelected_Objects = [];xCam_Prefab_Ids = [];
		xCam_ALL_Groups = [];xCam_Vehicle_Types = [];xCam_Vehicle_Units = [];xCam_Prefab_Objects = false;xCam_Prefab_Data = "";xCam_Object_Refresh = true;
		xCam_Nearest_Object = objNull;xCam_Mouse_Object = objNull;xCam_Old_Obj_Group = "";xCam_Old_Pro_Name = "";xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
		xCam_DataBase = [false,false];xCam_Mission_Player = player;xCam_Ref_Obj = objNull;xCam_Last_GroupID = 0;xCam_BB_Object = objNull;xCam_Save_Mode = 0;
		xCam_All_Favorites = [];xCam_Cur_Favorite = [];xCam_Temp_Favorite = [];xCam_All_Prefabs = [];xCam_Cur_Prefab = [];xCam_Positions = [];xCam_Create_List = 0;
		xCam_All_UI_Elements = [];xCam_Vis_UI_Elements = [];xCam_All_UI_Visible = true;xCam_Object_Basics = [];xCam_Prefab_Edit = "";xCam_Camera_Control = [];
		xCam_Terrain_Grid = [5,5,0.1,1,0,[],[[0,0,0,1],[1,1,1,1],[0,1,0,1],[1,0,0,1],[0,0,1,1],[1,1,0,1],[0,1,1,1],[1,0,1,1]]];
		xCam_Multi_List_E = ["Setting range","NotOnWater","NotOnRoad","NoOtherObjects"];xCam_Multi_List_V = [0.1,0,0,0];xCam_Multi_Type = "";

		xCam_Cam_Para = [0,50,45,0,0,1,6,0,3000,50,1,5,100,4,1,0.5,0.7];xCam_Cam_Scene = [[],0,[],0,[],0,[],0,10,0.7,0.7];xCam_Scene_Play = false;
		xCam_Cam_Delay = [0,0,0,0];xCam_Mouse_Para = [0,0,0,0,0,0,0,0,0,0];xCam_Edit_Values = [45,5,0.5,15,1,0.05,0.1,0.5,5,3,10,200000,0,3,"",2000,100,0,0,0,0];
		xCam_Key_Para = [0,0,0,0,0,0,0,0];xCam_Move_Para = [0,0];xCam_Global_Change = [0,0,0,0,0];xCam_Basis_Dir = 0;xCam_Rota_Axis = 0;xCam_Adapt_Dir = 0;
		xCam_Box_Dir = [0,[0,1.5,1]];xCam_Map_Pos = (getPosATL player);xCam_Filter_Objects = [];xCam_Basis_Pos = [];xCam_Rota_Obj = false;xCam_Asl_Mode = 0;xCam_Asl_Value = -100;xCam_Scale_Val = 1;
		xCam_Mouse_Pos = position xCam_Logic;xCam_Cursor_Move = 0;xCam_Random_Values = [360,0,0,0,100];xCam_Automatic_Values = [0,0,0,0,0];xCam_Brush_Values = [360,0,0,0,0];xCam_Filter_Resolution = [1,1];
		xCam_Key_Move = false;xCam_Key_Win = false;xCam_Mouse_Move = false;xCam_Selection_mode = 0;xCam_Selection_Array = [];xCam_Cam_Move = [0,0];xCam_Ctrl_Array = [];xCam_Axis_Move = [];xCam_Axis_Value = [0,0];xCam_Axis_Array = [];
		xCam_Speed_Up = (xCam_Cam_Para select 14);xCam_Micro_Speed = (xCam_Edit_Values select 7);xCam_nMode = 1;xCam_oMode = 1;xCam_G_List = 1;xCam_Unit_Side = 0;xCam_Unit_Mode = 0;xCam_Old_Pos = false;

		xCam_Loading = true;xCam_Head_Control = false;xCam_File_Load = false;xCam_Data_Type = 0;xCam_Filter_Arrays = [];xCam_Copy_Pos = [0,0,0];
		xCam_World_Pos = position xCam_Logic;xCam_Vector_Pos = position xCam_Logic;xCam_Screen_Pos = [0,0];xCam_Coordinates = [];xCam_Multi_Objects = [];
		xCam_Dialog_Size = [0];xCam_Logic_Array = [];xCam_Map_Visible = false;xCam_Searching = false;xCam_Camera_Mode = 0;xCam_Map_Mode = 0;xCam_Map_Zoom = false;
		xCam_Hline_Para = [0,0,0];xCam_Debug_String = "";xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;xCam_Action_Unit = objNull;xCam_Random_Groups = 5;

		xCam_Button_Array1 = [];xCam_Button_Array2 = [];xCam_Button_Array3 = [];xCam_Class_Filter = [];xCam_Filter_ID = 1;xCam_Search_Mode = 0;
		xCam_Button_Layer = [0,0,0,0,0];xCam_Ctrl_Action = false;xCam_Button_Action = 0;xCam_Library_Filter = [];xCam_Var_Filter = 0;
		xCam_Status_ID = 0;xCam_Status_Data = [];xCam_Setting_Array = [];xCam_Load_ID = 0;xCam_Select_Vis = false;xCam_Vis_Array = [];xCam_Pre_Vis = [];
		xCam_Status_Index = [[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0],[0,0]];xCam_LB_Action = false;xCam_Press_U = 0;xCam_Preload_Pro = [];xCam_Preload_Mode = 0;

		xCam_Brush_Typ = 0;xCam_Brush_Data = [10,0,3];xCam_Brush_Array = [];xCam_Brush_Filter = [];xCam_Brush_String = [];xCam_Brush_Objects = [];xCam_Copied_Objects = [];
		xCam_List_Status = [0,0,0,0,0,0,0,0];xCam_Message_time = (time + 2);xCam_Replace_Mode = 0;xCam_Brush_Repeat = 0;xCam_Key_Repeat = 0;
		xCam_System_Messages = [];xCam_LastCam_Para = [];xCam_LastCam_Id = 0;xCam_Break_Value = 0;xCam_Brush_Arrows = [];
		xCam_Plist_ID = 0;xCam_Plist_Str = "";xCam_Collect_Val = [1,1,10,0];xCam_Info_Status = 0;xCam_Working_Height = [0,0,0,0,0];xCam_Working_Dummy = objNull;

		xCam_Visual_Val =	[
								[0,1,1,1,0,5,[1,1,1],[0,1,0,1]],
								[0,0,0,0,6,[1,1,2],[0,0.5,1,1]],
								[0,0,0,0,6,[1,1,1],[1,0,0,1]],
								[0,0,0,0,4,[1,1,1],[0,0,1,1],[1,0,0,1],[1,1,0,1],[0,1,0,1]],
								[1,0,0,0,4,[1,1,1],[1,1,1,1]],
								[0,0,0,4,[1,1,1],[0,1,0,1]],
								-1,1,1
							];

		/*					
		"MainColor","HeadLineColor","HeadLineShadow","BackGroundColor","HeadLineFontColor","FirstCaptionColor","SecondCaptionColor","FirstListColor","SecondListColor","ThirdListColor",
		"FirstButtonTextColor","FirstButtonBackGroundColor","FirstButtonActiveColor","SecondButtonTextColor","SecondButtonBackGroundColor","SecondButtonActiveColor","StatusButtonBackGroundColor",
		"StatusButtonActiveColor","SelectedListColor","SliderBackGroundColor","SliderActiveColor","TooltipBackGroundColor","TooltipFrameColor","TooltipTextColor",
		"FontType1","FontType2","FontType3","FontType4","FontType5","CrossHairColor","SelectionFrameColor","SelectionAreaColor"
		*/

		cXam_Color_Array =	[
								[[0.25,0.3,0.28,1],[5100,5001,4001,4101,4201,4301,4401,1001,1513,1517,36,41,70,105,5018,1500,1507,3500,3550,3650,7001,1701]],
								[[0.47,0.7,0.45,1],[5102,5002,4002,4102,4202,4302,4402,1002,1501,1508,1004,1005,1006,5016,5017,3502,3552,3652,106,7003]],
								[[0,0,0,0.1],[5106,5003,4006,4106,4206,4306,4406,1505,1512,1008,1010,1011,1012,3506,3556,3656,7005,7008,7010]],
								[[1,1,1,0.3],[1907,5107,5021,5022,5023,5024,5025,4007,4107,4207,4307,4407,5030,5032,1506,93,94,95,2003,2004,2052,2008,2009,2041,2010,2011,2012,2110,2111,2112,2013,2014,2018,2019,2020,2028,3507,3557,3657,1703]],
								[[0,0,0,1],[5107,5102,5002,4002,4102,4202,4302,4402,4007,4107,4207,4307,4407,5030,5032,1015,1016,1017,1508,2027,2028,3502,3552,3652,106,7003]],
								[[1,1,1,1],[11,12,13,14,15,16,17,18,19,20,21,22,24,26,28,30,32,34,36,37,39,71,76,79,7008,7010]],
								[[0,1,0,1],[25,27,29,31,33,35,38,40]],
								[[0,0,0,1],[]],
								[[0,1,0,1],[]],
								[[0,0,1,1],[]],
								[[0,0,0,1],[5113,5111,5009,1704,1706,1708,1710,1712,1714,1716,1727,72,73,74,75,84,85,86,150,87,92,3000,3001,3002,3003,2999,3004,3054,3154,3059,3033,3021,3023,3032,601,602,603,42,48,53,58,63,88,3503,3553,3653,1502,1503,1509,1510,7004,7006,7009]],
								[[0.7,0.7,0.7,1],[5114,5112,5015,4010,4110,4210,4310,4410,1705,1707,1709,1711,1713,1715,1717,1728,2020,1800,1801,1802,1803,1804,1805,1806,1807,1902,1808,1809,1896,1810,1811,1812,1903,1813,1904,1905,1906,1850,1851,1852,1853,1854,1855,1856,1857,1858,1859,1894,1895,1908,1901,7006,7009,1703]],
								[[0,1,0,1],[5114,5112,5015,4010,4110,4210,4310,4410,1705,1707,1709,1711,1713,1715,1717,1728,1800,1801,1802,1803,1804,1805,1806,1807,1902,1808,1809,1896,1810,1811,1812,1903,1813,1904,1905,1906,1850,1851,1852,1853,1854,1855,1856,1857,1858,1859,1894,1895,1908,1901]],
								[[1,1,1,0.8],[5103,5104,5004,5005,5006,5007,5008,4003,4103,4203,4218,4303,4403,4004,4104,4204,4304,4404,4011,4111,4211,4220,4311,4411,4012,4017,4019,4021,4112,4117,4212,4312,4412,4417,77,78,80,81,3050,3051,3052,3053,3150,3151,3152,3153,3055,3056,3057,3058,3005,3006,3007,3008,3009,3010,3011,3020,3012,3013,3014,3015,3016,3017,3018,3022,3024,3025,3026,3027,3028,3029,3030,3031,1515,1516,43,44,45,46,47,49,50,51,52,54,55,56,57,59,60,61,62,64,65,66,67,89,90,91]],
								[[0.2,0.2,0.2,1],[5109,5110,5010,5011,5012,5013,5014,4008,4108,4208,4219,4308,4408,4009,4109,4209,4309,4409,4013,4113,4213,4221,4313,4413,4014,4018,4020,4022,4114,4118,4214,4314,4414,4418,1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837,1838,1839,1840,1841,1897,1898,1899,1900,1842,1843,1844,1845,1860,1861,1846,1847,1848,1849,2021,2022,2023,2024,2025,2026,43,44,45,46,47,49,50,51,52,54,55,56,57,59,60,61,62,64,65,66,67,89,90,91]],
								[[0.9,0.5,0.05,1],[5109,5110,5010,5011,5012,5013,5014,4008,4108,4208,4219,4308,4408,4009,4109,4209,4309,4409,4013,4113,4213,4221,4313,4413,4014,4018,4020,4022,4114,4118,4214,4314,4414,4418,1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837,1838,1839,1840,1841,1897,1898,1899,1900,1842,1843,1844,1845,1860,1861,1862,1863,1864,1865,1866,1867,1868,1869,1870,1871,1872,1873,1874,1875,1876,1877,1878,1879,1880,1881,1882,1883,1884,1885]],
								[[0.2,0.2,0.2,0],[1886,1887,1888,1889,1890,1891,1892,1893]],
								[[0.2,0.2,0.2,1],[1886,1887,1888,1889,1890,1891,1892,1893]],
								[[0,1,0,1],[]],
								[[0,0,0,1],[600,97,99,101,108,2054,2056,2058,2060,2062]],
								[[0,1,0,1],[600,97,99,101,108,2054,2056,2058,2060,2062]],
								[[0.25,0.3,0.28,0.5],[5033,5105,5026,5027,5028,5019,5020,5009,5004,5005,5006,5007,5008,4217,4003,4004,4011,4012,4017,4019,4021,4103,4104,4111,4112,4117,4203,4218,4204,4211,4220,4212,4303,4403,4304,4404,4311,4411,4312,4412,4417,4007,4107,4207,4307,4407,5030,5032,4005,4105,4205,4305,4405,5029,5031,2005,2006,2007,2105,2106,2107,3505,3555,3655,2050,2051,2000,2001,1511,2040,1704,1706,1708,1710,1712,1714,1716,1727,7000,1000,86,150,87,92,3000,3001,3002,3003,2999,3004,3054,3154,3059,3033,3021,3023,3032,601,602,603,42,48,53,58,63,88,77,78,80,81,3050,3051,3052,3053,3055,3056,3057,3058,3005,3006,3007,3008,3009,3010,3011,3020,3012,3013,3014,3015,3016,3017,3018,3022,3024,3025,3026,3027,3028,3029,3030,3031,1515,1516,43,44,45,46,47,49,50,51,52,54,55,56,57,59,60,61,62,64,65,66,67,89,90,91]],
								[[0,0,0,1],[5033,5105,5026,5027,5028,5019,5020,5009,5004,5005,5006,5007,5008,4217,4003,4004,4011,4012,4017,4019,4021,4103,4104,4111,4112,4117,4203,4218,4204,4211,4220,4212,4303,4304,4311,4312,4403,4404,4411,4412,4417,4007,4107,4207,4307,4005,4105,4205,4305,2005,2006,2007,2105,2106,2107,3505,3555,3655,2050,2051,2000,2001,1511,2040,1704,1706,1708,1710,1712,1714,1716,1727,38,40,25,27,29,31,33,35,2051,7000,1000,86,150,87,92,3000,3001,3002,3003,2999,3004,3054,3154,3059,3033,3021,3023,3032,601,602,603,42,48,53,58,63,88,77,78,80,81,3050,3051,3052,3053,3055,3056,3057,3058,3005,3006,3007,3008,3009,3010,3011,3020,3012,3013,3014,3015,3016,3017,3018,3022,3024,3025,3026,3027,3028,3029,3030,3031,1515,1516,43,44,45,46,47,49,50,51,52,54,55,56,57,59,60,61,62,64,65,66,67,89,90,91]],
								[[1,1,1,0.7],[5033,5105,5026,5027,5028,5019,5020,5009,5004,5005,5006,5007,5008,4217,4003,4004,4011,4012,4017,4019,4021,4103,4104,4111,4112,4117,4203,4218,4204,4211,4220,4212,4303,4304,4403,4404,4311,4411,4312,4412,4417,4007,4107,4207,4307,4407,5030,5032,4005,4105,4205,4305,4405,5029,5031,2005,2006,2007,2105,2106,2107,3505,3555,3655,2050,2051,2000,2001,1511,2040,1704,1706,1708,1710,1712,1714,1716,1727,38,40,25,27,29,31,33,35,2051,7000,1000,86,150,87,92,3000,3001,3002,3003,2999,3004,3054,3154,3059,3033,3021,3023,3032,601,602,603,42,48,53,58,63,88,77,78,80,81,3050,3051,3052,3053,3055,3056,3057,3058,3005,3006,3007,3008,3009,3010,3011,3020,3012,3013,3014,3015,3016,3017,3018,3022,3024,3025,3026,3027,3028,3029,3030,3031,1515,1516,43,44,45,46,47,49,50,51,52,54,55,56,57,59,60,61,62,64,65,66,67,89,90,91]],
								[[7,0.0185],[1504,5107,5105,4217,4007,4107,4207,4307,4407,5030,5032,4005,4105,4205,4305,4405,5029,5031,38,40,25,27,29,31,33,35,2051,2000,2001,2002,2040,2003,2004,2005,2006,2007,2105,2106,2107,2050,2051,1511,3505,3555,3655,2027,2028,2053,2055,2057,2059,2061,1514,7006,7009]],
								[[7,0.031],[1003]],
								[[7,0.0215],[1704,1706,1708,1710,1712,1714,1716,1727,3000,3001,3002,3004,3033]],
								[[7,0.0205],[5113,5111,5009,3003,2999,86,150,87,92,3054,3154,3059,3021,3023,3032,3503,3553,3653,1502,1503,1509,1510,601,602,603,42,48,53,58,63,88,7004]],
								[[7,0.0185],[5104,25,27,29,31,33,35,38,40,77,78,80,81,3050,3051,3052,3053,3055,3056,3057,3058,3005,3006,3007,3008,3009,3010,3011,3020,3012,3013,3014,3015,3016,3017,3018,3022,3024,3025,3026,3027,3028,3029,3030,3031,1515,1516,43,44,45,46,47,49,50,51,52,54,55,56,57,59,60,61,62,64,65,66,67,89,90,91]],
								[[7,0.018],[5102,5002,4002,4102,4202,4302,4402,96,98,100,107,1015,1016,1017,11,12,13,14,15,16,17,18,19,20,21,22,24,26,28,30,32,34,36,37,39,71,76,79,2027,1508,3502,3552,3652,7003,7008,7010]],
								[[0,0,0,0.5],[1200,1201]],
								[[0.25,0.3,0.28,1],[1202,1203,1204,1205]],
								[[1,1,1,0.3],[1206]],
								[[0,1,0,1],[1013,1720,1721,1722,1723,1724,1725,1726,1729]],
								[[1,0.5,0,1],[1014]],
								[[0,0,0,1],[1003]],
								[[0,1,0,1],[]]
							];
							
		xCam_Obj_Array = [];xCam_Veh_Array = [];xCam_Pos_Array = [];xCam_Line_Array = [];xCam_West_Array = [];xCam_East_Array = [];xCam_Guer_Array = [];xCam_Civ_Array = [];
		xCam_Color_InUse = [];xCam_Color_Active = "First_Default";xCam_Font_Set = [];xCam_Color_Copy_Paste = [];
		xCam_Input_Filter = [[".","0","1","2","3","4","5","6","7","8","9"],["a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z","default"]];
		xCam_Bad_Objects = ["Logic","#mark","#track","Camera","ButterFly_random","HouseFly","Mosquito","HoneyBee","EmptyDetector","weaponholder","SeaGull","Snake_random_F","Rabbit_F","Sign_Arrow_Large_Green_F","Sign_Sphere100cm_F","Sign_Arrow_Direction_Green_F"];
		xCam_Icon_Pool = [[],[]];

		private _rawUid = getPlayerUID player;
		private _uid = if (_rawUid isEqualTo "" || {_rawUid isEqualTo "_SP_PLAYER_"}) then { "SP" } else { _rawUid };
		xCam_Player_UID = _uid;
		xCam_Marker_Id = [format["Pos_%1_Marker",_uid],format["Cam_%1_Marker",_uid],format["Cen_%1_Marker",_uid]];

		xCam_Cam_Position = createmarker [(xCam_Marker_Id select 0), [0,0]];xCam_Cam_Position setMarkerType "o_unknown";xCam_Cam_Position setMarkerColor "ColorBlue";xCam_Cam_Position setmarkersize [0.5,0.5];xCam_Cam_Position setmarkertext format[" %1_Position",name player];
		xCam_Cam_Marker = createmarker [(xCam_Marker_Id select 1), [0,0]];xCam_Cam_Marker setMarkerType "mil_arrow2";xCam_Cam_Marker setMarkerColor "ColorYellow";xCam_Cam_Marker setmarkertext format["%1_Camera",name player];
		xCam_Cam_Center = createmarker [(xCam_Marker_Id select 2), [0,0]];xCam_Cam_Center setMarkerType "selector_selectedMission";xCam_Cam_Center setMarkerColor "ColorBlack";xCam_Cam_Center setmarkersize [0.5,0.5];xCam_Cam_Center setmarkertext format["%1_Target",name player];

		xCam_Terrain_Pos = "logic" createvehiclelocal [0,0,0];

		xCam_Debug_String = [];
			
		sleep 1;
		player allowDamage false;
		private _camVarName = format ["xCam_Cam_%1", _uid];
		missionNamespace setVariable [_camVarName, []];
		if (isMultiplayer) then { publicVariable _camVarName; };
		execVM "\xCam\xCam\data\xCam_Check_Player.sqf";

		_genUI = player addAction ["Start X-Cam 2026", "\xCam\xCam\data\xCam_Start_UI.sqf"];
	};
};