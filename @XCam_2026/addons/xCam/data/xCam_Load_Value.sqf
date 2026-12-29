//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_value","_array","_caption","_defVal","_i","_b","_index"];

_string = _this select 0;_array = _this select 1;_caption = _this select 2;_value = 0;_defVal = 0;_i = 0;_b = 0;_index = 0;

ctrlshow [2750, true];ctrlenable [2750, true];

if(count _string > 0) then
{	
	if(count (_array select 1) > 0) then
	{
		lbclear 1511;
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
		ctrlSetText[1508, format[" %1",_caption]];
		for[{_i = 0},{_i < (count (_array select 1))},{_i = _i + 1}] do
		{
			_index = lbAdd [1511, format["%1",((_array select 1) select _i)]];
			lbSetData [1511, _index, ((_array select 1) select _i)];
			lbsetcolor[1511, _index, ((cXam_Color_Array select 7) select 0)];
		};
		lbSetCurSel [1511, (_array select 2)];
		ctrlSetText[1504, format["%1",(_array select 2)]];
		ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1511);

		waituntil{(xCam_Button_Action > 0)};
		if(xCam_Button_Action == 1) then
		{
			xCam_Button_Action = 0;
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
		}
		else
		{
			xCam_Button_Action = 0;
			switch (_array select 0) do
			{
				case "STRING":	{
								
								};
				case "SCALAR":	{
									_value = call compile (lbData[1511, lbCurSel 1511]);
									if((typename (_string select 0)) == "STRING") then
									{
										call compile (_string select 0);
									}
									else
									{
										call (_string select 0);
									};
								};
				case "ARRAY":	{
								
								};
				Default  		{};
			};
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
		};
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