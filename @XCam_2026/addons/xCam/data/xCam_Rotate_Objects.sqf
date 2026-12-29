//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_group","_obj","_data","_dist"];

_i = 0;_obj = objNull;_data = [];_dist = 0;

while{((xCam_Key_Para select 5) == 1)} do
{
	_dist = (xCam_Global_Change select 2);
	xCam_Object_Refresh = true;
	for [{_i = 0},{_i < count xCam_Selected_Objects},{_i = _i + 1}] do
	{
		_obj = (xCam_Selected_Objects select _i);
		if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_data = call compile (_obj getvariable "xCamObjData");
			_obj setdir ((_data select 1) + _dist);
		};
	};
	xCam_Object_Refresh = false;
	sleep 0.02
};
{
	_data = call compile (_x getvariable "xCamObjData");
	_data set[1,(direction _x)];
	_x setVariable ["xCamObjData",format["%1",_data],false];
}	foreach xCam_Selected_Objects;

xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Global_Change = [0,0,0,0,0];xCam_Object_Refresh = true;