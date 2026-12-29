//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_curObj","_code","_scale","_pos1","_pos2","_pos3","_pos4","_pos5","_pos6","_pos7","_pos8","_pos9","_pos10"];
_curObj = _this select 0;_code = _this select 1;_scale = _this select 2;
_pos1 = [];_pos2 = [];_pos3 = [];_pos4 = [];_pos5 = [];_pos6 = [];_pos7 = [];_pos8 = [];_pos9 = [];_pos10 = [];

if(!(count _scale == 3)) then {_scale = [1,1,1]};
_scale = [1,1,1];
if(!(isNull _curObj)) then
{
	_pos1 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) - 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) - 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos2 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) + 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) + 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos3 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) + 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) + 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos4 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) - 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) - 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos5 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) - 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) - 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(-((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos6 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) + 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) + 40) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(-((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos7 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) + 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) + 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(-((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos8 = [(((visiblePosition _curObj) select 0) + (Sin ((direction _curObj) - 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos ((direction _curObj) - 140) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(-((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos9 = [(((visiblePosition _curObj) select 0) + (Sin (direction _curObj) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos (direction _curObj) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	_pos10 = [(((visiblePosition _curObj) select 0) + (Sin (direction _curObj) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(((visiblePosition _curObj) select 1) + (Cos (direction _curObj) * (((boundingBox _curObj select 1) select 1) * (_scale select 0)))),(-((boundingBox _curObj select 1) select 2) * (_scale select 2))];
	
	switch ((xCam_Visual_Val select 2) select 4) do
	{
		case 1:	{drawLine3D [(_curObj modelToWorld [0,0,-((boundingBox _curObj select 1) select 2)]),(_curObj modelToWorld [0,0,(((boundingBox _curObj select 1) select 2) * (_scale select 2))]),_code]};
		case 2:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos1 select 0),(_pos1 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos2 select 0),(_pos2 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos3 select 0),(_pos3 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]]]};
		case 3:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos3 select 0),(_pos3 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos9 select 0),(_pos9 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos4 select 0),(_pos4 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos9 select 0),(_pos9 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]]]};
		case 4:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[[(_pos1 select 0),(_pos1 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos2 select 0),(_pos2 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos2 select 0),(_pos2 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos4 select 0),(_pos4 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]],[[(_pos3 select 0),(_pos3 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1],[(_pos1 select 0),(_pos1 select 1),(((boundingBox _curObj select 1) select 2) * (_scale select 2)) + 0.1]]]};
		case 5:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos3,_pos4],[_pos3,_pos9],[_pos4,_pos9],[_pos3,_pos7],[_pos4,_pos8],[_pos9,_pos10]]};
		case 6:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos3],[_pos3,_pos4],[_pos4,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
		default	{};
	};
};