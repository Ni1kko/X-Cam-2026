//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_c","_s"];

_i = 0;_unit = objNull;_group = (group player);_c = 0;_s = 0;

while{dialog} do
{
	if(xCam_nMode == 1) then
	{
		if(xCam_G_List == 6) then
		{
			if((xCam_nMode == 1) && (count xCam_Vehicle_Units > 0)) then
			{
				_i = 0;
				sleep 0.01;
				while{((_i < count xCam_Vehicle_Units) && (!(xCam_Loading)) && (dialog))} do
				{
					if(!(xCam_Loading)) then
					{
						_group = (xCam_Vehicle_Units select _i);
						if(({(alive _x)} count _group) == 0) then
						{
							lbsetcolor[2000, (_i + 1), [1,0,0,1]];
						}
						else
						{
							if(({(count (crew _x)) > 0} count _group) > 0) then
							{
								lbsetcolor[2000, (_i + 1), ((cXam_Color_Array select 9) select 0)];
							}
							else
							{
								lbsetcolor[2000, (_i + 1), ((cXam_Color_Array select 7) select 0)];
							};
						};
					};
					_i = _i + 1;
				};
			}
			else
			{
				sleep 1;
			};
		}
		else
		{
			if((xCam_nMode == 1) && (count xCam_ALL_Groups > 0) && (dialog)) then
			{
				_i = 0;
				sleep 0.01;
				while{((_i < count xCam_ALL_Groups) && (!(xCam_Loading)) && (dialog))} do
				{
					if(!(xCam_Loading)) then
					{
						_group = (xCam_ALL_Groups select _i);
						lbSetTooltip [2000, (_i + 1), format["Alive: %4 | SM: %1 | CM: %2 | BH: %3 | Target: %5",(speedmode (leader _group)),(combatmode (leader _group)),(behaviour (leader _group)),({(alive _x)} count (units _group)),(assignedTarget (leader _group))]];
						if(({(alive _x)} count (units _group)) == 0) then
						{
							lbsetcolor[2000, (_i + 1), [1,0,0,1]];
						}
						else
						{
							if(({_x != vehicle _x} count (units _group)) > 0) then
							{
								if(({_x == vehicle _x} count (units _group)) == 0) then
								{
									lbsetcolor[2000, (_i + 1), ((cXam_Color_Array select 9) select 0)];
								}
								else
								{
									lbsetcolor[2000, (_i + 1), ((cXam_Color_Array select 8) select 0)];
								};
							}
							else
							{
								lbsetcolor[2000, (_i + 1), ((cXam_Color_Array select 7) select 0)];
							};
						};
					};
					_i = _i + 1;
				};
			}
			else
			{
				sleep 1;
			};
		};
	}
	else
	{
		sleep 1;
	};
};