//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_obj","_i"];

_mode = _this select 0;_obj = objNull;_i = 0;
ctrlshow [1051, true];ctrlenable [1051, true];

if(_mode == 0) then
{
	if(count (call compile xCam_Cur_Obj_Group) > 0) then
	{
		for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
		{
			_obj = ((call compile xCam_Cur_Obj_Group) select _i);
			if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then
			{
				deletemarkerlocal (_obj getvariable "xCamMarkerData");
				_obj setVariable ["xCamMarkerData",nil,false];
			};
		};
	};
}
else
{
	if(count xCam_Veh_Array > 0) then
	{
		for "_i" from 0 to ((count xCam_Veh_Array) - 1) do
		{
			_obj = (xCam_Veh_Array select _i);
			if(!(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"])) then
			{
				deletemarkerlocal (_obj getvariable "xCamMarkerData");
				_obj setVariable ["xCamMarkerData",nil,false];
			};
		};
	};
};

ctrlshow [1051, false];ctrlenable [1051, false];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);