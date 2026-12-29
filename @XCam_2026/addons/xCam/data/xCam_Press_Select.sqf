//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_unit","_pl","_veh","_aiuUI","_aivUI"];

_mode = 0;_pl = player;_unit = xCam_Unit_Selected;_veh = objNull;_aiuUI = "";_aivUI = "";

if((lbCurSel 2000) > 0) then
{
	xCam_Action_Unit = _unit;
	xCam_Group_Temp = grpNull;xCam_Unit_Temp = objNull;

	if((vehicle xCam_Action_Unit) == xCam_Action_Unit) then
	{
		_aiuUI = xCam_Action_Unit addAction ["Start X-Cam", "\xCam\xCam\data\xCam_Start_UI.sqf"];
	}
	else
	{
		_mode = 1;_veh = (vehicle xCam_Action_Unit);
		_aivUI = _veh addAction ["Start X-Cam", "\xCam\xCam\data\xCam_Start_UI.sqf"];
	};

	sleep 1;
	closedialog 0;
	waituntil{isNull xCam_Cam};
	
	if(alive xCam_Action_Unit) then
	{
		selectPlayer xCam_Action_Unit;

		while{((alive _unit) && (!(dialog)))} do
		{
			sleep 0.1;
			if(_mode == 1) then
			{
				if((vehicle _unit) == _unit) then
				{
					_mode = 0;
					_veh removeAction _aivUI;
					_aiuUI = _unit addAction ["Start X-Cam", "\xCam\xCam\data\xCam_Start_UI.sqf"];
				};
			}
			else
			{
				if(!((vehicle _unit) == _unit)) then
				{
					_mode = 1;_veh = (vehicle _unit);
					_unit removeAction _aiuUI;
					_aivUI = _veh addAction ["Start X-Cam", "\xCam\xCam\data\xCam_Start_UI.sqf"];
				};
			};
		};
	};
	if(!(alive _unit)) then 
	{
		xCam_Logic setposATL [((getPosATL _unit) select 0),((getPosATL _unit) select 1),0];
		xCam_Action_Unit = objNull;
		[] execVM "\xCam\xCam\data\xCam_Start_UI.sqf";
	};
	if(_mode == 0) then {_unit removeAction _aiuUI} else {_veh removeAction _aivUI};
};