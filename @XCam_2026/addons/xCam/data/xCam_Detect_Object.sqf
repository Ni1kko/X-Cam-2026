//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_mouseX","_mouseY","_pos1","_pos2","_pos3","_pos4","_fObj","_temp","_action","_vecPos","_vecDist","_asl1","_asl2","_asl3","_i","_dist","_abs","_ao","_obj","_objA"];

_action = true;_vecPos = [];_vecDist = 0;_asl1 = 0;_asl2 = 0;_i = 0;_fObj = objNull;_dist = 0;_abs = 0;_ao = objNull;_obj = objNull;_objA = [];
_pos1 = format["%1",xCam_Vector_Pos];_pos2 = format["%1",position player];
_pos3 = (getPosATL player);_pos4 = call compile _pos2;
_asl1 = ((ATLtoASL [(_pos3 select 0),(_pos3 select 1),0]) select 2);
_asl3 = ((ATLtoASL [(_pos4 select 0),(_pos4 select 1),0]) select 2);
_pos4 = [(_pos4 select 0),(_pos4 select 1),(_pos4 select 2) - (_asl1 - _asl3)];
xCam_Nearest_Object = objNull;

while{(dialog && (xCam_nMode == 3))} do
{
	sleep 0.05;
	if(((xCam_Mouse_Para select 0) == 0) && (!(xCam_Key_Move)) && (!(xCam_Loading)) && (xCam_Selection_mode == 0) && ((xCam_Mouse_Para select 4) == 0)) then
	{
		if((xCam_Brush_Typ == 0) && (xCam_All_UI_Visible)) then
		{
			_pos1 = format["%1",xCam_Vector_Pos];_pos2 = format["%1",position xCam_Cam];
			_pos3 = call compile _pos1;_pos4 = call compile _pos2;
			_asl1 = ((ATLtoASL [(_pos3 select 0),(_pos3 select 1),0]) select 2);
			_asl3 = ((ATLtoASL [(_pos4 select 0),(_pos4 select 1),0]) select 2);
			_pos4 = [(_pos4 select 0),(_pos4 select 1),(_pos4 select 2) - (_asl1 - _asl3)];
			_vecDist = (_pos4 distance _pos3);_dist = (_pos4 distance _pos3);_i = 1;
			if(_dist > 300) then {_dist = 300;_vecDist = 300};_temp = objNull;
			if(count xCam_Selected_Objects == 1) then {_ao = (xCam_Selected_Objects select 0)} else {_ao = objNull};
			if(!(ctrlVisible 1502)) then
			{
				for[{_i = 0},{_i < 300},{_i = _i + 0.5}] do
				{
					_asl2 = ((ATLtoASL [(_pos4 select 0) + (((_pos3 select 0) - (_pos4 select 0)) * (_i / _vecDist)),(_pos4 select 1) + (((_pos3 select 1) - (_pos4 select 1)) * (_i / _vecDist)),0]) select 2);
					_vecPos = 	[
									(_pos4 select 0) + (((_pos3 select 0) - (_pos4 select 0)) * (_i / _vecDist)),
									(_pos4 select 1) + (((_pos3 select 1) - (_pos4 select 1)) * (_i / _vecDist)),
									((_pos4 select 2) + (((_pos3 select 2) - (_pos4 select 2)) * (_i / _vecDist)) - (_asl2 - _asl1))
								];
					if(((_vecPos select 2) > -10) && ((_vecPos select 2) < 500)) then
					{
						_fObj = (nearestObjects [[(_vecPos select 0),(_vecPos select 1),(_vecPos select 2)], [], (xCam_Edit_Values select 9)]);
						if(count _fObj > 0) then
						{
							if((!((format["%1",typeof (_fObj select 0)]) in xCam_Bad_Objects)) && ((speed (_fObj select 0)) == 0)) then
							{
								if(!((_fObj select 0) isKindOf "AllVehicles")) then
								{
									if(!((_fObj select 0) == xCam_Unit_Selected)) then
									{
										if(!((_fObj select 0) == _ao)) then
										{
											if(!((_fObj select 0) == xCam_Nearest_Object)) then
											{
												if(([(_vecPos select 0),(_vecPos select 1),(_vecPos select 2)] distance (_fObj select 0)) < ([(_vecPos select 0),(_vecPos select 1),(_vecPos select 2)] distance xCam_Nearest_Object)) then
												{
													if(((xCam_Visual_Val select 4) select 3) == 1) then
													{
														_temp = (_fObj select 0);_abs = ((_fObj select 0) distance [(_vecPos select 0),(_vecPos select 1),(_vecPos select 2)]);_i = 300;
													}
													else
													{
														if(!(format["%1",((_fObj select 0) getvariable "xCamObjData")] in ["<null>","any"])) then
														{
															_temp = (_fObj select 0);_abs = ((_fObj select 0) distance [(_vecPos select 0),(_vecPos select 1),(_vecPos select 2)]);_i = 300;
														}
														else
														{
															_temp = xCam_Nearest_Object;_i = 300;
														};
													};
												}
												else
												{
													_temp = xCam_Nearest_Object;_i = 300;
												};
											}
											else
											{
												_temp = xCam_Nearest_Object;_i = 300;
											};
										}
										else
										{
											_temp = xCam_Nearest_Object;_i = 300;
										};
									}
									else
									{
										_temp = xCam_Unit_Selected;_i = 300;
									};
								};
							};
						};
					}
					else
					{
						_i = 300;
					};
				};
				if(isNull _temp) then
				{
					xCam_Nearest_Object = objNull;_dist = 0;
				}
				else
				{
					xCam_Nearest_Object = _temp;
				};
				{deletevehicle _x} foreach _objA;
				_objA = [];
			};
		}
		else
		{
			if(!(isNull xCam_Nearest_Object)) then {xCam_Nearest_Object = objNull};
		};
	};
};