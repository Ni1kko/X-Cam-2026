//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_mouseX","_mouseY","_pos","_xM","_valX","_Xval","_svX","_yM","_valY","_svY","_factD","_factH","_valZ","_svZ","_xyC"];

_mouseX = _this select 0;_mouseY = _this select 1;
_pos = screenToWorld [_mouseX,_mouseY];_pos set[2,0];
_xM = 0;_valX = 0;_Xval = 1;_svX = 0;_yM = 0;_valY = 0;_svY = 0;_factD = 0;_factH = 0;_valZ = 0;_svZ = 0;_xyC = 0;

if((((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 1) == 0)) || (xCam_Unit_Selected == xCam_Logic)) then
{
	xCam_World_Pos = _pos;xCam_Vector_Pos = _pos;xCam_Screen_Pos = [_mouseX,_mouseY];xCam_Terrain_Pos setposATL _pos;
};

if(xCam_Selection_mode == 0) then
{
	if(_mouseX < (xCam_Mouse_Para select 5)) then
	{
		if(((xCam_Mouse_Para select 5) - _mouseX) > 0.0001) then
		{
			_xM = ((xCam_Mouse_Para select 5) - _mouseX);_valX = (((xCam_Mouse_Para select 5) - _mouseX) * _Xval);_svX = 1;
		};
	}
	else
	{
		if((_mouseX - (xCam_Mouse_Para select 5)) > 0.0001) then
		{
			_xM = (_mouseX - (xCam_Mouse_Para select 5));_valX = ((_mouseX - (xCam_Mouse_Para select 5)) * _Xval);_svX = 2;
		};
	};
	if(_mouseY < (xCam_Mouse_Para select 6)) then
	{
		if(((xCam_Mouse_Para select 6) - _mouseY) > 0.0001) then
		{
			_yM = ((xCam_Mouse_Para select 6) - _mouseY);_valY = (((xCam_Mouse_Para select 6) - _mouseY) * _Xval);_svY = 1;
		};
	}
	else
	{
		if((_mouseY - (xCam_Mouse_Para select 6)) > 0.0001) then
		{
			_yM = (_mouseY - (xCam_Mouse_Para select 6));_valY = ((_mouseY - (xCam_Mouse_Para select 6)) * _Xval);_svY = 2;
		};
	};
	
	if((_valX > 0) || (_valY > 0)) then
	{
		if(!(isNull xCam_Multi_Temp)) then {deletevehicle xCam_Multi_Temp;xCam_Multi_Temp = objNull};
		xCam_Mouse_Para set [5,_mouseX];xCam_Mouse_Para set [6,_mouseY];
		switch (format["%1%2",_svX,_svY]) do
		{
			case "10":	{_valZ = _valX;_svZ = 90+_xyC};
			case "20":	{_valZ = _valX;_svZ = 270+_xyC};
			case "01":	{_valZ = _valY;_svZ = 180+_xyC};
			case "02":	{_valZ = _valY;_svZ = 0+_xyC};
			case "11":	{if(((_xM - _yM) < 0.003) && ((_xM - _yM) > -0.003)) then {_valZ = ((_valX + _valY) / 2);_svZ = 135+_xyC} else {if(_valX > _valY) then {_valZ = _valX;_svZ = 90+_xyC} else {_valZ = _valY;_svZ = 180+_xyC}}};
			case "21":	{if(((_xM - _yM) < 0.003) && ((_xM - _yM) > -0.003)) then {_valZ = ((_valX + _valY) / 2);_svZ = 225+_xyC} else {if(_valX > _valY) then {_valZ = _valX;_svZ = 270+_xyC} else {_valZ = _valY;_svZ = 180+_xyC}}};
			case "12":	{if(((_xM - _yM) < 0.003) && ((_xM - _yM) > -0.003)) then {_valZ = ((_valX + _valY) / 2);_svZ = 45+_xyC} else {if(_valX > _valY) then {_valZ = _valX;_svZ = 90+_xyC} else {_valZ = _valY;_svZ = 0+_xyC}}};
			case "22":	{if(((_xM - _yM) < 0.003) && ((_xM - _yM) > -0.003)) then {_valZ = ((_valX + _valY) / 2);_svZ = 315+_xyC} else {if(_valX > _valY) then {_valZ = _valX;_svZ = 270+_xyC} else {_valZ = _valY;_svZ = 0+_xyC}}};
			default		{};
		};
		if(((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 1) == 0)) then
		{
			if((xCam_Mouse_Para select 4) == 1) then
			{
				if(count xCam_Selected_Objects == 0) then
				{
					xCam_Mouse_Para set [7,_svZ];xCam_Mouse_Para set [8,(_valZ * (xCam_Cam_Para select 15))];
				} 
				else
				{
					xCam_Mouse_Para set [9,((_valZ / 2)* (xCam_Cam_Para select 15))];
				};
				if(count xCam_Axis_Move > 1) then
				{
					if((xCam_Axis_Move select 0) > 0) then
					{
						switch (_svZ) do
						{
							case 90:	{xCam_Global_Change set[3,((xCam_Global_Change select 3) + (_valZ * (xCam_Edit_Values select 3)))];xCam_Global_Change set[4,0]};
							case 270:	{xCam_Global_Change set[3,((xCam_Global_Change select 3) - (_valZ * (xCam_Edit_Values select 3)))];xCam_Global_Change set[4,0]};
						};
					}
					else
					{
						switch (_svZ) do
						{
							case 0:		{xCam_Global_Change set[4,((xCam_Global_Change select 4) - ((_valZ * (xCam_Edit_Values select 4)) * 50))];xCam_Global_Change set[3,0]};
							case 180:	{xCam_Global_Change set[4,((xCam_Global_Change select 4) + ((_valZ * (xCam_Edit_Values select 4)) * 50))];xCam_Global_Change set[3,0]};
						};
					};
				};
			};
		}
		else
		{
			switch (_svZ) do
			{
				case 90:	{
								if((xCam_Key_Para select 0) == 1) then
								{
									if(count xCam_Selected_Objects == 0) then
									{
										if((xCam_Mouse_Para select 4) == 1) then {xCam_Key_Para set[4,((xCam_Key_Para select 4) - (_valZ * (xCam_Edit_Values select 3)))];xCam_Basis_Dir = (xCam_Key_Para select 4)};
									}
									else
									{
										if(count xCam_Selected_Objects > 0) then
										{
											if((xCam_Mouse_Para select 4) == 1) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) + (_valZ * (xCam_Edit_Values select 3)))];xCam_Global_Change set[3,((xCam_Global_Change select 3) + (_valZ * (xCam_Edit_Values select 3)))]};
										}
										else
										{
											xCam_Global_Change set[0,((xCam_Global_Change select 0) + (_valZ * (xCam_Edit_Values select 3)))]
										};
									};
								};
							};
				case 270:	{
								if((xCam_Key_Para select 0) == 1) then
								{
									if(count xCam_Selected_Objects == 0) then
									{
										if((xCam_Mouse_Para select 4) == 1) then {xCam_Key_Para set[4,((xCam_Key_Para select 4) + (_valZ * (xCam_Edit_Values select 3)))];xCam_Basis_Dir = (xCam_Key_Para select 4)};
									}
									else
									{
										if(count xCam_Selected_Objects > 0) then
										{
											if((xCam_Mouse_Para select 4) == 1) then {xCam_Global_Change set[0,((xCam_Global_Change select 0) - (_valZ * (xCam_Edit_Values select 3)))];xCam_Global_Change set[3,((xCam_Global_Change select 3) - (_valZ * (xCam_Edit_Values select 3)))]};
										}
										else
										{
											xCam_Global_Change set[0,((xCam_Global_Change select 0) - (_valZ * (xCam_Edit_Values select 3)))];
										};
									};
								};
							};
				case 0:		{
								if((xCam_Key_Para select 1) == 1) then
								{
									if(count xCam_Selected_Objects == 0) then
									{
										if((xCam_Mouse_Para select 4) == 1) then 
										{
											if(xCam_Asl_Mode > 0) then 
											{
												if((xCam_Key_Para select 5) == 0) then {xCam_Asl_Value = xCam_Asl_Value - (_valZ * (xCam_Edit_Values select 4))} else {xCam_Asl_Value = xCam_Asl_Value - ((_valZ * (xCam_Edit_Values select 4)) * 50)};
											}
											else
											{
												if((xCam_Key_Para select 5) == 0) then {xCam_Key_Para set[3,((xCam_Key_Para select 3) - (_valZ * (xCam_Edit_Values select 4)))]} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) - ((_valZ * (xCam_Edit_Values select 4)) / 10))]};
											};
										};
									}
									else
									{
										if(count xCam_Selected_Objects > 0) then
										{
											if((xCam_Mouse_Para select 4) == 1) then
											{
												if((xCam_Key_Para select 5) == 0) then
												{
													xCam_Global_Change set[1,((xCam_Global_Change select 1) - (_valZ * (xCam_Edit_Values select 4)))];
												} 
												else
												{
													xCam_Global_Change set[1,((xCam_Global_Change select 1) - ((_valZ * (xCam_Edit_Values select 4)) / 10))];xCam_Global_Change set[4,((xCam_Global_Change select 4) - ((_valZ * (xCam_Edit_Values select 4)) * 50))];
												};
											};
										}
										else
										{
											if((xCam_Key_Para select 5) == 0) then {xCam_Global_Change set[1,((xCam_Global_Change select 1) - (_valZ * (xCam_Edit_Values select 4)))]} else {xCam_Global_Change set[1,((xCam_Global_Change select 1) - ((_valZ * (xCam_Edit_Values select 4)) / 10))]};
										};
									};
								}
								else
								{
									if(count xCam_Selected_Objects > 0) then
									{
										if((xCam_Mouse_Para select 4) == 1) then
										{
											xCam_Global_Change set[4,((xCam_Global_Change select 4) - ((_valZ * (xCam_Edit_Values select 4)) * 50))];
										};
									};
								};
							};
				case 180:	{
								if((xCam_Key_Para select 1) == 1) then
								{
									if(count xCam_Selected_Objects == 0) then
									{
										if((xCam_Mouse_Para select 4) == 1) then 
										{
											if(xCam_Asl_Mode > 0) then 
											{
												if((xCam_Key_Para select 5) == 0) then {xCam_Asl_Value = xCam_Asl_Value + (_valZ * (xCam_Edit_Values select 4))} else {xCam_Asl_Value = xCam_Asl_Value + ((_valZ * (xCam_Edit_Values select 4)) / 10)};
											}
											else 
											{
												if((xCam_Key_Para select 5) == 0) then {xCam_Key_Para set[3,((xCam_Key_Para select 3) + (_valZ * (xCam_Edit_Values select 4)))]} else {xCam_Key_Para set[3,((xCam_Key_Para select 3) + ((_valZ * (xCam_Edit_Values select 4)) / 10))]};
											};
										};
									}
									else
									{
										if(count xCam_Selected_Objects > 0) then
										{
											if((xCam_Mouse_Para select 4) == 1) then
											{
												if((xCam_Key_Para select 5) == 0) then
												{
													xCam_Global_Change set[1,((xCam_Global_Change select 1) + (_valZ * (xCam_Edit_Values select 4)))];
												} 
												else
												{
													xCam_Global_Change set[1,((xCam_Global_Change select 1) + ((_valZ * (xCam_Edit_Values select 4)) / 10))];xCam_Global_Change set[4,((xCam_Global_Change select 4) + ((_valZ * (xCam_Edit_Values select 4)) / 10))];
												}
											};
										}
										else
										{
											if((xCam_Key_Para select 5) == 0) then {xCam_Global_Change set[1,((xCam_Global_Change select 1) + (_valZ * (xCam_Edit_Values select 4)))]} else {xCam_Global_Change set[1,((xCam_Global_Change select 1) + ((_valZ * (xCam_Edit_Values select 4)) / 10))]};
										};
									};
								}
								else
								{
									if(count xCam_Selected_Objects > 0) then
									{
										if((xCam_Mouse_Para select 4) == 1) then
										{
											xCam_Global_Change set[4,((xCam_Global_Change select 4) + ((_valZ * (xCam_Edit_Values select 4)) * 50))];
										};
									};
								};
							};
				default		{};
			};
		};
	}
	else
	{
		xCam_Mouse_Para set [5,_mouseX];xCam_Mouse_Para set [6,_mouseY];
		xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];xCam_Mouse_Para set [9,0];
	};
}
else
{
	xCam_Mouse_Para set [5,_mouseX];xCam_Mouse_Para set [6,_mouseY];
	xCam_Mouse_Para set [7,0];xCam_Mouse_Para set [8,0];xCam_Mouse_Para set [9,0];
};