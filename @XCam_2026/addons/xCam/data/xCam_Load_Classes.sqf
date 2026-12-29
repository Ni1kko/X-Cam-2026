//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_mode","_value","_index","_list","_i","_file","_action","_f"];

_mode = _this select 0;_value = [];_index = 0;_i = 0;_action = true;_f = 0;
_file = [["Library_Obj","_xCamLibraryObjects",2105],["Library_Veh","_xCamLibraryVehicles",2005]];
_list = ((_file select _mode) select 2);

while{_action} do
{
	_value = [format["xCam\%1\%2",((_file select _mode) select 0),((_file select _mode) select 1)], ((_file select _mode) select 1), format["idx_%1",_i], "ARRAY"] call iniDB_read;_f = 0;
	if(str(inidb_errno) == "true") then
	{
		if((_mode == 1) || ((_mode == 0) && (xCam_Filter_ID == 0))) then {_f = 1} else {if(xCam_Filter_ID == 1) then {if((_value select 0) in xCam_Class_Filter) then {_f = 1}} else {if(!((_value select 0) in xCam_Class_Filter)) then {_f = 1}}};
		if(_f == 1) then
		{
			_index = lbAdd [_list, format["%1 - %2",(_value select 0),(_value select 1)]];
			lbSetData [_list, _index, (_value select 0)];
			lbsetcolor[_list, _index, ((cXam_Color_Array select 7) select 0)];
			lbSetTooltip [_list, _index, format["%1",(_value select 0)]];
			lbSetPicture [_list, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
			lbSetPictureColor [_list, _index, ((cXam_Color_Array select 36) select 0)];
			ctrlSetText[1504, format["%1",(_value select 0)]];
		};
		_i = _i + 1;
	}
	else
	{
		_action = false;
	};
};
sleep 0.1;
[1] spawn xCam_fDisableUI;
lbSetCurSel [_list, 0];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Loading = false;