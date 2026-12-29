//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_val","_ctrl","_array","_a"];

_val = _this select 0;_ctrl = _this select 1;_array = [7,6,6,6,6,5];_a = 0;

if(count _this == 2) then
{
	if((xCam_Visual_Val select 6) == 5) then
	{
		switch (_ctrl) do
		{
			case 97:	{xCam_BB_Values set[0, _val]};
			case 99:	{xCam_BB_Values set[1, _val]};
			case 101:	{xCam_BB_Values set[2, _val]};
			case 108:	{
							if((ctrlText 107) == "x-rota") then
							{
								xCam_BB_Values set[3, 1];xCam_BB_Values set[4, _val];
							}
							else
							{
								xCam_BB_Values set[3, 2];xCam_BB_Values set[4, _val];
							};
						};
			default		{};
		};
	}
	else
	{
		switch (_ctrl) do
		{
			case 97:	{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[0, _val]};
			case 99:	{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[1, _val]};
			case 101:	{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[2, _val]};
			case 600:	{
							_a = (round(_val * 10) / 10);
							xCam_Working_Height set[0,(100 - (_a * 10))];
							if((xCam_Working_Height select 0) <= 0) then
							{
								xCam_Working_Height set[1,0];
								((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1811) ctrlSetBackgroundColor ((cXam_Color_Array select 11) select 0);
							}
							else
							{
								xCam_Working_Height set[1,((ATLtoASL (getPosATL xCam_Working_Dummy)) select 2)];
								((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1811) ctrlSetBackgroundColor ((cXam_Color_Array select 33) select 0);
							};
							[94,1] spawn xCam_fMessageBox;
						};
			default		{};
		};
	};
}
else
{
	if(_val > 0) then
	{
		if(_ctrl == 600) then
		{
			sliderSetPosition [_ctrl,((sliderPosition _ctrl) - ((sliderSpeed _ctrl) select 1))];
		}
		else
		{
			sliderSetPosition [_ctrl,((sliderPosition _ctrl) + ((sliderSpeed _ctrl) select 1))];
		};
	}
	else
	{
		if(_ctrl == 600) then
		{
			sliderSetPosition [_ctrl,((sliderPosition _ctrl) + ((sliderSpeed _ctrl) select 1))];
		}
		else
		{
			sliderSetPosition [_ctrl,((sliderPosition _ctrl) - ((sliderSpeed _ctrl) select 1))];
		};
	};
	_val = (sliderPosition _ctrl);
	if((xCam_Visual_Val select 6) == 5) then
	{
	
	}
	else
	{
		switch (_ctrl) do
		{
			case 97:	{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[0, _val]};
			case 99:	{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[1, _val]};
			case 101:	{((xCam_Visual_Val select (xCam_Visual_Val select 6)) select (_array select (xCam_Visual_Val select 6))) set[2, _val]};
			case 600:	{
							//_a = (round(_val * 100) / 100);
							if((xCam_Working_Height select 3) == 0) then {_a = (round(_val * 100) / 100)} else {_a = (round(_val * 1000) / 1000)};
							xCam_Working_Height set[0,(100 - (_a * 10))];
							if((xCam_Working_Height select 0) <= 0) then
							{
								xCam_Working_Height set[1,0];
								((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1811) ctrlSetBackgroundColor ((cXam_Color_Array select 11) select 0);
							}
							else
							{
								xCam_Working_Height set[1,((ATLtoASL (getPosATL xCam_Working_Dummy)) select 2)];
								((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1811) ctrlSetBackgroundColor ((cXam_Color_Array select 33) select 0);
							};
							[94,1] spawn xCam_fMessageBox;
						};
			default		{};
		};
	};
};