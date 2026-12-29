//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_obj","_pos1","_curPos2","_dist","_dur","_color","_isValid"];

_obj = _this select 0;_dur = _this select 2;_dist = _this select 1;_isValid = true;
_curPos2 = (getPosATL _obj select 2);_color = [1,1,0,1];

if(count _this == 4) then {_color = (_this select 3)};

Drop["\A3\data_f\cl_basic.p3d","","Billboard",1,_dur,(_obj) modelToWorld [0,0,(((boundingBoxReal _obj select 1) select 2) * 2)],[0,0,0],1,0.0907,0.0711,0,[_dist,_dist,_dist],[_color,_color,_color,_color],_color,0,0,"","",""];