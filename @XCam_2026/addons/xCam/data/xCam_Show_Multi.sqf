//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_type","_pos1","_pos2","_dist","_curLB","_array","_i","_obj","_posD","_d","_action","_data","_rad","_rot","_model","_pic","_ix","_isOK","_isPos","_mDir","_cdata","_r","_po","_val"];

_type = _this select 0;_dist = 0;_pos1 = [];_pos2 = [];_curLB = 0;_action = true;_i = 0;_dir = 0;_d = 0;_posD = [];_obj = objNull;
_data = [];_rad = 0;_rot = 0;_model = "";_pic = "";_array = [];_ix = 0;_isOK = 0;_mDir = 180;_cdata = [];_r = 0;_po = [];_val = 0;_isPos = false;

{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];{_x hideObject false} foreach xCam_Brush_Arrows;
ctrlshow [2750, true];ctrlenable [2750, true];xCam_PreSelected_Objects = [];lbSetCurSel [2107, 0];xCam_Brush_Objects = [];

while {(_i < 36)} do
{
	_posD = [(xCam_World_Pos select 0) + (Sin (_dir) * (xCam_Brush_Data select 0)),(xCam_World_Pos select 1) + (Cos (_dir) * (xCam_Brush_Data select 0)),0];
	(xCam_Brush_Arrows select _i) setposATL _posD;(xCam_Brush_Arrows select _i) setdir (_dir + 180);
	_dir = _dir + 10;_i = _i + 1;
};

