//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode","_string","_obj","_mn","_mo","_i"];

_string = _this select 0;_mode = _this select 1;_i = 0;_mo = "";_mn = "";_obj = objNull;
ctrlshow [1051, true];ctrlenable [1051, true];

if(_mode == 0) then
{
	if(count (call compile xCam_Cur_Obj_Group) > 0) then
	{
		for "_i" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
		{
			_obj = ((call compile xCam_Cur_Obj_Group) select _i);
			if(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"]) then
			{
				_mo = createmarkerlocal [format["xcam_ma_%1",_obj], (getPosATL _obj)];_mo setMarkerShapelocal "RECTANGLE";_mo setMarkerColorlocal _string;
				_mo setMarkerSizelocal [((boundingBoxReal _obj select 1) select 0),((boundingBoxReal _obj select 1) select 1)];_mo setMarkerDirlocal (direction _obj);
				_obj setVariable ["xCamMarkerData",format["xcam_ma_%1",_obj],false];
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
			if(format["%1",(_obj getvariable "xCamMarkerData")] in ["<null>","any"]) then
			{
				_mo = createmarkerlocal [format["xcam_ma_%1",_obj], (getPosATL _obj)];_mo setMarkerShapelocal "RECTANGLE";_mo setMarkerColorlocal _string;
				_mo setMarkerSizelocal [((boundingBoxReal _obj select 1) select 0),((boundingBoxReal _obj select 1) select 1)];_mo setMarkerDirlocal (direction _obj);
				_obj setVariable ["xCamMarkerData",format["xcam_ma_%1",_obj],false];
			};
		};
	};
};

ctrlshow [1051, false];ctrlenable [1051, false];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);