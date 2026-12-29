//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_temp","_data","_array","_mode"];

_temp = _this select 0;_data = _this select 1;_array = _this select 2;_mode = 1;
if(count _this == 4) then {_mode = _this select 3};

if(!(isNull _temp)) then
{
	if(!(_temp == xCam_Logic)) then
	{
		if(!(format["%1",(_temp getvariable "xCamVehData")] in ["<null>","any"])) then
		{
			_temp setVariable ["xCamVehData",format["%1",_data],false];_temp setVariable ["xCamCreated","1",false];
		}
		else
		{
			if(!(format["%1",(_temp getvariable "xCamObjData")] in ["<null>","any"])) then
			{
				_temp setVariable ["xCamObjData",format["%1",_data],false];_temp setVariable ["xCamCreated","1",false];_temp setVariable ["xCamProName",xCam_Cur_Pro_Name,false];
			}
			else
			{
				if(!(_mode == 1)) then {deletevehicle _temp};
			};
		};
	};
};
if(!(isNull xCam_Temp_Created)) then {xCam_Temp_Created = objNull};