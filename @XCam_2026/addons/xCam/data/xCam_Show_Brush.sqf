//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_mode","_type","_pos","_dist","_curLB","_array","_i","_posD","_d","_action"];

_mode = _this select 0;_type = _this select 1;_dist = 0;_pos = [0,0,0];_curLB = 0;_action = 1;_i = 0;_dir = 0;_d = 0;_posD = [];

{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];{_x hideObject false} foreach xCam_Brush_Arrows;
ctrlshow [2750, true];ctrlenable [2750, true];xCam_Brush_Typ = (_mode + 1);xCam_PreSelected_Objects = [];lbSetCurSel [2107, 0];

while {(_i < 36)} do
{
	_posD = [(xCam_World_Pos select 0) + (Sin (_dir) * (xCam_Brush_Data select 0)),(xCam_World_Pos select 1) + (Cos (_dir) * (xCam_Brush_Data select 0)),(xCam_Brush_Data select 1)];
	(xCam_Brush_Arrows select _i) setposATL _posD;(xCam_Brush_Arrows select _i) setdir (_dir + 180);
	_dir = _dir + 10;_i = _i + 1;
};

while{xCam_Brush_Typ > 0} do
{
	sleep 0.01;
	xCam_Brush_Array = [];
	_array = nearestObjects [[(xCam_World_Pos select 0),(xCam_World_Pos select 1),(xCam_Brush_Data select 1)], [], (xCam_Brush_Data select 0)];
	if(count _array > 0) then
	{
		{
			if((!(isPlayer _x)) && (!(_x in xCam_Brush_Arrows))
			&& if(count _type == 0) then {((format["%1",typeof _x]) != "")} else {((format["%1",typeof _x]) in _type)}  && (!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"]))
			&& (!((format["%1",typeof _x]) in xCam_Bad_Objects))) then
			{
				xCam_Brush_Array pushback _x;
				if((xCam_Edit_Values select 10) == 0) then {if(_mode == 1) then {if(!(_x in xCam_PreSelected_Objects)) then {[_x,(xCam_Edit_Values select 6),0.3,[1,0,0,1]] spawn xCam_fShowBrushSel}} else {if(!(_x in xCam_PreSelected_Objects)) then {[_x,(xCam_Edit_Values select 6),0.3] spawn xCam_fShowBrushSel}}};
			};
		} 	foreach _array;
	};
	if((xCam_Mouse_Para select 4) == 1) then
	{
		if((xCam_Key_Para select 5) == 1) then
		{
			if(xCam_Brush_Typ == 1) then
			{
				{
					if(_x in xCam_PreSelected_Objects) then
					{
						xCam_PreSelected_Objects = xCam_PreSelected_Objects - [_x];
					};
				} 	foreach xCam_Brush_Array;
			};
		}
		else
		{
			{
				if(!(_x in xCam_PreSelected_Objects)) then
				{
					xCam_PreSelected_Objects pushback _x;
					if((xCam_Edit_Values select 10) == 0) then {[_x,(xCam_Edit_Values select 6),0.3] spawn xCam_fShowBrushSel};
					if(_mode == 1) then
					{
						_x setposATL [100,100,-100];_x setVariable ["xCamDeleted","1",false];
					};
				};
			} 	foreach xCam_Brush_Array;
		};
	};
	if((xCam_Edit_Values select 10) == 0) then {{if(_mode != 1) then {[_x,(xCam_Edit_Values select 6),0.3,[0,0.2,1,1]] spawn xCam_fShowBrushSel}} foreach xCam_PreSelected_Objects};
	_i = 0;_dir = 0;
	while {(_dir < 360)} do
	{
		_posD = [(xCam_World_Pos select 0) + (Sin (_dir) * (xCam_Brush_Data select 0)),(xCam_World_Pos select 1) + (Cos (_dir) * (xCam_Brush_Data select 0)),(xCam_Brush_Data select 1)];
		(xCam_Brush_Arrows select _i) setposATL _posD;(xCam_Brush_Arrows select _i) setdir (_dir + 180);
		_dir = _dir + 10;_i = _i + 1;
	};
};

{_x hideObject true} foreach xCam_Brush_Arrows;
ctrlshow [2750, false];ctrlenable [2750, false];
xCam_Brush_Array = [];xCam_Brush_Filter = [];
if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};