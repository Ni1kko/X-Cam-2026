//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_i","_minX","_maxX","_minY","_maxY","_group","_mode","_code","_scale","_array","_pos1","_pos2","_pos3","_pos4","_pos5","_pos6","_pos7","_pos8","_pos9","_pos10","_pos11"];

_group = _this select 0;_code = _this select 1;_scale = _this select 2;_mode = _this select 3;
_i = 0;_minX = 1000000;_maxX = 0;_minY = 1000000;_maxY = 0;
_pos1 = [];_pos2 = [];_pos3 = [];_pos4 = [];_pos5 = [];_pos6 = [];_pos7 = [];_pos8 = [];_pos9 = [];_pos10 = [];_pos11 = [];

if(!(count _scale == 3)) then {_scale = [1,1,1]};

if((((xCam_Visual_Val select 3) select 4) == 6) && (_mode == 0)) then
{
	{[_x,_code,_scale] call xCam_fCalcBoxOpen} foreach (units _group);
}
else
{
	for "_i" from 0 to ((count (units _group)) - 1) do
	{
		if(((getPosATL ((units _group) select _i)) select 0) < _minX) then {_minX = ((visiblePosition ((units _group) select _i)) select 0)};
		if(((getPosATL ((units _group) select _i)) select 0) > _maxX) then {_maxX = ((visiblePosition ((units _group) select _i)) select 0)};
		if(((getPosATL ((units _group) select _i)) select 1) < _minY) then {_minY = ((visiblePosition ((units _group) select _i)) select 1)};
		if(((getPosATL ((units _group) select _i)) select 1) > _maxY) then {_maxY = ((visiblePosition ((units _group) select _i)) select 1)};
	};

	_pos1 = [_minX-(_scale select 0),_maxY+(_scale select 0),((((boundingBoxReal (leader _group) select 1) select 2) * 2) * (_scale select 2))];
	_pos2 = [_maxX+(_scale select 0),_maxY+(_scale select 0),((((boundingBoxReal (leader _group) select 1) select 2) * 2) * (_scale select 2))];
	_pos3 = [_minX-(_scale select 0),_minY-(_scale select 0),((((boundingBoxReal (leader _group) select 1) select 2) * 2) * (_scale select 2))];
	_pos4 = [_maxX+(_scale select 0),_minY-(_scale select 0),((((boundingBoxReal (leader _group) select 1) select 2) * 2) * (_scale select 2))];
	_pos5 = [_minX-(_scale select 0),_maxY+(_scale select 0),0];
	_pos6 = [_maxX+(_scale select 0),_maxY+(_scale select 0),0];
	_pos7 = [_minX-(_scale select 0),_minY-(_scale select 0),0];
	_pos8 = [_maxX+(_scale select 0),_minY-(_scale select 0),0];
	_pos9 = [(_minX + ((_maxX - _minX) / 2)),(_minY + ((_maxY - _minY) / 2)),((((boundingBoxReal (leader _group) select 1) select 2) * 2) * (_scale select 2))];
	_pos10 = [(_minX + ((_maxX - _minX) / 2)),(_minY + ((_maxY - _minY) / 2)),-((((boundingBoxReal (leader _group) select 1) select 2) * 2) * (_scale select 2))];
	_pos11 = [((visiblePosition (leader _group)) select 0),((visiblePosition (leader _group)) select 1),((((boundingBoxReal (leader _group) select 1) select 2) * 2) * ((_scale select 2) * 1))];
	
	if(_mode == 0) then
	{
		switch ((xCam_Visual_Val select 3) select 4) do
		{
			case 1:	{drawLine3D [_pos9,_pos10,_code]};
			case 2:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos1 select 0),(_pos1 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos2 select 0),(_pos2 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos3 select 0),(_pos3 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]]]};
			case 3:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos1 select 0),(_pos1 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos2 select 0),(_pos2 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos2 select 0),(_pos2 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos1 select 0),(_pos1 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]]]};
			case 4:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
			case 5:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
			default	{};
		};
	}
	else
	{
		switch ((xCam_Visual_Val select 0) select 5) do
		{
			case 1:	{drawLine3D [_pos9,_pos10,_code]};
			case 2:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos1 select 0),(_pos1 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos2 select 0),(_pos2 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos3 select 0),(_pos3 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]]]};
			case 3:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos1 select 0),(_pos1 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos2 select 0),(_pos2 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos2 select 0),(_pos2 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1],[(_pos1 select 0),(_pos1 select 1),(((boundingBoxReal (leader _group) select 1) select 2) * (_scale select 2)) + 0.1]]]};
			case 4:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
			case 5:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
			case 6:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
			default	{};
		};
	};
};