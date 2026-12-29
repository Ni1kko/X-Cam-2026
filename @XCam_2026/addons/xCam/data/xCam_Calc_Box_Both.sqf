//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_obj","_array","_code","_scale","_userS","_c","_pos1","_pos2","_pos3","_pos4","_pos5","_pos6","_pos7","_pos8","_pos9","_pos10","_pos11"];
_obj = objNull;_array = _this select 0;_code = _this select 1;_scale = _this select 2;_c = ((count _array) - 1);_i = (_c - (xCam_Edit_Values select 13));_userS = 1;
_pos1 = [];_pos2 = [];_pos3 = [];_pos4 = [];_pos5 = [];_pos6 = [];_pos7 = [];_pos8 = [];if(count _array < (xCam_Edit_Values select 13)) then {_i = -1};

while{_c > _i} do
{
	_obj = (_array select _c);
	if((typename _obj) == "OBJECT") then
	{
		if(!(isNull _obj)) then
		{
			_pos1 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos2 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos3 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos4 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos5 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos6 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos7 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			_pos8 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * (_scale select 0)),(-((boundingBoxReal _obj select 1) select 1) * (_scale select 1)),(-((boundingBoxReal _obj select 1) select 2) * (_scale select 2))]);
			{drawLine3D [(_x select 0),(_x select 1),_code]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8],[_pos5,_pos6],[_pos6,_pos8],[_pos7,_pos8],[_pos7,_pos5]];
			if(!(format["%1",(_obj getvariable "xCamScaleVal")] in ["<null>","any"])) then
			{
				if(!(format["%1",(_obj getvariable "xCamScaleVal")] == "1")) then
				{
					_userS = (call compile (_obj getvariable "xCamScaleVal"));
					_pos1 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * _userS),(((boundingBoxReal _obj select 1) select 1) * _userS),(((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos2 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * _userS),(((boundingBoxReal _obj select 1) select 1) * _userS),(((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos3 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * _userS),(-((boundingBoxReal _obj select 1) select 1) * _userS),(((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos4 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * _userS),(-((boundingBoxReal _obj select 1) select 1) * _userS),(((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos5 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * _userS),(((boundingBoxReal _obj select 1) select 1) * _userS),(-((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos6 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * _userS),(((boundingBoxReal _obj select 1) select 1) * _userS),(-((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos7 = (_obj modelToWorld [(-((boundingBoxReal _obj select 1) select 0) * _userS),(-((boundingBoxReal _obj select 1) select 1) * _userS),(-((boundingBoxReal _obj select 1) select 2) * _userS)]);
					_pos8 = (_obj modelToWorld [(((boundingBoxReal _obj select 1) select 0) * _userS),(-((boundingBoxReal _obj select 1) select 1) * _userS),(-((boundingBoxReal _obj select 1) select 2) * _userS)]);
					{drawLine3D [(_x select 0),(_x select 1),[1,1,1,1]]} foreach [[_pos1,_pos2],[_pos2,_pos4],[_pos3,_pos4],[_pos3,_pos1],[_pos1,_pos5],[_pos2,_pos6],[_pos3,_pos7],[_pos4,_pos8],[_pos5,_pos6],[_pos6,_pos8],[_pos7,_pos8],[_pos7,_pos5]];
				};
			};
			_c = _c - 1;
		}
		else
		{
			_c = 0;
		};
	}
	else
	{
		_c = 0;
	};
};