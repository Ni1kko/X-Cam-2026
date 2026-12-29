//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_btn","_xcord","_ycord","_mode","_id","_ctrlPosC","_ctrlPosD","_ctrlPosE","_index","_oldM","_temp","_data","_oldM","_ef","_scr"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_ycord = _this select 3;_mode = _this select 4;_id = _this select 5;_index = 0;_temp = objNull;_data = [];_oldM = xCam_nMode;_ef = "";_scr = "";

_ctrlPosC = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1013));
_ctrlPosD = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1014));
_ctrlPosE = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _id));

if(_mode < 5) then
{
	if(!(xCam_nMode == _mode)) then
	{
		if((xCam_nMode == 3) && (xCam_Prefab_Objects)) then
		{
			[29,1] spawn xCam_fMessageBox;
		}
		else
		{
			if((xCam_nMode == 3) && (!(isNull xCam_Working_Dummy))) then
			{
				_obj = xCam_Working_Dummy;xCam_Working_Dummy = objNull;deletevehicle _obj;
				{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [600,601,602,603,1904,1905,1906,1907];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 41) ctrlSetPosition [((xCam_Ctrl_Working_H select 0) select 0),((xCam_Ctrl_Working_H select 0) select 1),((xCam_Ctrl_Working_H select 0) select 2),((xCam_Ctrl_Working_H select 0) select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 68) ctrlSetPosition [((xCam_Ctrl_Working_H select 1) select 0),((xCam_Ctrl_Working_H select 1) select 1),((xCam_Ctrl_Working_H select 1) select 2),((xCam_Ctrl_Working_H select 1) select 3)];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 69) ctrlSetPosition [((xCam_Ctrl_Working_H select 2) select 0),((xCam_Ctrl_Working_H select 2) select 1),((xCam_Ctrl_Working_H select 2) select 2),((xCam_Ctrl_Working_H select 2) select 3)];
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [41,68,69];
			};
			xCam_Color_Copy_Paste = [];
			if(_oldM == 1) then {_scr = [0,57,0,0,0,1,0] spawn xCam_fKeyControl;sleep 0.1;waituntil {scriptdone _scr}};
			if(!(isNull xCam_Unit_Selected)) then
			{
				_temp = xCam_Unit_Selected;
				if(!(xCam_Unit_Selected == xCam_Logic)) then
				{
					if(!(format["%1",(_temp getvariable "xCamVehData")] in ["<null>","any"])) then
					{
						_data = [[[((getPosATL _temp) select 0)] call xCam_fConvertPos,[((getPosATL _temp) select 1)] call xCam_fConvertPos,(xCam_Key_Para select 3)],(xCam_Key_Para select 4),xCam_Cur_Obj_Group];
					}
					else
					{
						_data = [(getPosATL _temp) call KK_fPositionToString,(xCam_Key_Para select 4),xCam_Cur_Obj_Group];
					};
				};
			};
			xCam_Logic setposATL [((getPosATL _temp) select 0),((getPosATL _temp) select 1),0];xCam_Selected_Objects = [];
			xCam_Unit_Selected = xCam_Logic;xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;xCam_unit = xCam_Logic;
			xCam_nMode = _mode;
			switch (xCam_nMode) do
			{
				case 1:	{
							if(!(isNull _temp)) then {[_temp,_data,[2006,2007,2106,2107],_oldM] call xCam_fSaveData};
							ctrlSetText[1015, " Groups:"];ctrlSetText[1016, " Units:"];ctrlSetText[1017, " Data:"];
							[] spawn xCam_fSwitchData;
							[] spawn xCam_fDetectUnit;
							_ef = ["xCam_EF_ID", "onEachFrame", xCam_fCamUnit] call BIS_fnc_addStackedEventHandler;
							//[] spawn xCam_fCamUnit;
							{ctrlshow [_x, true];ctrlenable [_x, true]} foreach	[
																					1014,3033,2000,2001,2003,2004,2008,2009,2015,3003,2999,3005,3006,3007,3008,3009,3010,3011,3020,3021,3012,3013,3014,3015,
																					3016,3017,3018,3022,3023,3024,3025,3026,3027,3028,3029,3030,3031,3032,1804,1805,1806,1807,1902,1808,
																					1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837
																				];
							{ctrlshow [_x, false];ctrlenable [_x, false]} foreach	[
																						2005,2006,2007,3050,3051,3052,3053,2010,2011,2012,2013,2014,2016,1809,1810,2105,2106,2107,2110,2111,2112,3150,3151,3152,3153,3154,1896,1897,1898,1899,1900,
																						2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,3055,3056,3057,3058,3059,1838,1839,1840,1841,1842,1843,1844,1845,2063,
																						2053,2054,2055,2056,2057,2058,2059,2060,2061,2062
																					];
							((uiNamespace getVariable "xCam_Ctrls") displayCtrl 3054) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 3054) ctrlCommit 0.1;
							{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
							lbSetCurSel [2000, xCam_Last_GroupID];
						};
				case 2:	{
							if(!(isNull _temp)) then {[_temp,_data,[2000,2106,2107],_oldM] call xCam_fSaveData};
							ctrlSetText[1015, " Classes:"];ctrlSetText[1016, " Types:"];ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
							[] spawn xCam_fDetectVehicle;
							_ef = ["xCam_EF_ID", "onEachFrame", xCam_fCamVehicle] call BIS_fnc_addStackedEventHandler;
							//[] spawn xCam_fCamVehicle;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3054,1809];
							{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [2005,2006,2007,3050,3051,3052,3053,3054,2010,2011,2012,1809,1838,1839,1840,1841];
							{ctrlshow [_x, false];ctrlenable [_x, false]} foreach	[
																						1014,3019,2000,2001,2003,2004,2015,3003,2999,3005,3006,3007,3008,3009,3010,3011,3020,3021,3012,
																						3013,3014,3015,3016,3017,3018,3022,3023,3024,3025,3026,3027,3028,3029,3030,3031,3032,1804,1805,1806,1807,1902,1808,
																						1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837,1842,1843,1844,1845,2063,
																						3033,2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2008,2009,2013,2014,2016,3055,3056,3057,3058,3059,1810,2105,2106,2107,2110,
																						2111,2112,3150,3151,3152,3153,3154,1896,1897,1898,1899,1900,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2040,2041
																					];
							if((lbsize 2005) == 0) then
							{
								xCam_Loading = true;
								[0] spawn xCam_fDisableUI;
								sleep 0.1;
								_index = lbAdd [2005, ""];lbSetData [2005, _index, ""];lbSetCurSel [2005, 0];
								[1] spawn xCam_fLoadClasses;
							};
							if((lbsize 2007) == 0) then
							{
								_index = lbAdd [2007, ""];lbSetData [2007, _index, ""];lbSetCurSel [2007, 0];
							};
							{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
						};
				case 3:	{
							if(!(isNull _temp)) then {[_temp,_data,[2000,2006,2007],_oldM] call xCam_fSaveData};
							ctrlSetText[1015, " Classes:"];ctrlSetText[1016, " Types:"];ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
							[] spawn xCam_fDetectObject;
							_ef = ["xCam_EF_ID", "onEachFrame", xCam_fCamObject] call BIS_fnc_addStackedEventHandler;
							//[] spawn xCam_fCamObject;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3154,1896];
							{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [2105,2106,2107,2110,2111,2112,3150,3151,3152,3153,3154,1896,1897,1898,1899,1900];
							{ctrlshow [_x, false];ctrlenable [_x, false]} foreach	[
																						1014,3019,2000,2001,2003,2004,2015,3003,2999,3005,3006,3007,3008,3009,3010,3011,3020,3021,3012,
																						3013,3014,3015,3016,3017,3018,3022,3023,3024,3025,3026,3027,3028,3029,3030,3031,3032,1804,1805,1806,1807,1902,1808,
																						1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837,1842,1843,1844,1845,2063,
																						2005,2006,2007,3050,3051,3052,3053,3054,2010,2011,2012,1809,1838,1839,1840,1841,
																						3033,2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2008,2009,2013,2014,2016,3055,3056,3057,3058,3059,1810,
																						2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2040,2041
																					];
							if((lbsize 2105) == 0) then
							{
								xCam_Loading = true;
								[0] spawn xCam_fDisableUI;
								sleep 0.1;
								_index = lbAdd [2105, ""];lbSetData [2105, _index, ""];lbSetCurSel [2105, 0];
								[0] spawn xCam_fLoadClasses;
							};
							if((lbsize 2107) == 0) then
							{
								_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];lbSetCurSel [2107, 0];
							};
							if((xCam_Visual_Val select 6) < 0) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
						};
				case 4:	{
							if(!(isNull _temp)) then {[_temp,_data,[2000,2006,2007,2106,2107],_oldM] call xCam_fSaveData};
							ctrlSetText[1015, " Setting:"];ctrlSetText[1016, " Parameter:"];ctrlSetText[1017, " Values:"];
							_ef = ["xCam_EF_ID", "onEachFrame", xCam_fCamSetting] call BIS_fnc_addStackedEventHandler;
							{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3059,1810];
							{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [2050,2051,2013,2014,3055,3056,3057,3058,3059,1810,1842,1843,1844,1845];{ctrlshow [_x, true]} foreach [2052,3059,2016,2063];
							{ctrlshow [_x, false];ctrlenable [_x, false]} foreach	[
																						1014,3019,2000,2001,2003,2004,2015,3003,2999,3005,3006,3007,3008,3009,3010,3011,3020,3021,3012,3013,3014,
																						3015,3016,3017,3018,3022,3023,3024,3025,3026,3027,3028,3029,3030,3031,3032,1804,1805,1806,1807,1902,1808,
																						1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837,1838,1839,1840,1841,
																						3033,2005,2006,2007,3050,3051,3052,3053,3054,2008,2009,2010,2011,2012,1809,2105,2106,2107,2110,2111,2112,3150,3151,3152,3153,3154,1896,1897,1898,1899,1900,2040,2041
																					];
							if((lbsize 2050) == 0) then
							{
								[0] spawn xCam_fDisableUI;
								sleep 0.1;
								_index = lbAdd [2050, ""];lbSetData [2050, _index, ""];lbSetCurSel [2050, 0];
								[] call xCam_fLoadSysSet;
							}
							else
							{
								if((lbCurSel 2050) > 0) then
								{
									{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [2053,2054,2055,2056,2057,2058,2059,2060,2061,2062];
								};
							};
							{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4];
						};
				Default {};
			};
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1013) ctrlSetPosition [((xCam_Ctrl_Pos_Btn_1 select (_mode - 1)) select 0) + 0.01,(_ctrlPosC select 1),(_ctrlPosC select 2),(_ctrlPosC select 3)];
		};
	};
}
else
{
	if(_mode < 13) then
	{
		xCam_G_List = (_mode - 4);
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1014) ctrlSetPosition [(_ctrlPosE select 0)+0.008,(_ctrlPosE select 1)+0.007,(_ctrlPosD select 2),(_ctrlPosD select 3)];
		[(_mode - 4),_btn] spawn xCam_fExecBtn1;
	}
	else
	{
		if(_mode < 22) then
		{
			[(_mode - 13),_btn] spawn xCam_fExecBtn2;
		}
		else
		{
			[(_mode - 21),_btn] spawn xCam_fExecBtn3;
		};
	};
};

{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetBackgroundColor [0,0,0,0.6]} foreach [1013,1014];
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [1013,1014];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);