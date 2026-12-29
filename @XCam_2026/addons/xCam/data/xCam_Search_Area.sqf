//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_temp","_array","_area","_aPos","_bPos","_cPos","_dPos","_mPos","_i","_result","_filter"];

_aPos = _this select 0;_bPos = _this select 1;_cPos = _this select 2;_dPos = _this select 3;_mPos = _this select 4;_filter = _this select 5;_temp = objNull;_array = [];_area = [];_i = 0;_result = false;

_array = nearestObjects [[(_mPos select 0),(_mPos select 1),0], [], ((_aPos distance _dPos) / 2)];

for "_i" from 0 to ((count _array) - 1) do
{
	_temp = (_array select _i);
	if(!(xCam_Select_Vis)) then
	{
		if(!(format["%1",(_temp getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_result = [[((getPosATL _temp) select 0),((getPosATL _temp) select 1)],[_aPos,_bPos,_dPos,_cPos]] call xCam_fFindPolyPos;
			if(_result) then
			{
				if(count _filter == 0) then
				{
					if(!(_temp in _area)) then {_area pushback _temp};
				}
				else
				{
					if((typeof _temp) in _filter) then
					{
						if(!(_temp in _area)) then {_area pushback _temp};
					};
				};
			};
		};
	}
	else
	{
		if(format["%1",(_temp getvariable "xCamObjData")] in ["<null>","any"]) then
		{
			 if(!(_temp in xCam_Brush_Arrows)) then
			 {
				_result = [[((getPosATL _temp) select 0),((getPosATL _temp) select 1)],[_aPos,_bPos,_dPos,_cPos]] call xCam_fFindPolyPos;
				if(_result) then
				{
					if(count _filter == 0) then
					{
						if(!(_temp in _area)) then {_area pushback _temp};
					};
				};
			};
		};
	};
};
_area