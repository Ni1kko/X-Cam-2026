//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_i","_unit","_group","_list","_index","_c","_condA","_condB"];

xCam_Loading = true;
_mode = _this select 0;_i = 0;_unit = objNull;_group = grpNull;_list = [];_index = 0;_c = -1;_condA = "";_condB = "";

{ctrlenable [_x, false]}foreach [3005,3006,3007,3008,3009,3010,3011,3020];
{lbclear _x} foreach [2000,2001,2002];xCam_ALL_Groups = [];
{_index = lbAdd [_x, " "];lbSetData [_x, _index, " "]} foreach [2000];

xCam_Logic setposATL (getPosATL xCam_Unit_Selected);xCam_Unit_Selected = xCam_Logic;

sleep 0.5;

switch (xCam_Unit_Mode) do
{
	case 0:	{_condA = {true}};
	case 1:	{_condA = {(!(format["%1",((_list select _i) getVariable "DAC_Excluded")] in ["<null>","any"]))}};
	case 2:	{_condA = {(format["%1",((_list select _i) getVariable "DAC_Excluded")] in ["<null>","any"])}};
	Default {};
};

switch (_mode) do
{
	case 0:	{_condB = {true}};
	case 1:	{_condB = {((format["%1",(side (leader (_list select _i)))]) == "WEST")}};
	case 2:	{_condB = {((format["%1",(side (leader (_list select _i)))]) == "EAST")}};
	case 3:	{_condB = {((format["%1",(side (leader (_list select _i)))]) == "GUER")}};
	case 4:	{_condB = {((format["%1",(side (leader (_list select _i)))]) == "CIV")}};
	Default {};
};

if(_mode < 5) then
{
	_list = allGroups;
	for "_i" from 0 to ((count _list) - 1) do
	{
		if((!(format["%1",(_list select _i)] == "<null-group>")) && ((count (units (_list select _i))) > 0)) then
		{
			if(call _condB) then
			{
				if(call _condA) then
				{
					if(!((_list select _i) in xCam_ALL_Groups)) then
					{
						_index = lbAdd [2000, format["%1",(_list select _i)]];
						lbSetData [2000, _index, (_list select _i)];
						xCam_ALL_Groups set [(count xCam_ALL_Groups), (_list select _i)];
						[(leader (_list select _i)),2000,_index] call xCam_fSetLBData;
					};
				};
			};
		};
	};
}
else
{
	_list = list xCam_Trigger;
	if(_mode == 5) then
	{
		xCam_Vehicle_Types = [];xCam_Vehicle_Units = [];
		for "_i" from 0 to ((count _list) - 1) do
		{
			if(format["%1",(group (_list select _i))] == "<null-group>") then
			{
				if(!(format["%1",(typeof (_list select _i))] == "LOGIC")) then
				{
					if((_list select _i) isKindOf "AllVehicles") then
					{
						if(!((format["%1",typeof (_list select _i)]) in xCam_Bad_Objects)) then
						{
							if(!((format["%1",typeof (_list select _i)]) in xCam_Vehicle_Types)) then
							{
								xCam_Vehicle_Types pushback format["%1",typeof (_list select _i)];
								xCam_Vehicle_Units pushback [(_list select _i)];
								_index = lbAdd [2000, format["%1",typeof(_list select _i)]];
								lbSetData [2000, _index, typeof(_list select _i)];
							}
							else
							{
								for "_c" from -1 to ((count xCam_Vehicle_Units) - 1) do
								{
									if(format["%1",typeof ((xCam_Vehicle_Units select _c) select 0)] == format["%1",typeof (_list select _i)]) then
									{
										(xCam_Vehicle_Units select _c) pushback (_list select _i);
									};
								};
							};
						};
					};
				};
			};
		};
	}
	else
	{
		for "_i" from 0 to ((count _list) - 1) do
		{
			if(!(format["%1",(group (_list select _i))] == "<null-group>")) then
			{
				if(format["%1",(typeof (_list select _i))] == "LOGIC") then
				{
					if(!((group (_list select _i)) in xCam_ALL_Groups)) then
					{
						_index = lbAdd [2000, format["%1",(group (_list select _i))]];
						lbSetData [2000, _index, (group (_list select _i))];
						xCam_ALL_Groups set [(count xCam_ALL_Groups), (group (_list select _i))];
					};
				};
			};
		};
	};
};

lbSetCurSel [2000, 0];
ctrlSetText[1015, format[" Groups: %1",((lbsize 2000) - 1)]];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
{ctrlenable [_x, true]}foreach [3005,3006,3007,3008,3009,3010,3011,3020];
xCam_Loading = false;
	