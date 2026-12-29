//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_apos","_bpos","_cpos","_i","_group","_obj","_data","_s","_dist","_dir","_axisM"];

_apos = [];_bpos = [];_cpos = [];_i = 0;_obj = objNull;_s = 0;_data = [];_dist = 0;_dir = 0;_axisM = 0;
xCam_Global_Change = [0,0,0,0,0];

if((!(xCam_Loading)) && (xCam_Object_Refresh)) then
{
	xCam_Loading = true;
	if((_this select 2) == 1) then
	{
		if(count xCam_Axis_Move > 0) then
		{
			if((xCam_Key_Para select 0) == 1) then
			{
				while{(count xCam_Axis_Move > 0)} do
				{
					if((xCam_Mouse_Para select 4) == 1) then
					{
						if((xCam_Axis_Move select 0) > 0) then {_dist = (((xCam_Global_Change select 3) / 300) * (xCam_Cam distance xCam_Logic))};
						if((xCam_Axis_Move select 1) > 0) then {_dist = (((xCam_Global_Change select 4) / 300) * (xCam_Cam distance xCam_Logic))};
						{
							if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
							{
								_data = call compile (_x getvariable "xCamObjData");
								if((xCam_Axis_Move select 0) > 0) then
								{
									_cpos = [((call compile (_data select 0)) select 0) + (Sin ((direction _x) + 90) * _dist),((call compile (_data select 0)) select 1) + (Cos ((direction _x) + 90) * _dist),((call compile (_data select 0)) select 2)] call KK_fPositionToString;
								}
								else
								{
									_cpos = [((call compile (_data select 0)) select 0) + (Sin (direction _x) * _dist),((call compile (_data select 0)) select 1) + (Cos (direction _x) * _dist),((call compile (_data select 0)) select 2)] call KK_fPositionToString;
								};
								if((call compile (_x getvariable "xCamAslVal")) == -100) then
								{
									_x setPosATL [((call compile _cpos) select 0),((call compile _cpos) select 1),((call compile (_data select 0)) select 2)];
								}
								else
								{
									_x setPosASL [((call compile _cpos) select 0),((call compile _cpos) select 1),(call compile (_x getvariable "xCamAslVal"))];
								};
								_x setdir (_data select 1);
								if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
							};
						}	foreach xCam_Selected_Objects;
					};
					sleep 0.01;
				};
			}
			else
			{
				while{((xCam_Mouse_Para select 4) == 1)} do
				{
					if(count xCam_Axis_Move > 0) then
					{
						_dir = (direction xCam_Ref_Obj);
						if((xCam_Axis_Move select 0) > 0) then {_axisM = 0} else {_axisM = 1};
						if((xCam_Axis_Move select 0) > 0) then {_dist = (((xCam_Global_Change select 3) / 300) * (xCam_Cam distance xCam_Logic))};
						if((xCam_Axis_Move select 1) > 0) then {_dist = (((xCam_Global_Change select 4) / 300) * (xCam_Cam distance xCam_Logic))};
						{
							if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
							{
								_data = call compile (_x getvariable "xCamObjData");
								if(_axisM == 0) then
								{
									_cpos = [((call compile (_data select 0)) select 0) + (Sin (_dir + 90) * _dist),((call compile (_data select 0)) select 1) + (Cos (_dir + 90) * _dist),((call compile (_data select 0)) select 2)] call KK_fPositionToString;
								}
								else
								{
									_cpos = [((call compile (_data select 0)) select 0) + (Sin _dir * _dist),((call compile (_data select 0)) select 1) + (Cos _dir * _dist),((call compile (_data select 0)) select 2)] call KK_fPositionToString;
								};
								if((call compile (_x getvariable "xCamAslVal")) == -100) then
								{
									_x setPosATL [((call compile _cpos) select 0),((call compile _cpos) select 1),((call compile (_data select 0)) select 2)];
								}
								else
								{
									_x setPosASL [((call compile _cpos) select 0),((call compile _cpos) select 1),(call compile (_x getvariable "xCamAslVal"))];
								};
								_x setdir (_data select 1);
								if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
							};
						}	foreach xCam_Selected_Objects;
					};
					sleep 0.01;
				};
			};
			ctrlshow [2750, true];ctrlenable [2750, true];
			if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then
			{
				{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				ctrlSetText[2027, " Please wait ..."];ctrlSetText[1504, format[" Saving %1 objects",(count xCam_Selected_Objects)]];
				{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
			};
			{
				_data = call compile (_x getvariable "xCamObjData");
				_data set[0,[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString];
				_x setVariable ["xCamObjData",format["%1",_data],false];
			}	foreach xCam_Selected_Objects;
		}
		else
		{
			_apos = [(_this select 0),(_this select 1),0] call KK_fPositionToString;
			while{((xCam_Mouse_Para select 4) == 1)} do
			{
				_cpos = [(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),0] call KK_fPositionToString;
				{
					if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
					{
						_data = call compile (_x getvariable "xCamObjData");
						_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];
						}
						else
						{
							_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];
						};
						_x setdir (_data select 1);
						if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
					};
				}	foreach xCam_Selected_Objects;
				sleep 0.01;
			};
			ctrlshow [2750, true];ctrlenable [2750, true];
			if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then
			{
				{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				ctrlSetText[2027, " Please wait ..."];ctrlSetText[1504, format[" Saving %1 objects",(count xCam_Selected_Objects)]];
				{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
			};
			_cpos = [(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1),0] call KK_fPositionToString;
			{
				_data = call compile (_x getvariable "xCamObjData");
				_bpos = [((call compile (_data select 0)) select 0) - ((call compile _apos) select 0),((call compile (_data select 0)) select 1) - ((call compile _apos) select 1),((call compile (_data select 0)) select 2)];
				if((call compile (_x getvariable "xCamAslVal")) == -100) then
				{
					_x setposATL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)];_x setdir (_data select 1);
				}
				else
				{
					_x setposASL [((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
				};
				if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
				_data set[0,[((call compile _cpos) select 0) + (_bpos select 0),((call compile _cpos) select 1) + (_bpos select 1),((call compile (_data select 0)) select 2)] call KK_fPositionToString];
				_x setVariable ["xCamObjData",format["%1",_data],false];
			}	foreach xCam_Selected_Objects;
		};
		xCam_Axis_Value = [0,0];xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];xCam_Mouse_Para set [9,0];
	}
	else
	{
		if((!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object in xCam_Selected_Objects)) && (!((xCam_Selected_Objects select 0) == xCam_Nearest_Object)))  then
		{
			if(count xCam_BB_Values > 0) then
			{
				if((xCam_BB_Values select 3) > 0) then
				{
					if((xCam_BB_Values select 3) == 1) then
					{
						_apos = [(getPosATL xCam_Nearest_Object select 0) + (Sin ((direction xCam_Nearest_Object) + 90) * (xCam_BB_Values select 4)),(getPosATL xCam_Nearest_Object select 1) + (Cos ((direction xCam_Nearest_Object) + 90) * (xCam_BB_Values select 4)),0] call KK_fPositionToString;
					}
					else
					{
						_apos = [(getPosATL xCam_Nearest_Object select 0) + (Sin ((direction xCam_Nearest_Object) + 180) * (xCam_BB_Values select 4)),(getPosATL xCam_Nearest_Object select 1) + (Cos ((direction xCam_Nearest_Object) + 180) * (xCam_BB_Values select 4)),0] call KK_fPositionToString;
					};
				}
				else
				{
					_apos = [((xCam_Nearest_Object modelToWorldVisual [0,0,0]) select 0),((xCam_Nearest_Object modelToWorldVisual [0,0,0]) select 1),0] call KK_fPositionToString;
				};
			};
		}
		else
		{
			if(count xCam_BB_Values > 0) then
			{
				if((xCam_BB_Values select 3) > 0) then
				{
					if((xCam_BB_Values select 3) == 1) then
					{
						_apos = [(getPosATL xCam_Ref_Obj select 0) + (Sin ((direction xCam_Ref_Obj) + 90) * (xCam_BB_Values select 4)),(getPosATL xCam_Ref_Obj select 1) + (Cos ((direction xCam_Ref_Obj) + 90) * (xCam_BB_Values select 4)),0] call KK_fPositionToString;
					}
					else
					{
						_apos = [(getPosATL xCam_Ref_Obj select 0) + (Sin ((direction xCam_Ref_Obj) + 180) * (xCam_BB_Values select 4)),(getPosATL xCam_Ref_Obj select 1) + (Cos ((direction xCam_Ref_Obj) + 180) * (xCam_BB_Values select 4)),0] call KK_fPositionToString;
					};
				}
				else
				{
					_apos = [((xCam_Ref_Obj modelToWorldVisual [0,0,0]) select 0),((xCam_Ref_Obj modelToWorldVisual [0,0,0]) select 1),0] call KK_fPositionToString;
				};
			};
		};
		while{(((xCam_Key_Para select 0) == 1) && (xCam_Press_U == 0))} do
		{
			{
				if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					_data = call compile (_x getvariable "xCamObjData");
					_dist = [[((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile (_data select 0)) select 2)]] call BIS_fnc_distance2D;
					_dir = ((((call compile (_data select 0)) select 0) - ((call compile _apos) select 0)) atan2 (((call compile (_data select 0)) select 1) - ((call compile _apos) select 1)));
					_bpos = [((call compile _apos) select 0) + (Sin (_dir + (xCam_Global_Change select 0)) * _dist),((call compile _apos) select 1) + (Cos (_dir + (xCam_Global_Change select 0)) * _dist),((call compile (_data select 0)) select 2)];
					if((call compile (_x getvariable "xCamAslVal")) == -100) then
					{
						_x setposATL _bpos;_x setdir ((_data select 1) + (xCam_Global_Change select 0));
					}
					else
					{
						_x setposASL [(_bpos select 0),(_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir ((_data select 1) + (xCam_Global_Change select 0));
					};
					if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
				};
			}	foreach xCam_Selected_Objects;
			sleep 0.01;
		};
		ctrlshow [2750, true];ctrlenable [2750, true];
		if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then
		{
			{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			ctrlSetText[2027, " Please wait ..."];ctrlSetText[1504, format[" Saving %1 objects",(count xCam_Selected_Objects)]];
			{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
		};
		_cpos = _apos;
		{
			_data = call compile (_x getvariable "xCamObjData");
			_dist = [[((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile (_data select 0)) select 2)]] call BIS_fnc_distance2D;
			_dir = ((((call compile (_data select 0)) select 0) - ((call compile _cpos) select 0)) atan2 (((call compile (_data select 0)) select 1) - ((call compile _cpos) select 1)));
			_bpos = [((call compile _cpos) select 0) + (Sin (_dir + (xCam_Global_Change select 0)) * _dist),((call compile _cpos) select 1) + (Cos (_dir + (xCam_Global_Change select 0)) * _dist),((call compile (_data select 0)) select 2)];
			if((call compile (_x getvariable "xCamAslVal")) == -100) then
			{
				_x setposATL _bpos;_x setdir ((_data select 1) + (xCam_Global_Change select 0));
			}
			else
			{
				_x setposASL [(_bpos select 0),(_bpos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir ((_data select 1) + (xCam_Global_Change select 0));
			};
			if((call compile (_x getvariable "xCamSlopeVal")) == 0) then {_x setVectorUp [0,0,1]} else {_x setVectorUp (surfacenormal (getPosATL _x))};
			_data set[0,_bpos call KK_fPositionToString];_data set[1,((_data select 1) + (xCam_Global_Change select 0))];
			_x setVariable ["xCamObjData",format["%1",_data],false];
		}	foreach xCam_Selected_Objects;
	};
	xCam_Loading = false;
};
xCam_Global_Change = [0,0,0,0,0];
if(xCam_Press_U == 1) then {xCam_Press_U = 2};
if(count xCam_Selected_Objects > (xCam_Edit_Values select 16)) then {{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030]};
xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);