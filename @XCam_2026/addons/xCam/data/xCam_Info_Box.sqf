//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_vt","_vp","_vf","_txt","_ctrls","_isM","_cU","_data"];

_vt = "";_vp = "";_vf = "";_txt = "";_ctrls = [];_isM = false;_cU = xCam_Logic;_data = [];
ctrlsettext[2004, format[" NA:\n RA:\n TY:\n VH:\n PO:\n FU:\n BH:\n CM:\n CC:\n AT:\n RY:\n SM:\n SK:"]];
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2003) ctrlSetTextColor ((cXam_Color_Array select 7) select 0);
((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2004) ctrlSetTextColor ((cXam_Color_Array select 8) select 0);
{_ctrls pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)]} foreach [1200,1201];

while {dialog} do
{
	if(xCam_nMode == 1) then
	{
		if(_isM) then
		{
			_isM = false;
			((_ctrls select 0) select 1) ctrlSetPosition [(((_ctrls select 0) select 0) select 0),(((_ctrls select 0) select 0) select 1),(((_ctrls select 0) select 0) select 2),(((_ctrls select 0) select 0) select 3)];
			((_ctrls select 1) select 1) ctrlSetPosition [(((_ctrls select 1) select 0) select 0),(((_ctrls select 1) select 0) select 1),(((_ctrls select 1) select 0) select 2),(((_ctrls select 1) select 0) select 3)];
			{(_x select 1) ctrlCommit 0} foreach _ctrls;
		};
		if(!(_cU == xCam_Unit_Selected)) then
		{
			_cU = xCam_Unit_Selected;
			if(xCam_Data_Type > 0) then {[0,0,0,0,(xCam_Data_Type + 22),(xCam_Data_Type + 3024)] spawn xCam_fPressBtn};
		};
		if(lbsize 2001 == 0) then
		{
			ctrlSetText[2003, "No Data"];
		}
		else
		{	
			if(xCam_Unit_Selected == xCam_Logic) then
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2003) ctrlSetTextColor [1,1,1,0.5];
				if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
				{
					if(!(format["%1",xCam_Unit_Temp] in ["<NULL-object>","any"])) then
					{
						if(xCam_Unit_Temp == vehicle xCam_Unit_Temp) then
						{
							_vt = "-";_vp = "-";_vf = "-";
						}
						else
						{
							_vt = typeof (vehicle xCam_Unit_Temp);
							_vf = fuel (xCam_Unit_Temp);
							if(xCam_Unit_Temp == driver (vehicle xCam_Unit_Temp)) then
							{
								_vp = "Driver";
							}
							else
							{
								if(xCam_Unit_Temp == gunner (vehicle xCam_Unit_Temp)) then
								{
									_vp = "Gunner";
								}
								else
								{
									if(xCam_Unit_Temp == commander (vehicle xCam_Unit_Temp)) then
									{
										_vp = "Commander";
									}
									else
									{
										_vp = "Cargo";
									};
								};
							};	
						};
						_txt = format[
						"%1\n%2\n%3\n%4\n%5\n%10\n%6\n%7\n%8\n%9\n%11\n%12\n%13",
						name xCam_Unit_Temp,rank xCam_Unit_Temp,typeof xCam_Unit_Temp,
						_vt,_vp,behaviour xCam_Unit_Temp,combatmode xCam_Unit_Temp,
						currentCommand (vehicle xCam_Unit_Temp),
						assignedTarget xCam_Unit_Temp,[((getPosATL xCam_Unit_Temp) distance (waypointPosition [(group xCam_Unit_Temp), (currentWaypoint (group xCam_Unit_Temp))])),waypointType [(group xCam_Unit_Temp),(currentWaypoint (group xCam_Unit_Temp))],(count (waypoints (group xCam_Unit_Temp)))],unitready xCam_Unit_Temp,
						if(stopped (vehicle xCam_Unit_Temp)) then {"STOPPED"} else {speedmode (vehicle xCam_Unit_Temp)},
						side xCam_Unit_Temp			
						];
						ctrlsettext[2003, _txt];
					};
				}
				else
				{
					ctrlSetText[2003, "Logic Data"];
				};
			}
			else
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 2003) ctrlSetTextColor ((cXam_Color_Array select 7) select 0);
				if(xCam_Unit_Selected == vehicle xCam_Unit_Selected) then
				{
					_vt = "-";_vp = "-";_vf = "-";
				}
				else
				{
					_vt = typeof (vehicle xCam_Unit_Selected);
					_vf = fuel (xCam_Unit_Selected);
					if(xCam_Unit_Selected == driver (vehicle xCam_Unit_Selected)) then
					{
						_vp = "Driver";
					}
					else
					{
						if(xCam_Unit_Selected == gunner (vehicle xCam_Unit_Selected)) then
						{
							_vp = "Gunner";
						}
						else
						{
							if(xCam_Unit_Selected == commander (vehicle xCam_Unit_Selected)) then
							{
								_vp = "Commander";
							}
							else
							{
								_vp = "Cargo";
							};
						};
					};	
				};
				_txt = format[
				"%1\n%2\n%3\n%4\n%5\n%10\n%6\n%7\n%8\n%9\n%11\n%12\n%13",
				name xCam_Unit_Selected,rank xCam_Unit_Selected,typeof xCam_Unit_Selected,
				_vt,_vp,behaviour xCam_Unit_Selected,combatmode xCam_Unit_Selected,
				currentCommand (vehicle xCam_Unit_Selected),
				assignedTarget xCam_Unit_Selected,[((getPosATL xCam_Unit_Selected) distance (waypointPosition [(group xCam_Unit_Selected), (currentWaypoint (group xCam_Unit_Selected))])),waypointType [(group xCam_Unit_Selected),(currentWaypoint (group xCam_Unit_Selected))],(count (waypoints (group xCam_Unit_Selected)))],unitready xCam_Unit_Selected,
				if(stopped (vehicle xCam_Unit_Selected)) then {"STOPPED"} else {speedmode (vehicle xCam_Unit_Selected)},
				side xCam_Unit_Selected			
				];
				ctrlsettext[2003, _txt];
			};
		};
		sleep 0.1;
	}
	else
	{
		if(xCam_nMode == 3) then
		{
			if(xCam_Brush_Typ > 0) then
			{
				if(!(_isM)) then {_isM = true};
				((_ctrls select 0) select 1) ctrlSetPosition [(((_ctrls select 0) select 0) select 0),(xCam_Cam_Para select 4),(((_ctrls select 0) select 0) select 2),((((_ctrls select 0) select 0) select 3) * 1)];
				((_ctrls select 1) select 1) ctrlSetPosition [(xCam_Cam_Para select 3),(((_ctrls select 1) select 0) select 1),((((_ctrls select 1) select 0) select 2) * 1),(((_ctrls select 1) select 0) select 3)];
				{(_x select 1) ctrlCommit 0.03} foreach _ctrls;
			}
			else
			{
				if(_isM) then
				{
					_isM = false;
					((_ctrls select 0) select 1) ctrlSetPosition [(((_ctrls select 0) select 0) select 0),(((_ctrls select 0) select 0) select 1),(((_ctrls select 0) select 0) select 2),(((_ctrls select 0) select 0) select 3)];
					((_ctrls select 1) select 1) ctrlSetPosition [(((_ctrls select 1) select 0) select 0),(((_ctrls select 1) select 0) select 1),(((_ctrls select 1) select 0) select 2),(((_ctrls select 1) select 0) select 3)];
					{(_x select 1) ctrlCommit 0} foreach _ctrls;
				};
			};
			sleep 0.03;
		}
		else
		{
			if(_isM) then
			{
				_isM = false;
				((_ctrls select 0) select 1) ctrlSetPosition [(((_ctrls select 0) select 0) select 0),(((_ctrls select 0) select 0) select 1),(((_ctrls select 0) select 0) select 2),(((_ctrls select 0) select 0) select 3)];
				((_ctrls select 1) select 1) ctrlSetPosition [(((_ctrls select 1) select 0) select 0),(((_ctrls select 1) select 0) select 1),(((_ctrls select 1) select 0) select 2),(((_ctrls select 1) select 0) select 3)];
				{(_x select 1) ctrlCommit 0} foreach _ctrls;
			};
			sleep 1;
		};
	};
};