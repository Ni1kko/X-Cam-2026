//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_curObj","_code","_scale","_pos1","_pos2","_pos3","_pos4","_pos5","_pos6","_pos7","_pos8","_pos9","_pos10","_pos11","_pos12","_pos13"];
_curObj = _this select 0;_code = _this select 1;_scale = _this select 2;
_pos1 = [];_pos2 = [];_pos3 = [];_pos4 = [];_pos5 = [];_pos6 = [];_pos7 = [];_pos8 = [];_pos9 = [];_pos10 = [];_pos11 = [];_pos12 = [];_pos13 = [];

if(!(count _scale == 3)) then {_scale = [1,1,1]};

if(!(isNull xCam_BB_Object)) then {_scale = [1,1,1]};

if(!(isNull _curObj)) then
{
	if(count xCam_BB_Values > 0) then
	{
		if((xCam_BB_Values select 3) > 0) then
		{
			if((xCam_BB_Values select 3) == 1) then
			{
				_pos12 = [(getPosATL _curObj select 0) + (Sin ((direction _curObj) + 90) * (xCam_BB_Values select 4)),(getPosATL _curObj select 1) + (Cos ((direction _curObj) + 90) * (xCam_BB_Values select 4)),(getPosATL _curObj select 2)];
				_pos13 = [(getPosATL _curObj select 0) + (Sin ((direction _curObj) + 90) * (xCam_BB_Values select 4)),(getPosATL _curObj select 1) + (Cos ((direction _curObj) + 90) * (xCam_BB_Values select 4)),(getPosATL _curObj select 2) + (((boundingBoxReal _curObj select 1) select 2) * 2)];
			}
			else
			{
				_pos12 = [(getPosATL _curObj select 0) + (Sin ((direction _curObj) + 180) * (xCam_BB_Values select 4)),(getPosATL _curObj select 1) + (Cos ((direction _curObj) + 180) * (xCam_BB_Values select 4)),(getPosATL _curObj select 2)];
				_pos13 = [(getPosATL _curObj select 0) + (Sin ((direction _curObj) + 180) * (xCam_BB_Values select 4)),(getPosATL _curObj select 1) + (Cos ((direction _curObj) + 180) * (xCam_BB_Values select 4)),(getPosATL _curObj select 2) + (((boundingBoxReal _curObj select 1) select 2) * 2)];
			};
			drawLine3D [_pos12,_pos13,[1,1,1,1]];
		};
	};
	_pos1 = (_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos2 = (_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos3 = (_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos4 = (_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos5 = (_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos6 = (_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos7 = (_curObj modelToWorld [(-((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos8 = (_curObj modelToWorld [(((boundingBoxReal _curObj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos9 = (_curObj modelToWorld [0,((((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)) * 1.5),(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
	_pos10 = (_curObj modelToWorld [((((boundingBoxReal _curObj select 1) select 0) * (_scale select 1)) * ((xCam_Box_Dir select 1) select 0)),((((boundingBoxReal _curObj select 1) select 1) * (_scale select 1)) * ((xCam_Box_Dir select 1) select 1)),((((boundingBoxReal _curObj select 1) select 2) * (_scale select 2)) * ((xCam_Box_Dir select 1) select 2))]);
	_pos11 = (_curObj modelToWorld [0,0,(((boundingBoxReal _curObj select 1) select 2) * (_scale select 2))]);
};

{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8],[_pos5,_pos6],[_pos6,_pos8],[_pos7,_pos8],[_pos7,_pos5],[_pos1,_pos9],[_pos2,_pos9],[_pos10,_pos11]];