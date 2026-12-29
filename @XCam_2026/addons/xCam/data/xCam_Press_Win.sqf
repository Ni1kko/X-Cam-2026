//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_cdata","_cdata","_i","_dir","_pos","_val","_po"];

_mode = _this select 0;_cdata = [];_cdata = [];_i = 0;_dir = 0;_pos = [];_val = 0;_po = [];

if(count xCam_Selected_Objects > 0) then
{
	switch (_mode) do
	{
		case 0:	{
					if((ctrlText 5026) == "") then {ctrlSetText[5026, "0"]};
					xCam_Random_Values set[_mode, (call compile (ctrlText 5026))];
					if(!((call compile (ctrlText 5026)) == 0)) then
					{
						if((call compile (ctrlText 5026)) in [45,90,180]) then
						{
							{
								switch (call compile (ctrlText 5026)) do
								{
									case 180:	{_po = [0,180];_val = (_po select (random ((count _po) - 1)))};
									case 90:	{_po = [0,90,180,270];_val = (_po select (random ((count _po) - 1)))};
									case 45:	{_po = [0,45,90,135,180,225,270,315];_val = (_po select (random ((count _po) - 1)))};
									default	{};
								};
								if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_data = call compile (_x getvariable "xCamObjData");
									_dir = ((_data select 1) + _val);
									_x setdir _dir;
								};
							}	foreach xCam_Selected_Objects;
						}
						else
						{
							{
								if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
								{
									_data = call compile (_x getvariable "xCamObjData");
									_dir = (((_data select 1) - (xCam_Random_Values select 0)) + (random (2 * (xCam_Random_Values select 0))));
									_x setdir _dir;
								};
							}	foreach xCam_Selected_Objects;
						};
					};
				};	
		case 1:	{
					if((ctrlText 5027) == "") then {ctrlSetText[5027, "0"]};
					xCam_Random_Values set[_mode, (call compile (ctrlText 5027))];					
					{
						_data = call compile (_x getvariable "xCamObjData");
						_val = ((-(xCam_Random_Values select 1)) + (random (2 * (xCam_Random_Values select 1))));
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_pos = [((call compile (_data select 0)) select 0) + (Sin ((_data select 1) - 90) * (_val / 2)),((call compile (_data select 0)) select 1) + (Cos ((_data select 1) - 90) * (_val / 2)),((call compile (_data select 0)) select 2)];
							_x setposATL _pos;_x setdir (_data select 1);
						}
						else
						{
							_pos = [((call compile (_data select 0)) select 0) + (Sin ((_data select 1) - 90) * (_val / 2)),((call compile (_data select 0)) select 1) + (Cos ((_data select 1) - 90) * (_val / 2)),(call compile (_x getvariable "xCamAslVal"))];
							_x setposASL _pos;_x setdir (_data select 1);
						};
					}	foreach xCam_Selected_Objects;
				};
		case 2:	{
					if((ctrlText 5028) == "") then {ctrlSetText[5028, "0"]};
					xCam_Random_Values set[_mode, (call compile (ctrlText 5028))];
					{
						_data = call compile (_x getvariable "xCamObjData");
						_val = ((-(xCam_Random_Values select 2)) + (random (2 * (xCam_Random_Values select 2))));
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_pos = [((call compile (_data select 0)) select 0) + (Sin ((_data select 1) - 180) * (_val / 2)),((call compile (_data select 0)) select 1) + (Cos ((_data select 1) - 180) * (_val / 2)),((call compile (_data select 0)) select 2)];
							_x setposATL _pos;_x setdir (_data select 1);
						}
						else
						{
							_pos = [((call compile (_data select 0)) select 0) + (Sin ((_data select 1) - 180) * (_val / 2)),((call compile (_data select 0)) select 1) + (Cos ((_data select 1) - 180) * (_val / 2)),(call compile (_x getvariable "xCamAslVal"))];
							_x setposASL _pos;_x setdir (_data select 1);
						};
					}	foreach xCam_Selected_Objects;
				};
		case 3:	{
					if((ctrlText 5019) == "") then {ctrlSetText[5019, "0"]};
					xCam_Random_Values set[_mode, (call compile (ctrlText 5019))];
					{
						_data = call compile (_x getvariable "xCamObjData");
						_val = (random (xCam_Random_Values select 3));
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(((call compile (_data select 0)) select 2) - _val)];
							_x setposATL _pos;_x setdir (_data select 1);
						}
						else
						{
							_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_x getvariable "xCamAslVal")) - _val)];
							//_x setVariable ["xCamAslVal",format["%1",((call compile (_x getvariable "xCamAslVal")) - _val)],false];
							_x setposASL _pos;_x setdir (_data select 1);
						};
					}	foreach xCam_Selected_Objects;
				};
		case 4:	{
					_dir = [];
					{
						_data = call compile (_x getvariable "xCamObjData");
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_pos pushback [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)];
						}
						else
						{
							_pos pushback [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(call compile (_x getvariable "xCamAslVal"))];
						};
						_dir pushback (_data select 1);
					}	foreach xCam_Selected_Objects;
					for "_i" from 0 to ((count xCam_Selected_Objects) - 1) do
					{
						if((random 100) <= (xCam_Random_Values select 4)) then
						{
							_data = call compile ((xCam_Selected_Objects select _i) getvariable "xCamObjData");_val = (random ((count _pos) - 1));
							if((call compile ((xCam_Selected_Objects select _i) getvariable "xCamAslVal")) == -100) then
							{
								(xCam_Selected_Objects select _i) setposATL (_pos select _val);
							}
							else
							{
								(xCam_Selected_Objects select _i) setposASL (_pos select _val);
							};
							(xCam_Selected_Objects select _i) setdir (_dir select _val);
							_pos set[_val, 0];_pos = _pos - [0];
							_dir set[_val, "0"];_dir = _dir - ["0"];
						};
					};
				};
		case 5:	{
					if(count xCam_Selected_Objects > 0) then {xCam_Random_Values = [0,0,0,0,100]} else {xCam_Random_Values = [360,0,0,0,100]};
					xCam_Multi_List_V = [(xCam_Multi_List_V select 0),0,5,0,0,0,0,0,0,0,0,0,0,0];
					{ctrlSetText[(_x select 0), format["%1",(xCam_Random_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
					{
						_data = call compile (_x getvariable "xCamObjData");
						if((call compile (_x getvariable "xCamAslVal")) == -100) then
						{
							_x setposATL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2)];_x setdir (_data select 1);
						}
						else
						{
							_x setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
						};
					}	foreach xCam_Selected_Objects;
				};
		default	{};
	};
}
else
{
	if(xCam_Brush_Typ in [3,5]) then
	{
		switch (_mode) do
		{
			case 0:	{xCam_Brush_Values set[0, 360]};	
			case 1:	{xCam_Brush_Values set[1, 0]};
			case 2:	{xCam_Brush_Values set[2, 0]};
			case 3:	{xCam_Brush_Values set[3, 0]};
			case 4:	{xCam_Brush_Values set[4, 0]};
			case 5:	{xCam_Brush_Values = [360,0,0,0,0]};
			default	{};
		};
		{ctrlSetText[(_x select 0), format["%1",(xCam_Brush_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
	}
	else
	{
		if(_mode == 5) then
		{
			xCam_Random_Values = [0,0,0,0,100];
			{ctrlSetText[(_x select 0), format["%1",(xCam_Random_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
		};
		[54,1] spawn xCam_fMessageBox;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);