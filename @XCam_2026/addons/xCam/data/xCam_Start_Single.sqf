//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
 
private ["_obj","_data"];

_obj = _this select 0;_data = [];

xCam_Selected_Objects = [_obj];xCam_Ref_Obj = _obj;
[xCam_Ref_Obj] spawn xCam_fPrepareSelection;