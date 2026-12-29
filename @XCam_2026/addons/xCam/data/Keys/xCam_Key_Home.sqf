//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_dir","_cdata","_delay"];

_data = [];_pos = [];_dir = 0;_cdata = [];_delay = (xCam_Cam_Delay select 0);

if(count xCam_Selected_Objects > 0) then
{
	if(!(isNull xCam_Ref_Obj)) then
	{
		xCam_Cam_Delay set[0,0];
		sleep (_delay * 2);
		xCam_Logic setposATL [((getPosATL xCam_Ref_Obj) select 0),((getPosATL xCam_Ref_Obj) select 1),0];
		sleep (_delay * 2);
		xCam_Cam_Delay set[0,_delay];
		/*
		_dir = (direction xCam_Ref_Obj);
		if((xCam_Global_Change select 0) == 0) then {xCam_Global_Change set[0,(- _dir)];[(getPosATL xCam_Ref_Obj select 0),(getPosATL xCam_Ref_Obj select 1)] call xCam_fRotateGroup};
		
		{
			_data = call compile (_x getvariable "xCamObjData");
			_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((call compile (_data select 0)) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
			_x setVariable ["xCamObjData",format["%1",_cdata],false];
		}	foreach xCam_Selected_Objects;
		xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
		*/
	};
}
else
{
	if(xCam_Brush_Typ == 0) then
	{
		if(!(xCam_Unit_Selected == xCam_Logic)) then
		{
			xCam_Key_Para set[4, 0];xCam_Basis_Dir = (xCam_Key_Para select 4);
		}
		else
		{
			xCam_Cam_Delay set[0,0];
			sleep (_delay * 2);
			xCam_Logic setposATL (getPosATL player);
			sleep (_delay * 2);
			xCam_Cam_Delay set[0,_delay];
		};
	}
	else
	{
		if(!(isNull xCam_Mouse_Object)) then
		{
			xCam_Key_Para set[4, 0];;xCam_Basis_Dir = (xCam_Key_Para select 4);
		}
		else
		{
			xCam_Brush_Data set[0,10];
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);