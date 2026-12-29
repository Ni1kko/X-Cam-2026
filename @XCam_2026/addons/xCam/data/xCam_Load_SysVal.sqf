//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_c","_data","_array","_action","_index","_ctrls","_dSet","_next","_entry","_isDB","_i","_string"];

_mode = ((lbCurSel 2050) - 1);_c = 1;_data = [];_action = true;_index = 0;_array = [];_next = true;_entry = "";_isDB = false;
_ctrls = [[2053,2054],[2055,2056],[2057,2058],[2059,2060],[2061,2062]];_dSet = [];_i = 0;_string = "";


if(format["%1",(lbData[2050, lbCurSel 2050])] == "DAC Settings") then
{
	if(isNil "DAC_Basic_Value") then {_next = false};
};
if(_next) then
{
	if((format["%1",(lbData[2050, lbCurSel 2050])] == "Library Settings") && ((lbText[2051, lbCurSel 2051]) != "Data")) then
	{
		_c = 0;lbclear 3505;_string = (lbText[2051, lbCurSel 2051]);
		_index = lbAdd [3505, ""];lbSetData [3505, _index, ""];lbSetCurSel [3505, 0];
		_isDB = format["xCam\Library_P3D\%1",_string] call iniDB_exists;
		if(_isDB) then
		{
			while{_action} do
			{
				_entry = [format["xCam\Library_P3D\%1",_string], "Model", format["idx_%1",_c], "STRING"] call iniDB_read;
				if(str(inidb_errno) == "true") then
				{
					_data = (call compile _entry);
					_index = lbAdd [3505, (_data select 0)];
					lbSetData [3505, _index, format["%1",_data]];
					if((_data select 4) < 0) then
					{
						lbsetcolor[3505, _index, ((cXam_Color_Array select 7) select 0)];
						lbSetPicture [3505, _index, "\ca\data\data\Unknown_object.paa"];
						lbSetPictureColor [3505, _index, ((cXam_Color_Array select 36) select 0)];
					}
					else
					{
						lbsetcolor[3505, _index, ((cXam_Color_Array select 9) select 0)];
						lbSetPicture [3505, _index, (_data select 2)];
						//lbSetPicture [3505, _index, ((xCam_CFG_Define select (_data select 4)) select 1)];
						lbSetPictureColor [3505, _index, ((cXam_Color_Array select 36) select 0)];
					};
					lbSetTooltip [3505, _index, format["%1",_data]];
					_c = _c + 1;
				}
				else
				{
					_action = false;
				};
			};
		}
		else
		{
			player sidechat "Library not found";
		};
	}
	else
	{
		if(format["%1",(lbData[2050, lbCurSel 2050])] in ["Surface types","Init line data"]) then
		{
			{ctrlshow [_x, true]} foreach [2053,2054,2055,2056,2057,2058,2059,2060,2061,2062];
			{
				sliderSetPosition [(_x select 1), 0];ctrlenable [(_x select 0), false];ctrlenable [(_x select 1), false];
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTextColor [1,1,1,0.3];
				ctrlSetText[(_x select 0), "Not defined"];
			}	foreach _ctrls;
		}
		else
		{
			if(_mode == 0) then
			{
				_data = [_mode] call xCam_fLoadColVal;
			}
			else
			{
				_data = [_mode] call xCam_fLoadSystem;
			};
			_array = (_data select ((lbCurSel 2051) + 1));
			xCam_Setting_Array = _array;
			for [{_c = 1},{_c < count _array},{_c = _c + 1}] do
			{
				{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [2053,2054,2055,2056,2057,2058,2059,2060,2061,2062];
				_dSet = (_array select _c);
				if((count (_dSet select 1)) > 0) then
				{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select (_c - 1)) select 0)) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
					sliderSetspeed [((_ctrls select (_c - 1)) select 1), ((_dSet select 1) select 2), ((_dSet select 1) select 2)];sliderSetRange [((_ctrls select (_c - 1)) select 1), ((_dSet select 1) select 0), ((_dSet select 1) select 1)];
					if((typename (_dSet select 2)) == "STRING") then
					{
						sliderSetPosition [((_ctrls select (_c - 1)) select 1), call compile (_dSet select 2)];
						ctrlSetText[((_ctrls select (_c - 1)) select 0), format["%1: %2",(_dSet select 0),call compile (_dSet select 2)]];
					}
					else
					{
						sliderSetPosition [((_ctrls select (_c - 1)) select 1), call (_dSet select 2)];
						ctrlSetText[((_ctrls select (_c - 1)) select 0), format["%1: %2",(_dSet select 0),call (_dSet select 2)]];
					};
				}
				else
				{
					sliderSetPosition [((_ctrls select (_c - 1)) select 1), 0];ctrlenable [((_ctrls select (_c - 1)) select 0), false];ctrlenable [((_ctrls select (_c - 1)) select 1), false];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl ((_ctrls select (_c - 1)) select 0)) ctrlSetTextColor [1,1,1,0.3];
					ctrlSetText[((_ctrls select (_c - 1)) select 0), "Not defined"];
				};
			};
			if((format["%1",(lbData[2050, lbCurSel 2050])] == "Color Settings") && (!(format["%1",(lbData[2051, lbCurSel 2051])] in ["CaptionFont","ListFont","HeadlineFont","FirstButtonFont","SecondButtonFont","ThirdButtonFont"]))) then {((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetBackGroundColor ((cXam_Color_Array select (lbCurSel 2051)) select 0)};
			if(format["%1",(lbData[2050, lbCurSel 2050])] == "Camera scene") then
			{
				[3] execVM "\xCam\xCam\data\Scripts\xCam_Scene_Setup.sqf";
			};
		};
	};
}
else
{
	[86,1] spawn xCam_fMessageBox;
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);