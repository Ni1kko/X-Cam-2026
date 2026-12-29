//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_sObj","_nObj","_obj","_objData","_c","_proj","_obj","_model","_pic","_data","_type","_asl"];

_sObj = _this select 0;_nObj = _this select 1;_obj = objNull;_objData = [];_c = 0;_proj = "";_model = "";_pic = "";_data = [];_type = "";
_asl = (call compile (_nObj getvariable "xCamAslVal"));

if(count xCam_Object_Basics == 3) then
{
	_type = (xCam_Object_Basics select 0);_pic = (xCam_Object_Basics select 1);_model = (xCam_Object_Basics select 2);

	if(!(format["%1",(_nObj getvariable "xCamObjData")] in ["<null>","any"])) then
	{
		_data = call compile (_nObj getvariable "xCamObjData");
		_proj = (call compile (_data select 2));
		_c = (_proj find _nObj);
		_obj = createVehicle [_type,(call compile (_data select 0)), [], 0, "NONE"];
		if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
		_obj setVariable ["xCamObjData",(_nObj getvariable "xCamObjData"),false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamProName",(_nObj getvariable "xCamProName"),false];
		_obj setVariable ["xCamOldData",(_nObj getvariable "xCamOldData"),false];_obj setVariable ["xCamPicData",_pic,false];_obj setVariable ["xCamModData",_model,false];
		_obj setVariable ["xCamFirstData",(_nObj getvariable "xCamFirstData")];_obj setVariable ["xCamFirstType",(_nObj getvariable "xCamFirstType")];
		_obj setVariable ["xCamScaleVal",(_nObj getvariable "xCamScaleVal"),false];_obj setVariable ["xCamAslVal",(_nObj getvariable "xCamAslVal"),false];
		_obj setVariable ["xCamPitchVal",(_nObj getvariable "xCamPitchVal"),false];_obj setVariable ["xCamSimMode",(_nObj getvariable "xCamSimMode"),false];
		_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_nObj getvariable "xCamScaleVal")),(call compile (_nObj getvariable "xCamAslVal")),(call compile (_nObj getvariable "xCamPitchVal"))]],false];
		_obj setVariable ["xCamOldValue",format["%1",[(call compile (_nObj getvariable "xCamScaleVal")),(call compile (_nObj getvariable "xCamAslVal")),(call compile (_nObj getvariable "xCamPitchVal"))]],false];
		if(!(format["%1",(_nObj getvariable "xCamPreId")] in ["<null>","any"])) then {_obj setVariable ["xCamPreId",(_nObj getvariable "xCamPreId"),false]};
		call compile format["%1 set[%2, _obj]",(_data select 2),_c];
		sleep 0.01;
		deletevehicle _nObj;
		sleep 0.01;
		_obj setdir (_data select 1);
		if(_asl == -100) then
		{
			_obj setposATL (call compile (_data select 0));
		}
		else
		{
			_obj setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),_asl];
		};
	};
};
				
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	