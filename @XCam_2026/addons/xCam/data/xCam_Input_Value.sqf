//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_value","_array","_caption","_defVal","_i","_b","_c","_index","_action","_data"];

_string = _this select 0;_array = _this select 1;_caption = _this select 2;_value = 0;_defVal = 0;_i = 0;_b = 0;_c = 0;_index = 0;_action = true;_data = [];

ctrlshow [2750, true];ctrlenable [2750, true];

if(count _string > 0) then
{
	["Input_Val"] call xCam_fLoadCtrlSize;
	
	xCam_Loading = true;xCam_Button_Action = 0;
	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, format[" %1",_caption]];
	ctrlSetText[1504, format["%1",(_array select 2)]];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504);
	
	if(count _array == 4) then
	{
		ctrlSetText	[3552,(_array select 3)];
		lbclear 3555;_index = lbAdd [3555, ""];lbSetData [3555, _index, ""];xCam_Load_ID = 12;
		
		if(!(format["%1",(call compile (_array select 3))] in ["<null>","any"])) then
		{
			_data = [(call compile (_array select 3))] call xCam_fSwitchArray;
			for "_c" from 0 to ((count _data) - 1) do
			{
				_index = lbAdd [3555, str(_data select _c)];lbSetData [3555, _index, str(_data select _c)];
				lbSetTooltip [3555, _index, str(_data select _c)];
			};
		}
		else
		{
			_index = lbAdd [3555, "invalid data"];lbSetData [3555, _index, "invalid data"];
		};
		lbSetCurSel [3555, 0];
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [3550,3551,3552,3553,3555,3556,3557,3558,3559,1895];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [3550,3551,3552,3553,3555,3556,3557,3558,3559,1895];
		sleep 0.2;
		xCam_Ctrl_Action = false;
	};
	while{_action} do
	{
		waituntil{(xCam_Button_Action > 0)};
		if(xCam_Button_Action == 1) then
		{
			xCam_Button_Action = 0;xCam_Loading = false;
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			if(count _array == 4) then {[] execVM "\xCam\xCam\data\xCam_Close_List.sqf"};
			_action = false;
		}
		else
		{
			xCam_Button_Action = 0;_b = 0;
			switch (_array select 0) do
			{
				case "STRING":	{
									_value = (ctrlText 1504);
									if(count (_array select 1) > 0) then
									{
										if(!(call compile ((_array select 1) select 0))) then {_b = _b + 1};
										if(_b == 0) then
										{
											if((typename (_string select 0)) == "STRING") then
											{
												call compile (_string select 0);
											}
											else
											{
												call (_string select 0);
											};
											_action = false;
										}
										else
										{
											hintc "Not allowed value.";
										};
									}
									else
									{
										if((typename (_string select 0)) == "STRING") then
										{
											call compile (_string select 0);
										}
										else
										{
											call (_string select 0);
										};
										_action = false;
									};
								};
				case "SCALAR":	{
									_value = call compile (ctrlText 1504);
									if(count (_array select 1) > 0) then
									{
										while{_i < count (_array select 1)} do
										{
											if(!(call compile ((_array select 1) select _i))) then {_b = _b + 1};
											_i = _i + 1;
										};
										if(_b == 0) then
										{
											if((typename (_string select 0)) == "STRING") then
											{
												call compile (_string select 0);
											}
											else
											{
												call (_string select 0);
											};
											_action = false;
										}
										else
										{
											hintc "Not allowed value.";
										};
									}
									else
									{
										if((typename (_string select 0)) == "STRING") then
										{
											call compile (_string select 0);
										}
										else
										{
											call (_string select 0);
										};
										_action = false;
									};
								};
				case "ARRAY":	{
									_action = false;
								};
				Default  		{};
			};
			if(_b == 0) then {{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];xCam_Loading = false};
		};
	};
}
else
{
	hintc "No button function found.";
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
ctrlshow [2750, false];ctrlenable [2750, false];