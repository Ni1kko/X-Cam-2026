//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_delay","_array","_temp"];

_delay = (xCam_Cam_Delay select 0);_temp = objNull;
_array = ["North","East","South","West","Down","Up"];

if((!(xCam_Unit_Selected == xCam_Logic)) || (count xCam_Selected_Objects > 0)) then
{
	if((xCam_Key_Para select 0) == 0) then
	{
		switch (xCam_Box_Dir select 0) do
		{
			case 0:	{
						xCam_Box_Dir set[0,1];(xCam_Box_Dir select 1) set[0,1.5];(xCam_Box_Dir select 1) set[1,0];(xCam_Box_Dir select 1) set[2,1];
					};
			case 1:	{
						xCam_Box_Dir set[0,2];(xCam_Box_Dir select 1) set[0,0];(xCam_Box_Dir select 1) set[1,-1.5];(xCam_Box_Dir select 1) set[2,1];
					};
			case 2:	{
						xCam_Box_Dir set[0,3];(xCam_Box_Dir select 1) set[0,-1.5];(xCam_Box_Dir select 1) set[1,0];(xCam_Box_Dir select 1) set[2,1];
					};
			case 3:	{
						xCam_Box_Dir set[0,0];(xCam_Box_Dir select 1) set[0,0];(xCam_Box_Dir select 1) set[1,1.5];(xCam_Box_Dir select 1) set[2,1];
					};
			Default {xCam_Box_Dir set[0,1];(xCam_Box_Dir select 1) set[0,1.5];(xCam_Box_Dir select 1) set[1,0];(xCam_Box_Dir select 1) set[2,1]};
		};
	}
	else
	{
		switch (xCam_Box_Dir select 0) do
		{
			case 4:	{
						xCam_Box_Dir set[0,5];(xCam_Box_Dir select 1) set[0,0];(xCam_Box_Dir select 1) set[1,0];(xCam_Box_Dir select 1) set[2,2];
					};
			case 5:	{
						xCam_Box_Dir set[0,4];(xCam_Box_Dir select 1) set[0,0];(xCam_Box_Dir select 1) set[1,0];(xCam_Box_Dir select 1) set[2,-1];
					};
			Default {xCam_Box_Dir set[0,5];(xCam_Box_Dir select 1) set[0,0];(xCam_Box_Dir select 1) set[1,0];(xCam_Box_Dir select 1) set[2,2]};
		};
	};
	[15,1,(_array select (xCam_Box_Dir select 0))] spawn xCam_fMessageBox;
		
	if((!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Unit_Selected))) then
	{
		_temp = createVehicle [(typeof xCam_Unit_Selected), [0,0,0], [], 0, "NONE"];
		if(!(xCam_Sim)) then {_temp allowDamage false;_temp enableSimulation false};
		_temp setdir (direction xCam_Unit_Selected);
		while{xCam_Key_Move} do
		{
			switch (xCam_Box_Dir select 0) do
			{
				case 0:	{
							if(xCam_Asl_Mode > 0) then
							{
								_temp setPosASL [((xCam_Unit_Selected modelToWorld [0,((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((xCam_Unit_Selected modelToWorld [0,((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),xCam_Asl_Value];
							}
							else
							{
								_temp setPosATL [((xCam_Unit_Selected modelToWorld [0,((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((xCam_Unit_Selected modelToWorld [0,((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),0 + (xCam_Key_Para select 3)];
							};
						};
				case 1:	{
							if(xCam_Asl_Mode > 0) then
							{
								_temp setPosASL [((xCam_Unit_Selected modelToWorld [((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((xCam_Unit_Selected modelToWorld [((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),xCam_Asl_Value];
							}
							else
							{
								_temp setPosATL [((xCam_Unit_Selected modelToWorld [((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((xCam_Unit_Selected modelToWorld [((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),0 + (xCam_Key_Para select 3)];
							};
						};
				case 2:	{
							if(xCam_Asl_Mode > 0) then
							{
								_temp setPosASL [((xCam_Unit_Selected modelToWorld [0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((xCam_Unit_Selected modelToWorld [0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),xCam_Asl_Value];
							}
							else
							{
								_temp setPosATL [((xCam_Unit_Selected modelToWorld [0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 0),((xCam_Unit_Selected modelToWorld [0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1)),0]) select 1),0 + (xCam_Key_Para select 3)];
							};
						};
				case 3:	{
							if(xCam_Asl_Mode > 0) then
							{
								_temp setPosASL [((xCam_Unit_Selected modelToWorld [-((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((xCam_Unit_Selected modelToWorld [-((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),xCam_Asl_Value];
							}
							else
							{
								_temp setPosATL [((xCam_Unit_Selected modelToWorld [-((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 0),((xCam_Unit_Selected modelToWorld [-((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0)),0,0]) select 1),0 + (xCam_Key_Para select 3)];
							};
						};
				case 4:	{
							if(xCam_Asl_Mode > 0) then
							{
								_temp setPosASL [((xCam_Unit_Selected modelToWorld [0,0,0]) select 0),((xCam_Unit_Selected modelToWorld [0,0,0]) select 1),xCam_Asl_Value - ((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))];
							}
							else
							{
								_temp setPosATL [((xCam_Unit_Selected modelToWorld [0,0,0]) select 0),((xCam_Unit_Selected modelToWorld [0,0,0]) select 1),((xCam_Unit_Selected modelToWorld [0,0,-((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))]) select 2)];
							};
						};
				case 5:	{
							if(xCam_Asl_Mode > 0) then
							{
								_temp setPosASL [((xCam_Unit_Selected modelToWorld [0,0,0]) select 0),((xCam_Unit_Selected modelToWorld [0,0,0]) select 1),xCam_Asl_Value + ((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 2) * ((xCam_BB_Values select 2) * 1))];
							}
							else
							{
								_temp setPosATL [((xCam_Unit_Selected modelToWorld [0,0,0]) select 0),((xCam_Unit_Selected modelToWorld [0,0,0]) select 1),((xCam_Unit_Selected modelToWorld [0,0,((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 1) * ((xCam_BB_Values select 2) * 1))]) select 2)];
							};
						};
				Default {};
			};
			if(xCam_Slo) then {_temp setVectorUp (surfacenormal (getPosATL _temp))} else {_temp setVectorUp [0,0,1]};
			sleep 0.01;
		};
		deletevehicle _temp;
	};
	
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);