//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_c","_s","_count","_lbs","_type"];

_i = 0;_unit = objNull;_group = (group player);_c = 0;_s = 0;_count = 0;_lbs = 0;_type = "";

sleep 3;

_count = (count (units xCam_Group_Selected));
_group = xCam_Group_Selected;

while{dialog} do
{
	if((xCam_nMode == 1) && ((lbsize 2001) > 0) && ((lbCurSel 2000) > 0)) then
	{
		if(xCam_G_List == 6) then
		{
			_i = 0;_lbs = ((lbCurSel 2000) - 1);
			if(_lbs > 0) then
			{
				while{((_i < count (xCam_Vehicle_Units select _lbs)) && (!(xCam_Loading)))} do
				{
					_unit = ((xCam_Vehicle_Units select _lbs) select _i);
					if(!(isNull _unit)) then
					{
						if(!(alive _unit)) then
						{
							if((lbsize 2001) >= _i) then {lbsetcolor[2001, _i, [1,0,0,1]]};
						}
						else
						{
							if((count (crew _unit)) > 0) then
							{
								if((lbsize 2001) >= _i) then {lbsetcolor[2001, _i, ((cXam_Color_Array select 8) select 0)]};
							}
							else
							{
								if((lbsize 2001) >= _i) then {lbsetcolor[2001, _i, ((cXam_Color_Array select 7) select 0)]};
							};
						};
					};
					_i = _i + 1;
				};
			};
		}
		else
		{
			_i = 0;
			if(format["%1",xCam_Group_Selected getVariable "isreduced"] in ["<null>","0"]) then
			{
				if((!(_count == (count (units xCam_Group_Selected)))) && (!(xCam_Loading))) then
				{
					if(!(_group == xCam_Group_Selected)) then
					{
						_count = (count (units xCam_Group_Selected));
						_group = xCam_Group_Selected;
					}
					else
					{
						_count = (count (units xCam_Group_Selected));lbclear 2001;_i = 0;
						for "_i" from 0 to ((units xCam_Group_Selected) - 1) do
						{
							_index = lbAdd [2001, format["%1",((units xCam_Group_Selected) select _i)]];
							lbSetData [2001, _index, ((units xCam_Group_Selected) select _i)];
							lbsetcolor[2001, _index, ((cXam_Color_Array select 7) select 0)];
							_type = (typeof ((units xCam_Group_Selected) select _i));_c = 0;
							for "_c" from 0 to ((count (xCam_Icon_Pool select 0)) - 1) do
							{
								if((((xCam_Icon_Pool select 0) select _c) select 0) == _type) then
								{
									lbSetPicture [2001, _index, (((xCam_Icon_Pool select 0) select _c) select 1)];
									lbSetPictureColor [2001, _index, ((cXam_Color_Array select 36) select 0)];
									lbSetTooltip [2001, _index, format["Type: %1 | Skill: %2 | Damage: %3 | Weapon: %4",_type,skill ((units xCam_Group_Selected) select _i),getdammage ((units xCam_Group_Selected) select _i),primaryWeapon ((units xCam_Group_Selected) select _i)]];_c = count (xCam_Icon_Pool select 0);
								};
							};
						};
						lbSetCurSel [2001, 0];
					};
				}
				else
				{
					while{((_i < count (units xCam_Group_Selected)) && (!(xCam_Loading)))} do
					{
						if(_i < count (units xCam_Group_Selected)) then
						{
							_unit = ((units xCam_Group_Selected) select _i);
							if(!(isNull _unit)) then
							{
								if(!(alive _unit)) then
								{
									lbsetcolor[2001, _i, [1,0,0,1]];
								}
								else
								{
									if(!(_unit == vehicle _unit)) then
									{
										lbsetcolor[2001, _i, ((cXam_Color_Array select 9) select 0)];
									}
									else
									{
										lbsetcolor[2001, _i, ((cXam_Color_Array select 7) select 0)];
									};
								};
								lbSetTooltip [2001, _i, format["Type: %1 | Skill: %2 | Damage: %3 | Weapon: %4",typeof _unit,skill _unit,getdammage _unit,primaryWeapon _unit]];
							};
						};
						_i = _i + 1;
					};
				};
			}
			else
			{
				if((lbCurSel 2001) > ((count (crew (vehicle (leader xCam_Group_Selected)))) - 1)) then
				{
					lbSetCurSel [2000, 0];
					_count = 1;
				}
				else
				{
					if((!(_count == (count (units xCam_Group_Selected)))) && (!(xCam_Loading))) then
					{
						if(!(_group == xCam_Group_Selected)) then
						{
							_count = (count (units xCam_Group_Selected));
							_group = xCam_Group_Selected;
						}
						else
						{
							_count = (count (units xCam_Group_Selected));lbclear 2001;_i = 0;
							while{_i < count (units xCam_Group_Selected)} do
							{
								_index = lbAdd [2001, format["%1",((units xCam_Group_Selected) select _i)]];
								lbSetData [2001, _index, ((units xCam_Group_Selected) select _i)];
								lbsetcolor[2001, _index, ((cXam_Color_Array select 7) select 0)];
								_type = (typeof ((units xCam_Group_Selected) select _i));_c = 0;
								while{_c < count (xCam_Icon_Pool select 0)} do
								{
									if((((xCam_Icon_Pool select 0) select _c) select 0) == _type) then
									{
										lbSetPicture [2001, _index, (((xCam_Icon_Pool select 0) select _c) select 1)];
										lbSetPictureColor [2001, _index, ((cXam_Color_Array select 36) select 0)];
										lbSetTooltip [2001, _index, format["Type: %1 | Skill: %2 | Damage: %3 | Weapon: %4",_type,skill ((units xCam_Group_Selected) select _i),getdammage ((units xCam_Group_Selected) select _i),primaryWeapon ((units xCam_Group_Selected) select _i)]];_c = count (xCam_Icon_Pool select 0);
									};
									_c = _c + 1;
								};
								_i = _i + 1;
							};
							lbSetCurSel [2001, 0];
						};
					}
					else
					{
						while{((_i < count (units xCam_Group_Selected)) && (!(xCam_Loading)))} do
						{
							if(_i < count (units xCam_Group_Selected)) then
							{
								_unit = ((units xCam_Group_Selected) select _i);
								if(!(isNull _unit)) then
								{
									if(!(alive _unit)) then
									{
										lbsetcolor[2001, _i, [1,0,0,1]];
									}
									else
									{
										if(!(_unit == vehicle _unit)) then
										{
											lbsetcolor[2001, _i, ((cXam_Color_Array select 9) select 0)];
										}
										else
										{
											lbsetcolor[2001, _i, ((cXam_Color_Array select 7) select 0)];
										};
									};
								};
							};
							_i = _i + 1;
						};
					};
				};
				
			};
			sleep 0.03;
		};
	}
	else
	{
		sleep 1;
	};
};