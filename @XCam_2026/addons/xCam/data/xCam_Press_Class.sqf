//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_i","_data","_index","_scr","_entry","_dbDel"];

_mode = _this select 0;_i = 0;_data = "";_index = 0;_scr = "";_entry = "";_dbDel = false;

if(!(xCam_File_Load)) then
{
	xCam_File_Load = true;
	switch (_mode) do
	{
		case 0:	{
					if((ctrlText 5103) == "Load whole library") then
					{
						{ctrlenable [_x, false]}foreach [5103,5104,5105,5111,5113];
						[] call xCam_fLoadFilter;
						lbclear 5105;_index = lbAdd [5105, ""];lbSetData [5105, _index, ""];lbSetCurSel [5105, 0];
						_scr = [0] spawn xCam_fCheckClasses;
						waituntil {scriptdone _scr};
						ctrlsettext[5102, " All available object classes"];
						{ctrlenable [_x, true]}foreach [5103,5104,5105,5111,5113];
						//lbclear 2105;_index = lbAdd [2105, ""];lbSetData [2105, _index, ""];lbSetCurSel [2105, 0];
						//[0] spawn xCam_fLoadClasses;
					}
					else
					{
						if(count xCam_Library_Filter == 0) then
						{
							for "_i" from 0 to ((lbsize 5105) - 1) do
							{
								_data = (lbData[5105, _i]);
								xCam_Library_Filter pushback _data;
								lbsetcolor[5105, _i, ((cXam_Color_Array select 9) select 0)];
							};
						}
						else
						{
							xCam_Library_Filter = [];
							for "_i" from 0 to ((lbsize 5105) - 1) do
							{
								lbsetcolor[5105, _i, ((cXam_Color_Array select 7) select 0)];
							};
						};
					};
				};
		case 1:	{
					if((ctrlText 5104) == "Unload") then
					{
						if((lbCurSel 5105) > 0) then
						{
							if((lbText[5105, lbCurSel 5105]) in xCam_Library_Filter) then
							{
								{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								{ctrlenable [_x, false]} foreach [1502,1503];
								{ctrlenable [_x, false]}foreach [5103,5104,5105,5111,5113];
								ctrlSetText[2027, format[" Unloading %1 ...",(lbText[5105, lbCurSel 5105])]];
								_scr = [1,(lbText[5105, lbCurSel 5105])] spawn xCam_fRebuildFilter;
								waituntil {scriptdone _scr};
								lbclear 2105;_index = lbAdd [2105, ""];lbSetData [2105, _index, ""];lbSetCurSel [2105, 0];
								_scr = [0] spawn xCam_fLoadClasses;
								waituntil {scriptdone _scr};
								{ctrlenable [_x, true]}foreach [5103,5104,5105,5111,5113];
								{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
								{ctrlenable [_x, true]}foreach [5103,5104,5105,5111,5113];
							}
							else
							{
								[80,1] spawn xCam_fMessageBox;
							};
						}
						else
						{
							[79,1] spawn xCam_fMessageBox;
						};
					}
					else
					{
						if(count xCam_Library_Filter == 0) then
						{
							for "_i" from 0 to ((lbsize 5105) - 1) do
							{
								_data = (lbData[5105, _i]);
								if(["xcam", _data, false] call BIS_fnc_inString) then
								{
									xCam_Library_Filter pushback _data;
									lbsetcolor[5105, _i, ((cXam_Color_Array select 9) select 0)];
								};
							};
						}
						else
						{
							if(!(["xcam", (xCam_Library_Filter select 0), false] call BIS_fnc_inString)) then
							{
								xCam_Library_Filter = [];
								for "_i" from 0 to ((lbsize 5105) - 1) do
								{
									_data = (lbData[5105, _i]);
									if(["xcam", _data, false] call BIS_fnc_inString) then
									{
										xCam_Library_Filter pushback _data;
										lbsetcolor[5105, _i, ((cXam_Color_Array select 9) select 0)];
									}
									else
									{
										lbsetcolor[5105, _i, ((cXam_Color_Array select 7) select 0)];
									};
								};
							}
							else
							{
								xCam_Library_Filter = [];
								for "_i" from 0 to ((lbsize 5105) - 1) do
								{
									_data = (lbData[5105, _i]);
									if(!(["xcam", _data, false] call BIS_fnc_inString)) then
									{
										xCam_Library_Filter pushback _data;
										lbsetcolor[5105, _i, ((cXam_Color_Array select 9) select 0)];
									}
									else
									{
										lbsetcolor[5105, _i, ((cXam_Color_Array select 7) select 0)];
									};
								};
							};
						};
					};
				};
		case 2:	{
					if(!((ctrlText 5111) == "Rebuild")) then
					{
						xCam_Button_Action = 1;
						ctrlshow [2750, false];ctrlenable [2750, false];
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [5100,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,5111,5112,5113,5114];
					}
					else
					{
						xCam_Button_Action = 0;
						{ctrlenable [_x, false]}foreach [5103,5104,5105,5111,5113];
						_data = (lbText[5105, lbCurSel 5105]);
						{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						{ctrlenable [_x, false]} foreach [1502,1503];
						if(!(_data in xCam_Library_Filter)) then
						{
							_dbDel = true;
							xCam_Library_Filter pushback _data;
							lbsetcolor[5105, lbCurSel 5105, ((cXam_Color_Array select 9) select 0)];
							_scr = [format["%1",_data],0] spawn xCam_fRebuildClass;
							waituntil {scriptdone _scr};
						}
						else
						{
							_dbDel = format["xCam\Library_Obj\%1",_data] call iniDB_delete;
							if(_dbDel) then
							{
								_scr = [format["%1",(lbText[5105, lbCurSel 5105])],1] spawn xCam_fRebuildClass;
								waituntil {scriptdone _scr};
							};
						};
						if(_dbDel) then
						{
							lbclear 2105;_index = lbAdd [2105, ""];lbSetData [2105, _index, ""];lbSetCurSel [2105, 0];
							_scr = [0] spawn xCam_fLoadClasses;
							waituntil {scriptdone _scr};
						};
						{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
						{ctrlenable [_x, true]}foreach [5103,5104,5105,5111,5113];
					};
				};
		case 3:	{
					if((ctrlText 5111) == "Rebuild") then
					{
						//nothing
					}
					else
					{
						if((ctrlText 5111) == "Start") then
						{
							_data = (lbData[5105, lbCurSel 5105]);
							if(_data in xCam_Library_Filter) then
							{
								xCam_Library_Filter = xCam_Library_Filter - [_data];
								lbsetcolor[5105, lbCurSel 5105, ((cXam_Color_Array select 7) select 0)];
							}
							else
							{
								xCam_Library_Filter pushback _data;
								lbsetcolor[5105, lbCurSel 5105, ((cXam_Color_Array select 9) select 0)];
							};
						};
					};
				};
		case 4:	{
					if(!((ctrlText 5111) == "Close")) then {xCam_Button_Action = 2} else {xCam_Button_Action = 0};
					ctrlshow [2750, false];ctrlenable [2750, false];
					{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [5100,5101,5102,5103,5104,5105,5106,5107,5108,5109,5110,5111,5112,5113,5114];
				};
		Default {};
	};
	xCam_File_Load = false;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);