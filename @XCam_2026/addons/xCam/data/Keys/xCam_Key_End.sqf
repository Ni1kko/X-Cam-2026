//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_obj","_data","_tH"];

_data = [];_pos = [];_obj = objNull;_data = [];
_tH = getTerrainHeightASL [(xCam_Mouse_Pos select 0),(xCam_Mouse_Pos select 1)];

if(count xCam_Selected_Objects > 0) then
{
	{
		_data = call compile (_x getvariable "xCamObjData");
		if((call compile (_x getvariable "xCamAslVal")) == -100) then
		{
			_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),0];
			_x setposATL _pos;_x setdir (_data select 1);
			_data set[0,[(_pos select 0),(_pos select 1),(_pos select 2)] call KK_fPositionToString];
			_x setVariable ["xCamObjData",format["%1",_data],false];
		}
		else
		{
			_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),_tH];
			_x setposASL _pos;_x setdir (_data select 1);
			_x setVariable ["xCamAslVal",format["%1",_tH],false];
		};
	}	foreach xCam_Selected_Objects;
	
	xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
}
else
{
	if(xCam_Brush_Typ == 0) then
	{
		if(!(xCam_Unit_Selected == xCam_Logic)) then
		{
			if(xCam_Asl_Mode == 0) then
			{
				xCam_Key_Para set[3, 0];
			}
			else
			{
				_tH = getTerrainHeightASL [((getposATL xCam_Unit_Selected) select 0),((getposATL xCam_Unit_Selected) select 1)];
				xCam_Key_Para set[3, 0];xCam_Asl_Value = _tH;xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
			};
		}
		else
		{
			if(!(xCam_Cur_Obj_Group == "")) then
			{
				if((lbsize 2107) > 2) then
				{
					lbSetCurSel [2107, ((lbsize 2107) - 1)];
				};
			};
		};
	}
	else
	{
		if(!(isNull xCam_Mouse_Object)) then
		{
			xCam_Key_Para set[3, 0];
		}
		else
		{
			xCam_Brush_Data set[1,0];
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);