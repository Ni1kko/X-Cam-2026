//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_bpos","_cpos","_i","_group","_obj","_data","_s","_dist","_dir"];

_bpos = [];_cpos = [];_i = 0;_obj = objNull;_s = 0;_data = [];_dist = 0;_dir = 0;

_obj = (xCam_Selected_Objects select 0);
_data = call compile (_obj getvariable "xCamObjData");

while{((xCam_Key_Para select 1) == 1)} do
{
	for [{_i = 0},{_i < count xCam_Selected_Objects},{_i = _i + 1}] do
	{
		_obj = (xCam_Selected_Objects select _i);
		if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_data = call compile (_obj getvariable "xCamObjData");
			_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2) + (xCam_Global_Change select 1)];
			_obj setposATL _bpos;_obj setdir (_data select 1);
		};
	};
	sleep 0.01
};
{
	_data = call compile (_x getvariable "xCamObjData");
	_data set[0,(getPosATL _x) call KK_fPositionToString];
	_x setVariable ["xCamObjData",format["%1",_data],false];
}	foreach xCam_Selected_Objects;

xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Global_Change = [0,0,0,0,0];