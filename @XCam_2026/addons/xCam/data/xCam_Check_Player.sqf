//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_unit"];

xCam_Cam = objNull;_unit = player;
(xCam_Marker_Id select 0) setmarkerpos (getPosATL _unit);(xCam_Marker_Id select 0) setmarkersize [0.5,0.5];

while{true} do
{
	if(alive _unit) then
	{
		(xCam_Marker_Id select 0) setmarkerpos (getPosATL _unit);
		if(dialog) then
		{
			if(!(isNull xCam_Cam)) then
			{
				(xCam_Marker_Id select 1) setmarkerpos (getPosATL xCam_Cam);(xCam_Marker_Id select 1) setmarkerdir (direction xCam_Cam);(xCam_Marker_Id select 1) setmarkersize [0.5,0.5];
				if(xCam_Unit_Selected == xCam_Logic) then
				{
					(xCam_Marker_Id select 2) setmarkerpos (getPosATL xCam_Logic);(xCam_Marker_Id select 2) setmarkerdir (direction xCam_Cam)
				} 
				else
				{
					(xCam_Marker_Id select 2) setmarkerpos (getPosATL xCam_Unit_Selected);(xCam_Marker_Id select 2) setmarkerdir (direction xCam_Cam)
				};
			};
			sleep 0.1;
		}
		else
		{
			(xCam_Marker_Id select 1) setmarkerpos [10,10];(xCam_Marker_Id select 2) setmarkerpos [10,10];
			(xCam_Marker_Id select 0) setmarkerpos (getPosATL _unit);
			sleep 0.3;
		};
	}
	else
	{
		(xCam_Marker_Id select 0) setmarkerpos [10,10];(xCam_Marker_Id select 1) setmarkerpos [10,10];(xCam_Marker_Id select 2) setmarkerpos [10,10];
		waituntil{alive player};
		sleep 1;
		deletevehicle _unit;
		_unit = player;
		_genUI = _unit addAction ["Start X-Cam", "\xCam\xCam\data\xCam_Start_UI.sqf"];
	};
};