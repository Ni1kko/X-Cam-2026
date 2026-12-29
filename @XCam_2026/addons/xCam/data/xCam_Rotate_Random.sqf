//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_group","_obj","_data"];

_i = 0;_obj = objNull;_data = [];

while{((xCam_Key_Para select 6) == 1)} do
{
	if((xCam_Global_Change select 2) > 0) then
	{
		for [{_i = 0},{_i < count xCam_Selected_Objects},{_i = _i + 1}] do
		{
			_obj = (xCam_Selected_Objects select _i);
			_obj setdir ((direction _obj) + (random (xCam_Global_Change select 2)));
		};
		xCam_Global_Change = [0,0,0,0,0];
	};
	sleep 0.01;
};
{
	_data = call compile (_x getvariable "xCamObjData");
	_data set[1,(direction _x)];
	_x setVariable ["xCamObjData",format["%1",_data],false];
}	foreach xCam_Selected_Objects;

xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Global_Change = [0,0,0,0,0];