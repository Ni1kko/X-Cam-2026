//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_array","_id","_data","_code","_idx"];

_mode = _this select 4;_array = [3055,3056,3057,3058];
_idx = ((lbCurSel 2050) - 1);_id = _array find _mode;

if(((lbCurSel 2050) - 1) == 0) then
{
	_data = [_idx] call xCam_fLoadColVal;
}
else
{
	_data = [_idx] call xCam_fLoadSystem;
};

_code = (((_data select 0) select (_id + 1)) select 2);

if((typename _code) == "STRING") then
{
	call compile _code;
}
else
{
	call _code;
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);