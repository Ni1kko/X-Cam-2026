//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_obj","_index","_temp","_isA","_cData"];

_obj = _this select 0;_i = 1;_index = 0;_temp = objNull;_isA = false;

while{_i < (lbsize 2007)} do
{
	_temp = (xCam_Veh_Array select (_i - 1));
	if((!(isNull _temp)) && (!(isNil "_temp"))) then
	{
		if(_temp == _obj) then
		{
			if(count _this > 1) then {xCam_Old_Pos = true};
			lbSetCurSel [2007, _i];
			_i = (lbsize 2007);_isA = true;
			if((lbsize 2006) == 1) then {lbclear 2006};
		};
	};
	_i = _i + 1;
};
if(!(_isA)) then
{
	xCam_Key_Para set[4,(direction _obj)];xCam_Basis_Dir = (xCam_Key_Para select 4);
	if((lbCurSel 2005) > 0) then
	{
		lbSetCurSel [2005, 0];
		sleep 0.1;
	};
	if((lbCurSel 2007) > 0) then
	{
		lbSetCurSel [2007, 0];
		sleep 0.1;
	};
	lbclear 2006;
	_index = lbAdd [2006, format["%1",_obj]];
	lbSetData [2006, _index, _obj];
	lbsetcolor[2006, _index, ((cXam_Color_Array select 7) select 0)];
	lbSetCurSel [2006, 0];
	xCam_Unit_Selected = _obj;
};