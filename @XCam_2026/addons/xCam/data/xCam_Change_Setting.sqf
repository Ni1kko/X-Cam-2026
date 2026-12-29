//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_val","_ctrl","_r","_arrayS","_arrayT"];

_val = _this select 0;_ctrl = _this select 1;
_arrayS = [2054,2056,2058,2060,2062];
_arrayT = [2053,2055,2057,2059,2061];
_r = (_arrayS find _ctrl);

if(count _this == 2) then
{
	switch (((xCam_Setting_Array select (_r + 1)) select 1) select 3) do
	{
		case -100:	{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) / 1000) * 1000)]};
		case -10:	{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) / 100) * 100)]};
		case -1:	{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) / 10) * 10)]};
		case 0:		{sliderSetPosition [(_arrayS select _r), round(sliderPosition (_arrayS select _r))]};
		case 10:	{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) * 10) / 10)]};
		case 100:	{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) * 100) / 100)]};
		case 1000:	{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) * 1000) / 1000)]};
		default		{sliderSetPosition [(_arrayS select _r), (round((sliderPosition (_arrayS select _r)) * 10000) / 10000)]};
	};
}
else
{
	if(_val > 0) then
	{
		sliderSetPosition [(_arrayS select _r),((sliderPosition (_arrayS select _r)) + ((sliderSpeed (_arrayS select _r)) select 1))];
	}
	else
	{
		sliderSetPosition [(_arrayS select _r),((sliderPosition (_arrayS select _r)) - ((sliderSpeed (_arrayS select _r)) select 1))];
	};
};

if((typename ((xCam_Setting_Array select (_r + 1)) select 3)) == "STRING") then
{
	call compile ((xCam_Setting_Array select (_r + 1)) select 3);
}
else
{
	call ((xCam_Setting_Array select (_r + 1)) select 3);
};
if(format["%1",(lbData[2050, lbCurSel 2050])] == "Library Settings") then
{
	ctrlSetText[(_arrayT select _r), format["%1: %2",((xCam_Setting_Array select (_r + 1)) select 0),(xCam_CFG_Text select 0)]];
}
else
{
	ctrlSetText[(_arrayT select _r), format["%1: %2",((xCam_Setting_Array select (_r + 1)) select 0),sliderPosition (_arrayS select _r)]];
};
if((format["%1",(lbData[2050, lbCurSel 2050])] == "Color Settings") && (!(format["%1",(lbData[2051, lbCurSel 2051])] in ["CaptionFont","ListFont","HeadlineFont","FirstButtonFont","SecondButtonFont","ThirdButtonFont"]))) then
{
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2063) ctrlSetBackGroundColor ((cXam_Color_Array select (lbCurSel 2051)) select 0);
}
else
{
	if(format["%1",(lbData[2050, lbCurSel 2050])] == "Color Settings") then
	{
	
	};
};