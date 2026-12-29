//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_i","_c","_data","_array","_action","_index","_isDB","_entry"];

_i = 0;_c = 0;_data = [];_action = true;_index = 0;_array = [];_mode = 0;_isDB = false;_entry = "";

if(count _this == 0) then
{
	while{_action} do
	{
		if(_i == 0) then
		{
			_data = [_i] call xCam_fLoadColVal;
		}
		else
		{
			_data = [_i] call xCam_fLoadSystem;
		};
		if(count _data > 0) then
		{
			_array pushback ((_data select 0) select 0);
			_i = _i + 1;
		}
		else
		{
			_action = false;
		};
	};
	while{_c < count _array} do
	{
		_index = lbAdd [2050, (_array select _c)];
		lbSetData [2050, _index, (_array select _c)];
		lbSetPicture [2050, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];
		lbSetPictureColor [2050, _index, ((cXam_Color_Array select 36) select 0)];
		lbsetcolor[2050, _index, ((cXam_Color_Array select 7) select 0)];
		_c = _c + 1;
	};
	lbSetCurSel [2050, 0];
	{ctrlenable [_x, false]} foreach [3055,3056,3057,3058];
	{ctrlSetText[_x, ""]} foreach [3055,3056,3057,3058];
	{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetTooltip ""} foreach [3055,3056,3057,3058];
}
else
{
	lbclear 2051;
	if((lbCurSel 2050) > 0) then
	{
		_mode = ((lbCurSel 2050) - 1);_c = 1;
		if(_mode == 0) then
		{
			_data = [_mode] call xCam_fLoadColVal;
		}
		else
		{
			_data = [_mode] call xCam_fLoadSystem;_action = true;_i = 0;
			if(format["%1",(lbData[2050, lbCurSel 2050])] == "Surface types") then
			{
				{if(_foreachIndex > 3) then {_data pushback [_x,["",[],{},{}],["",[],{},{}],["",[],{},{}],["",[],{},{}],["",[],{},{}]]}} foreach xCam_Multi_List_E;
			}
			else
			{
				if(format["%1",(lbData[2050, lbCurSel 2050])] == "Init line data") then
				{
					_isDB = "xCam\xCamInitline" call iniDB_exists;
					if(_isDB) then
					{
						while{_action} do
						{
							_entry = ["xCam\xCamInitline", "xCamInitline", format["init_%1",_i], "STRING"] call iniDB_read;
							if(str(inidb_errno) == "true") then
							{
								_data pushback [_entry,["",[],{},{}],["",[],{},{}],["",[],{},{}],["",[],{},{}],["",[],{},{}]];
								_i = _i + 1;
							}
							else
							{
								_action = false;
							};
						};
					};
				};
			};
		};
		for "_c" from 1 to ((count _data) - 1) do
		{
			_index = lbAdd [2051, ((_data select _c) select 0)];
			lbSetData [2051, _index, ((_data select _c) select 0)];
			lbSetTooltip [2051, _index, format["%1",((_data select _c) select 0)]];
			lbSetPicture [2051, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];
			lbSetPictureColor [2051, _index, ((cXam_Color_Array select 36) select 0)];
			lbsetcolor[2051, _index, ((cXam_Color_Array select 7) select 0)];
		};
		if((lbsize 2051) > 0) then
		{
			lbSetCurSel [2051, 0];
			if(format["%1",(lbData[2050, lbCurSel 2050])] == "Color Settings") then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlCommit 0;
			}
			else
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlCommit 0;
			};
			_array = [3055,3056,3057,3058];_c = 0;
			while{_c < count _array} do
			{
				ctrlSetText[(_array select _c), (((_data select 0) select (_c + 1)) select 0)];
				if(format["%1",(((_data select 0) select (_c + 1)) select 0)] == "") then
				{
					ctrlenable [(_array select _c), false];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_array select _c)) ctrlSetTooltip "";
				}
				else
				{
					ctrlenable [(_array select _c), true];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_array select _c)) ctrlSetTooltip (((_data select 0) select (_c + 1)) select 1);
				};
				_c = _c + 1;
			};
		}
		else
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlCommit 0;
			{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [2053,2054,2055,2056,2057,2058,2059,2060,2061,2062];
			{ctrlenable [_x, false]} foreach [3055,3056,3057,3058];
			{ctrlSetText[_x, ""]} foreach [3055,3056,3057,3058];
		};
	}
	else
	{
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlCommit 0;
		{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [2053,2054,2055,2056,2057,2058,2059,2060,2061,2062];
		{ctrlenable [_x, false]} foreach [3055,3056,3057,3058];
		{ctrlSetText[_x, ""]} foreach [3055,3056,3057,3058];
	};
};

[1] spawn xCam_fDisableUI;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Loading = false;
	