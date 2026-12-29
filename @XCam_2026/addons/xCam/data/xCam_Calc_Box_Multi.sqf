//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_minX","_maxX","_minY","_maxY","_group","_mode","_code","_scale","_bbmax","_pos1","_pos2","_pos3","_pos4","_pos5","_pos6","_pos7","_pos8"];

_group = _this select 0;_code = _this select 1;_scale = _this select 2;
_minX = (_group select 0);_maxX = (_group select 1);_minY = (_group select 2);_maxY = (_group select 3);_bbmax = (_group select 4);
_pos1 = [];_pos2 = [];_pos3 = [];_pos4 = [];_pos5 = [];_pos6 = [];_pos7 = [];_pos8 = [];

if(!(count _scale == 3)) then {_scale = [1,1,1]};

if((!((xCam_Mouse_Para select 4) == 1)) && (!((xCam_Key_Para select 0) == 1))) then
{
	_pos1 = [_minX-(_scale select 0),_maxY+(_scale select 0),((_bbmax * 1) * (_scale select 2))];
	_pos2 = [_maxX+(_scale select 0),_maxY+(_scale select 0),((_bbmax * 1) * (_scale select 2))];
	_pos3 = [_minX-(_scale select 0),_minY-(_scale select 0),((_bbmax * 1) * (_scale select 2))];
	_pos4 = [_maxX+(_scale select 0),_minY-(_scale select 0),((_bbmax * 1) * (_scale select 2))];
	_pos5 = [_minX-(_scale select 0),_maxY+(_scale select 0),0];
	_pos6 = [_maxX+(_scale select 0),_maxY+(_scale select 0),0];
	_pos7 = [_minX-(_scale select 0),_minY-(_scale select 0),0];
	_pos8 = [_maxX+(_scale select 0),_minY-(_scale select 0),0];

	{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]];
};