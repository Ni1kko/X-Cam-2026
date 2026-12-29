//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_i","_group","_code","_scale","_pos1","_pos2","_action","_array"];
_group = _this select 0;_code = _this select 1;_scale = _this select 2;
_i = 1;_pos1 = [];_pos2 = [];_action = true;_array = [];

if(!(count _scale == 3)) then {_scale = [1,1,1]};

if(format["%1",_group getVariable "DAC_Data_Array"] in ["<null>","any"]) then
{
	while{_action} do
	{
		_pos1 = getWPPos [_group,_i];
		if((_pos1 select 0) > 0) then
		{
			if(_i > 1) then
			{
				_pos2 = getWPPos [_group,(_i - 1)];
				if(((xCam_Visual_Val select 1) select 2) > 0) then {drawLine3D [[(_pos1 select 0),(_pos1 select 1),((((xCam_Visual_Val select 1) select 5) select 2) / 2)], [(_pos2 select 0),(_pos2 select 1),((((xCam_Visual_Val select 1) select 5) select 2) / 2)], _code]};
			};
			if(((xCam_Visual_Val select 1) select 3) > 0) then {[_pos1,_code,_scale] call xCam_fCalcBoxWay};
			_i = _i + 1;
		}
		else
		{
			_action = false;
		};
	};
}
else
{
	_array = (((_group getVariable "DAC_Data_Array") select 1) select 0);_i = 0;
	if((typename _array) == "ARRAY") then
	{
		for "_i" from 0 to ((count _array) - 1) do
		{
			_pos1 = [((call compile (_array select _i)) select 0),((call compile (_array select _i)) select 1),0];
			if(((xCam_Visual_Val select 1) select 2) > 0) then {drawLine3D [[(_pos1 select 0),(_pos1 select 1),((((xCam_Visual_Val select 1) select 5) select 2) / 2)], (leader _group) modelToWorld [0,0,(((boundingBoxReal (leader _group) select 1) select 2) / 2)], _code]};
			if(((xCam_Visual_Val select 1) select 3) > 0) then {[_pos1,_code,_scale] call xCam_fCalcBoxWay};
		};
	};
};