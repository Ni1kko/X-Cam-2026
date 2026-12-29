//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_apos","_bpos","_cpos","_i","_group","_obj","_data","_s","_dist","_dir"];

ctrlshow [1051, true];ctrlenable [1051, true];
_apos = _this call KK_fPositionToString;
_bpos = [];_cpos = [];_i = 0;_obj = objNull;_s = 0;_data = [];_dist = 0;_dir = 0;

if((xCam_Key_Para select 5) == 0) then
{
	{
		if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_data = call compile (_x getvariable "xCamObjData");
			_dist = [[((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
			_dir = ((((call compile (_data select 0)) select 0) - ((call compile _apos) select 0)) atan2 (((call compile (_data select 0)) select 1) - ((call compile _apos) select 1)));
			_bpos = [((call compile _apos) select 0) + (Sin (_dir + (xCam_Global_Change select 0)) * _dist),((call compile _apos) select 1) + (Cos (_dir + (xCam_Global_Change select 0)) * _dist),((call compile (_data select 0)) select 2)];
			if((call compile (_x getvariable "xCamAslVal")) == -100) then
			{
				_x setposATL _bpos;
			}
			else
			{
				_x setPosASL [(_bpos select 0),(_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
			};
			_x setdir ((_data select 1) + (xCam_Global_Change select 0));
			_data set[0,_bpos call KK_fPositionToString];_data set[1,((_data select 1) + (xCam_Global_Change select 0))];
			_x setVariable ["xCamObjData",format["%1",_data],false];
		};
	}	foreach xCam_Selected_Objects;
}
else
{
	{
		if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_data = call compile (_x getvariable "xCamObjData");
			if((call compile (_x getvariable "xCamAslVal")) == -100) then
			{
				_x setposATL (call compile (_data select 0));
			}
			else
			{
				_x setPosASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(call compile (_x getvariable "xCamAslVal"))];
			};
			_x setdir ((_data select 1) + (xCam_Global_Change select 0));
			_data set[1,((_data select 1) + (xCam_Global_Change select 0))];
			_x setVariable ["xCamObjData",format["%1",_data],false];
		};
	}	foreach xCam_Selected_Objects;
};

xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Global_Change = [0,0,0,0,0];
ctrlshow [1051, false];ctrlenable [1051, false];