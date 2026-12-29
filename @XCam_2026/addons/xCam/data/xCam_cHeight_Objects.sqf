//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_bpos","_cpos","_i","_group","_obj","_data","_s","_dist","_dir","_valA"];

_bpos = [];_cpos = [];_i = 0;_obj = objNull;_s = 0;_data = [];_dist = 0;_dir = 0;_valA = 0;

while{((xCam_Key_Para select 1) == 1)} do
{
	_valA = (xCam_Global_Change select 1);
	{
		if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
		{
			_data = call compile (_x getvariable "xCamObjData");
			if((call compile (_x getvariable "xCamAslVal")) == -100) then
			{
				_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(((call compile (_data select 0)) select 2) + _valA)];
				_x setVariable ["xCamPosData",_bpos call KK_fPositionToString,false];
				_x setposATL _bpos;_x setdir (_data select 1);
			}
			else
			{
				_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)];
				_x setVariable ["xCamPosData",_bpos call KK_fPositionToString,false];
				_x setposASL [(_bpos select 0),(_bpos select 1),((call compile (_x getvariable "xCamAslVal")) + _valA)];_x setdir (_data select 1);
			};
		};
	}	foreach xCam_Selected_Objects;
	sleep 0.01
};
if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then
{
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, " Please wait ..."];ctrlSetText[1504, format[" Saving %1 objects",(count xCam_Selected_Objects)]];
	{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
};
{
	_data = call compile (_x getvariable "xCamObjData");
	_data set[0,(call compile (_x getvariable "xCamPosData")) call KK_fPositionToString];
	if(!((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVariable ["xCamAslVal",format["%1",((call compile (_x getvariable "xCamAslVal")) + _valA)],false]};
	_x setVariable ["xCamObjData",format["%1",_data],false];
}	foreach xCam_Selected_Objects;

if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then {{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030]};
xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
xCam_Global_Change = [0,0,0,0,0];