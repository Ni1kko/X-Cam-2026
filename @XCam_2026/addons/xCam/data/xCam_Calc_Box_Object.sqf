//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_curObj","_code","_scale","_pos1","_pos2","_pos3","_pos4","_pos5","_pos6","_pos7","_pos8","_pos9","_pos10"];
_curObj = _this select 0;_code = _this select 1;_scale = _this select 2;
_pos1 = [];_pos2 = [];_pos3 = [];_pos4 = [];_pos5 = [];_pos6 = [];_pos7 = [];_pos8 = [];_pos9 = [];_pos10 = [];

if(!(count _scale == 3)) then {_scale = [1,1,1]};

if(!(isNull _curObj)) then
{
	if(((xCam_Mouse_Para select 0) == 0) && (!(xCam_Key_Move))) then
	{
		_pos1 = (_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),((((boundingBoxReal _curObj select 1) select 2) * 1) * (_scale select 2))]);
		_pos2 = (_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),((((boundingBoxReal _curObj select 1) select 2) * 1) * (_scale select 2))]);
		_pos3 = (_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),((((boundingBoxReal _curObj select 1) select 2) * 1) * (_scale select 2))]);
		_pos4 = (_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),((((boundingBoxReal _curObj select 1) select 2) * 1) * (_scale select 2))]);
		_pos5 = [((_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 0),((_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 1),((getPosATL  _curObj) select 2) + 0.1];
		_pos6 = [((_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 0),((_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 1),((getPosATL  _curObj) select 2) + 0.1];
		_pos7 = [((_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 0),((_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 1),((getPosATL  _curObj) select 2) + 0.1];
		_pos8 = [((_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 0),((_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 1),((getPosATL  _curObj) select 2) + 0.1];
		_pos9 = (_curObj modelToWorld [0,(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),((((boundingBoxReal _curObj select 1) select 2) * 1) * (_scale select 2))]);
		_pos10 = [((_curObj modelToWorld [0,(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 0),((_curObj modelToWorld [0,(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),0]) select 1),((getPosATL  _curObj) select 2) + 0.1];
		switch ((xCam_Visual_Val select 4) select 4) do
		{
			case 1:	{drawLine3D [(_curObj modelToWorld [0,0,-((boundingBoxReal _curObj select 1) select 2)]),(_curObj modelToWorld [0,0,(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]),_code]};
			case 2:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos4],[_pos2,_pos3]]};
			case 3:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos3,_pos4],[_pos3,_pos9],[_pos4,_pos9]]};
			case 4:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1]]};
			case 5:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos3,_pos4],[_pos3,_pos9],[_pos4,_pos9],[_pos3,_pos7],[_pos4,_pos8],[_pos9,_pos10]]};
			case 6:	{{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8]]};
			default	{};
		};
	};
};