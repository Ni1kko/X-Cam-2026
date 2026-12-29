//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_veh","_val","_i","_array"];

_val = _this select 0;_veh = objNull;_array = [];_i = 0;

if(isNull xCam_Mouse_Object) then
{
	switch (_val) do
	{
		case 0:
		{
			if(!(xCam_Unit_Selected == xCam_Logic)) then
			{
				xCam_Unit_Selected enableSimulation true;[8,1] spawn xCam_fMessageBox;
			};
		};
		case 1:
		{
			if(!(xCam_Unit_Selected == xCam_Logic)) then
			{
				xCam_Unit_Selected enableSimulation false;[9,1] spawn xCam_fMessageBox;
			};
		};
		case 2:
		{
			if(count xCam_Veh_Array > 0) then
			{
				{_x enableSimulation true} foreach xCam_Veh_Array;
				[10,1] spawn xCam_fMessageBox;
			};
		};
		case 3:
		{
			if(count xCam_Veh_Array > 0) then
			{
				{_x enableSimulation false} foreach xCam_Veh_Array;
				[11,1] spawn xCam_fMessageBox;
			};
		};
		Default {};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);