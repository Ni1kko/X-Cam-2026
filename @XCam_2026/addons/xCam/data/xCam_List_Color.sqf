//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_list","_c","_BB_Values","_entry","_data","_obj","_id"];

_list = _this select 0;_c = 0;_BB_Values = [];_entry = "";_data = [];_obj = objNull;_id = 0;

for "_c" from 0 to ((lbsize _list) - 1) do
{
	switch (_list) do
	{
		case 4005:	{
						if((ctrlText 4002) == "Favorites") then
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
						}
						else
						{
							if(!([(lbText[_list, _c]),0] call xCam_fFindMulti)) then
							{
								lbsetcolor[_list, _c, ((cXam_Color_Array select 8) select 0)];
								[27,1,[(lbText[4005, lbCurSel 4005]),1] call xCam_fFindMulti] spawn xCam_fMessageBox;
							}
							else
							{
								_BB_Values = [(lbText[4005, _c]),0] call xCam_fLoadBBValue;
								if(count _BB_Values > 0) then {lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)]};
							};
						};
					};
		case 2106:	{
						_BB_Values = [(lbText[2106, _c]),0] call xCam_fLoadBBValue;
						if(count _BB_Values > 0) then {lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)]};
					};
		case 5031:	{
						if(xCam_Brush_Typ == 3) then
						{
							if((lbsize 5031) > 0) then
							{
								if((xCam_Multi_List_V select _c) == 0) then
								{
									lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
								}
								else
								{
									if(_c == 0) then
									{
										lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
									}
									else
									{
										lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)];
									};
								};
								if((lbCurSel 5031) in [0,1,3]) then {ctrlenable [5033, true]} else {ctrlenable [5033, false]};
								ctrlsettext[5033, format["%1",(xCam_Multi_List_V select (lbCurSel 5031))]];
							};
						}
						else
						{
							if((lbsize 5031) > 0) then {lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)]};
						};
					};
		case 3505:	{
						if(format["%1",(lbData[2050, lbCurSel 2050])] == "Library Settings") then
						{
							_entry = [format["xCam\Library_P3D\%1",(lbText[2051, lbCurSel 2051])], "Model", format["idx_%1",(_c - 1)], "STRING"] call iniDB_read;
							if(str(inidb_errno) == "true") then
							{
								if(((call compile _entry) select 4) >= 0) then {lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)]};
							}
							else
							{
								lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
							};
						}
						else
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
						};
					};
		case 4405:	{
						if((ctrlText 4402) == "Search result") then
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
						}
						else
						{
							if((lbdata[_list, _c]) in xCam_Class_Filter) then {lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)]};
						};
					};
		case 4305:	{
						if(format["%1",(lbData[4305, 0])] == "") then
						{
							if((lbText[4305, _c]) in ["Init data not valid","Init var not found"]) then
							{
								if((lbText[4305, _c]) == "Init data not valid") then
								{
									lbsetcolor[_list, _c, [1,0,0,1]];
								}
								else
								{
									lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
								};
							}
							else
							{
								if((lbText[4305, _c]) in ["Simulation is ON"]) then
								{
									lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
								}
								else
								{
									lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)];
								};
							};
						}
						else
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
						};
					};
		case 5105:	{
						if((lbData[_list, _c]) in xCam_Library_Filter) then
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)];
						}
						else
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
						};
					};
		case 1511:	{
						if((lbText[_list, _c]) in xCam_Preload_Pro) then
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 9) select 0)];
						}
						else
						{
							lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
						};
					};
		Default 	{
						lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
					};
	};
};

if(_list == 4005) then
{
	if((ctrlText 4002) == "Favorites") then
	{
		lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)];
	}
	else
	{
		if(!([(lbText[_list, (lbCurSel _list)]),0] call xCam_fFindMulti)) then {lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 8) select 0)]} else {lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)]};
	};
}
else
{
	if(_list == 5031) then
	{
		if(xCam_Brush_Typ == 3) then
		{
			if((lbsize 5031) > 0) then
			{
				if((lbCurSel _list) == 0) then
				{
					lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)];
				}
				else
				{
					if((xCam_Multi_List_V select (lbCurSel _list)) == 0) then {lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)]} else {lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 9) select 0)]};
				};
			};
		}
		else
		{
			if((lbsize 5031) > 0) then
			{
				lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)];
				if(count xCam_Selected_Objects > 1) then
				{
					if((lbCurSel 5031) == 0) then
					{
						ctrlsettext[5033, "0.1"];
					}
					else
					{
						ctrlsettext[5033, "BoundingBoxSize"];
					};
				};
			};
		};
	}
	else
	{
		if(_list == 1511) then
		{
			if((lbText[_list, (lbCurSel _list)]) in xCam_Preload_Pro) then
			{
				lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 9) select 0)];
			}
			else
			{
				lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)];
			};
		}
		else
		{
			lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)];
		};
	};
};
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504) ctrlSetTextColor ((cXam_Color_Array select 7) select 0);
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTextColor ((cXam_Color_Array select 10) select 0)} foreach [72,73,74,75,84,85];
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2051) ctrlSetTooltip "Press [C] to copy color values // Press [P] to paste color values";
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);