//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_i","_newPos","_oArray","_uArray","_oFix","_uFix","_p1","_p2","_yDiff","_result"];
		
_newPos = _this select 0;_i = 0;_polySegment = _this select 1;
_oArray = 0;_uArray = 0;_oFix = true;_uFix = true;_p1 = 0;_p2 = 0;_yDiff = 0;_result = false;

for [{_i = 0},{_i < count _polySegment},{_i = _i + 1}] do
{
	if(_i == (count _polySegment - 1)) then
	{
		_p1 = (_polySegment select _i);_p2 = (_polySegment select 0);
	}
	else
	{
		_p1 = (_polySegment select _i);_p2 = (_polySegment select (_i + 1));
	};
	if((((_p1 select 0) < (_newPos select 0)) && ((_p2 select 0) > (_newPos select 0))) || (((_p2 select 0) < (_newPos select 0)) && ((_p1 select 0) > (_newPos select 0)))) then
	{
		_yDiff = ((((_p1 select 1) - (_p2 select 1)) / ((_p1 select 0) - (_p2 select 0))) * ((_newPos select 0) - (_p1 select 0))) + (_p1 select 1);
		if(_yDiff < (_newPos select 1)) then
		{
			_uArray = _uArray + 1;if(_uFix) then {_uFix = false} else {_uFix = true};
		}
		else
		{
			_oArray = _oArray + 1;if(_oFix) then {_oFix = false} else {_oFix = true};
		};
	};
};
if((_oArray > 0) && (_uArray > 0)) then
{
	if((!(_oFix)) && (!(_uFix))) then {_result = true};
};
_result