while{_action} do
{
	while{xCam_Brush_Typ == 3} do
	{
		sleep 0.01;
		if((xCam_Mouse_Para select 4) == 1) then
		{
			if((xCam_Key_Para select 5) == 1) then
			{
				_array = nearestObjects [[(xCam_World_Pos select 0),(xCam_World_Pos select 1),0], [], (xCam_Brush_Data select 0)];
				{
					if(_x in xCam_Brush_Objects) then
					{
						_ix = (xCam_Brush_Objects find _x);
						if(_ix >= 0) then {xCam_Brush_Objects set [_ix,0]};
						deletevehicle _x;
					};
				} 	foreach _array;
				xCam_Brush_Objects = xCam_Brush_Objects - [0];
			}
			else
			{
				_rad =  random (xCam_Brush_Data select 0);_rot = random 360;
				_pos1 = [(xCam_World_Pos select 0),(xCam_World_Pos select 1),0];_isOK = 0;
				_pos2 = [(_pos1 select 0) + (Sin _rot * _rad),(_pos1 select 1) + (Cos _rot * _rad),0];
				
				if((xCam_Brush_Data select 2) > 0) then
				{
					_array = nearestObjects [_pos2, [], ((xCam_Brush_Data select 2) * 1.5)];
					{
						if(_x in xCam_Brush_Objects) then
						{
							if([_x,_pos2] call BIS_fnc_distance2D < (xCam_Brush_Data select 2)) then {_isOk = _isOk + 1};
						};
					} 	foreach _array;
				};
				if(_isOK == 0) then
				{
					_isPos = _pos2 call xCam_fVerifyPos;
					if(_isPos) then
					{
						if([xCam_Multi_Type,0] call xCam_fFindMulti) then
						{
							_data = (call compile (lbData[4005, lbCurSel 4005]));
							_obj = createVehicle [xCam_Multi_Type,[0,0,0], [], 0, "NONE"];
							if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
							_model = (_data select 2);_pic = (_data select 1);
						}
						else
						{
							_data = xCam_Multi_Objects select (random ((count xCam_Multi_Objects) - 1));
							_model = (_data select 2);_pic = (_data select 1);
							_obj = createVehicle [(_data select 0),[0,0,0], [], 0, "NONE"];
							if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
						};
						
						_obj setposATL _pos2;
						xCam_Temp_Created = _obj;xCam_Key_Para set[4, xCam_Basis_Dir];
						
						if((xCam_Brush_Values select 0) in [45,90,180]) then
						{
							switch (xCam_Brush_Values select 0) do
							{
								case 180:	{_po = [0,180];_val = (_po select (random ((count _po) - 1)))};
								case 90:	{_po = [0,90,180,270];_val = (_po select (random ((count _po) - 1)))};
								case 45:	{_po = [0,45,90,135,180,225,270,315];_val = (_po select (random ((count _po) - 1)))};
								default	{};
							};
							_dir = ((xCam_Key_Para select 4) + _val);
						}
						else
						{
							_dir = (((xCam_Key_Para select 4) - (xCam_Brush_Values select 0)) + (random (2 * (xCam_Brush_Values select 0))));
						};
						
						_obj setdir _dir;
						_obj setVariable ["xCamModData",_model,false];_obj setVariable ["xCamPicData",_pic,false];
						
						if((xCam_Brush_Values select 3) == 0) then
						{	
							_obj setVariable ["xCamPitchVal","[0,0,0]",false];
						}
						else
						{
							_r = [((-(xCam_Brush_Values select 3)) + (random ((xCam_Brush_Values select 3) * 2))),((-(xCam_Brush_Values select 3)) + (random ((xCam_Brush_Values select 3) * 2))),0];
							_obj setVariable ["xCamPitchVal",format["%1",_r],false];
						};
						
						if((xCam_Brush_Values select 2) == 0) then
						{
							_obj setVariable ["xCamScaleVal","1",false];_obj setVariable ["xCamSlopeVal","0",false];
						}
						else
						{
							switch (xCam_Brush_Values select 4) do
							{
								case -1:	{_obj setVariable ["xCamScaleVal",format["%1",(1 - (random (xCam_Brush_Values select 2)))],false]};
								case 0:		{_obj setVariable ["xCamScaleVal",format["%1",((1 - (xCam_Brush_Values select 2)) + (random ((xCam_Brush_Values select 2) * 2)))],false]};
								case 1:		{_obj setVariable ["xCamScaleVal",format["%1",(1 + (random (xCam_Brush_Values select 2)))],false]};
								default		{};
							};
						};
						if(xCam_Asl_Mode == 0) then {_obj setVariable ["xCamAslVal","-100",false]} else {_obj setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false]};
						if(xCam_Slo) then {_obj setVariable ["xCamSlopeVal","1",false]} else {_obj setVariable ["xCamSlopeVal","0",false]};
						_obj setVariable ["xCamSimMode","1",false];
						xCam_Brush_Objects pushback _obj;
					};
				};
			};
		};
		_i = 0;_dir = 0;
		if((xCam_Key_Para select 5) == 1) then {_mDir = 0} else {_mDir = 180};
		while {(_dir < 360)} do
		{
			_posD = [(xCam_World_Pos select 0) + (Sin (_dir) * (xCam_Brush_Data select 0)),(xCam_World_Pos select 1) + (Cos (_dir) * (xCam_Brush_Data select 0)),0];
			(xCam_Brush_Arrows select _i) setposATL _posD;(xCam_Brush_Arrows select _i) setdir (_dir + 180);
			_dir = _dir + 10;_i = _i + 1;
		};
	};
	if(xCam_Brush_Typ == 0) then
	{
		if(count xCam_Brush_Objects > 0) then
		{
			xCam_Button_Action = 0;
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
			{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			ctrlSetText[2027, " Delete all multi brush objects ?"];
			ctrlSetText[1504, "Press [Ok] to confirm"];
			ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);

			waituntil{(xCam_Button_Action > 0)};

			if(xCam_Button_Action == 1) then
			{
				xCam_Button_Action = 0;xCam_Brush_Typ = 3;
				ctrlshow [2750, false];ctrlenable [2750, false];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			}
			else
			{
				{deletevehicle _x} foreach xCam_Brush_Objects;
				sleep 0.1;
				ctrlshow [2750, false];ctrlenable [2750, false];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				{_x hideObject true} foreach xCam_Brush_Arrows;
				xCam_Brush_Filter = [];xCam_Button_Action = 0;xCam_Brush_Typ = 0;_action = false;
				if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
			};
		}
		else
		{
			ctrlshow [2750, false];ctrlenable [2750, false];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			{_x hideObject true} foreach xCam_Brush_Arrows;
			xCam_Brush_Filter = [];xCam_Button_Action = 0;xCam_Brush_Typ = 0;_action = false;
			if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		};
	}
	else
	{
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		ctrlSetText[2027, " Saving multi brush objects ..."];
		ctrlSetText[1504, ""];xCam_Button_Action = 0;_action = false;
		{ctrlenable [_x, false]}foreach [1502,1503];
		_ix = [0] call xCam_fGetNextGroup;
		
		{
			_pic = (_x getvariable "xCamPicData");_model = (_x getvariable "xCamModData");
			call compile format["%1 pushback _x",xCam_Cur_Obj_Group];
			_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),xCam_Cur_Obj_Group];
			_x setVariable ["xCamObjData",format["%1",_cdata],false];_x setVariable ["xCamCreated","1",false];
			_x setVariable ["xCamFirstData",format["%1",_cdata],false];_x setVariable ["xCamProName",xCam_Cur_Pro_Name,false];
			_x setVariable ["xCamOldData",format["%1",_cdata],false];_x setVariable ["xCamFirstType",format["%1",(typeof _x)],false];_x setVariable ["xCamPreId",format["%1",_ix],false];
			_x setVariable ["xCamFirstValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
			_x setVariable ["xCamOldValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
			if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
			_index = lbAdd [2107, (typeof _x)];lbSetData [2107, _index, (typeof _x)];
			lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
			lbSetPicture [2107, _index, _pic];
			lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _x),(_x getvariable "xCamScaleVal"),(_x getvariable "xCamPitchVal"),(_x getvariable "xCamAslVal")]];
			ctrlSetText[1504, str(_x)];ctrlSetText[2027, format[" Saving multi brush objects ... %1",(_d + 1)]];
			_d = _d + 1;
		}	foreach xCam_Brush_Objects;
		
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		{_x hideObject true} foreach xCam_Brush_Arrows;
		xCam_Brush_Filter = [];xCam_Button_Action = 0;xCam_Brush_Typ = 0;_action = false;
		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
	};
};
xCam_Brush_Objects = [];