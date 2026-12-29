//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_value","_array","_caption","_defVal","_i","_b","_index","_entry","_data","_code"];

_string = _this select 0;_array = _this select 1;_caption = _this select 2;_value = 0;_defVal = 0;_i = 0;_b = 0;_index = 0;_entry = "";_data = [];_code = (_string select 0);

ctrlshow [2750, true];ctrlenable [2750, true];xCam_Button_Action = 0;xCam_Preload_Pro = [];

if(count _string > 0) then
{	
	_data = (_array select 1);
	if((typename (_array select 1)) == "STRING") then {_data = call compile (_array select 1)};
	if(count _data > 0) then
	{
		lbclear 1511;_index = lbAdd [1511, ""];lbSetData [1511, _index, ""];
		
		["List_Val"] call xCam_fLoadCtrlSize;
		
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
		ctrlSetText[1508, format[" %1",_caption]];
		
		if(_caption in ["Load saved project","Save current project","Unload active project"]) then
		{
			switch (_caption) do
			{
				case "Load saved project":		{ctrlSetText[1509, "Load"]};
				case "Save current project":	{ctrlSetText[1509, "Save"]};
				case "Unload active project":	{ctrlSetText[1509, "Unload"]};
				Default {};
			};
			if(!(xCam_Unit_Selected == xCam_Logic)) then
			{
				[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
				sleep 0.5;
			};
		}
		else
		{
			ctrlSetText[1509, "Ok"];
		};
		
		if(_caption == "Load saved project") then {_data = [_data] call xCam_fSwitchArray;};
		
		for "_i" from 0 to ((count _data) - 1) do
		{
			_index = lbAdd [1511, format["%1",(_data select _i)]];
			lbSetData [1511, _index, (_data select _i)];
			lbSetTooltip [1511, _index, format["%1",(_data select _i)]];
			lbsetcolor[1511, _index, ((cXam_Color_Array select 7) select 0)];
		};
		
		if((_array select 0) == "SCALAR") then
		{
			lbSetCurSel [1511, (_array select 2)];
		}
		else
		{
			if((typename (_array select 2)) == "SCALAR") then
			{
				lbSetCurSel [1511, (_array select 2)];
			}
			else
			{
				if((typename (_array select 2)) == "STRING") then
				{
					_entry = call compile (_array select 2);
				}
				else
				{
					_entry = call (_array select 2);
				};
				_i = 0;
				while{_i < (lbsize 1511)} do
				{
					if((lbText[1511, _i]) == _entry) then {lbSetCurSel [1511, _i]};
					_i = _i + 1;
				};
			};
		};
		
		ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1511);
		xCam_LB_Action = true;
		while{xCam_LB_Action} do
		{
			waituntil{(xCam_Button_Action > 0)};
			if(xCam_Button_Action == 1) then
			{
				xCam_Button_Action = 0;xCam_LB_Action = false;xCam_Preload_Pro = [];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
			}
			else
			{
				xCam_Button_Action = 0;
				if(_caption in ["Load saved project","Save current project","Unload active project","Delete saved project","Delete all objects","Replace all objects"]) then {xCam_LB_Action = false};
				switch (_array select 0) do
				{
					case "STRING":	{
										_value = (lbText[1511, lbCurSel 1511]);
										if((typename _code) == "STRING") then
										{
											call compile _code;
										}
										else
										{
											call _code;
										};
									};
					case "SCALAR":	{
										_value = call compile (lbData[1511, lbCurSel 1511]);
										if((typename _code) == "STRING") then
										{
											call compile _code;
										}
										else
										{
											call _code;
										};
									};
					case "ARRAY":	{
									
									};
					Default  		{};
				};
				ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
			};
		};
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
	}
	else
	{
		hintc "No list entries found.";
	};
}
else
{
	hintc "No list function found.";
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
ctrlshow [2750, false];ctrlenable [2750, false];