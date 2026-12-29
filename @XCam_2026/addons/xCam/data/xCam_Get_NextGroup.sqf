//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_i","_data","_string","_val","_mode","_array"];

_mode = _this select 0;_i = 0;_string = "";_val = -1;_data = true;_array = [];

if(_mode == 0) then
{
	while{_data} do
	{
		if(_i in xCam_Prefab_Ids) then
		{
			_i = _i + 1;
		}
		else
		{
			_val = _i;xCam_Prefab_Ids pushback _val;_data = false;
		};
	};
}
else
{
	if(_mode == 1) then
	{
		if(!(format["%1",((xCam_Selected_Objects select 0) getvariable "xCamPreId")] in ["<null>","any"])) then
		{
			_string = ((xCam_Selected_Objects select 0) getvariable "xCamPreId");_i = 1;
			for "_i" from 1 to ((count xCam_Selected_Objects) - 1) do
			{
				if(format["%1",((xCam_Selected_Objects select _i) getvariable "xCamPreId")] in ["<null>","any"]) then
				{
					_data = false;_i = count xCam_Selected_Objects;
				}
				else
				{
					if(!(((xCam_Selected_Objects select _i) getvariable "xCamPreId") == _string)) then
					{
						_data = false;_i = count xCam_Selected_Objects;
					};
				};
			};
		};
		_val = _data;
	}
	else
	{
		if(_mode == 2) then {_array = xCam_Selected_Objects} else {_array = xCam_PreSelected_Objects};
		
		if(!(format["%1",((_array select 0) getvariable "xCamProName")] in ["<null>","any"])) then
		{
			_string = ((_array select 0) getvariable "xCamProName");_i = 1;
			for "_i" from 1 to ((count _array) - 1) do
			{
				if(!(((_array select _i) getvariable "xCamProName") == _string)) then
				{
					_data = false;_i = count _array;
				};
			};
		}
		else
		{
			_data = false
		};
		_val = _data;
	};
};
_val