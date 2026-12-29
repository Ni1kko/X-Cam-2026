//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_index","_pic","_c","_type"];

_i = 0;_unit = objNull;_group = grpNull;_index = 0;_pic = "";_c = 0;_type = "";

if((!(xCam_Loading)) && (!(xCam_Searching))) then
{
	if((lbCurSel 2000) > 0) then
	{
		if(xCam_G_List == 6) then
		{
			_group = (xCam_Vehicle_Units select ((lbCurSel 2000) - 1));
			xCam_Debug_Group = [];
			lbclear 2001;
			while{_i < count _group} do
			{
				_index = lbAdd [2001, format["%1",(_group select _i)]];
				lbSetData [2001, _index, (_group select _i)];
				lbsetcolor[2001, _index, ((cXam_Color_Array select 7) select 0)];
				_i = _i + 1;
			};
			lbSetCurSel [2001, 0];
			{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018];
			
			xCam_Logic setposATL (getPosATL (_group select 0));
			xCam_Unit_Selected = (_group select 0);
			{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018];
		}
		else
		{
			_group = (xCam_ALL_Groups select ((lbCurSel 2000) - 1));
			lbclear 2001;
			xCam_Group_Selected = _group;xCam_Group_Temp = _group;
			if(!(_group in xCam_Debug_Group)) then {xCam_Debug_Group = [_group]};
			while{_i < count (units _group)} do
			{
				_index = lbAdd [2001, format["%1",((units _group) select _i)]];
				lbSetData [2001, _index, ((units _group) select _i)];
				lbsetcolor[2001, _index, ((cXam_Color_Array select 7) select 0)];
				_type = (typeof ((units _group) select _i));_c = 0;
				while{_c < count (xCam_Icon_Pool select 0)} do
				{
					if((((xCam_Icon_Pool select 0) select _c) select 0) == _type) then
					{
						lbSetPicture [2001, _index, (((xCam_Icon_Pool select 0) select _c) select 1)];
						lbSetPictureColor [2001, _index, ((cXam_Color_Array select 36) select 0)];
						lbSetTooltip [2001, _index, format["Type: %1 | Skill: %2 | Damage: %3 | Weapon: %4",_type,skill ((units _group) select _i),getdammage ((units _group) select _i),primaryWeapon ((units _group) select _i)]];_c = count (xCam_Icon_Pool select 0);
					};
					_c = _c + 1;
				};
				_i = _i + 1;
			};
			lbSetCurSel [2001, 0];
			{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018];
		};
	}
	else
	{
		xCam_Debug_Group = [];xCam_Loading = true;
		xCam_Logic setposATL (getPosATL xCam_Unit_Selected);xCam_Unit_Selected = xCam_Logic;
		if(xCam_nMode == 1) then
		{
			if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
			{
				_group = xCam_Group_Temp;
				lbclear 2001;
				if(!(_group in xCam_Debug_Group)) then {xCam_Debug_Group = [_group]};
				while{_i < count (units _group)} do
				{
					_index = lbAdd [2001, format["%1",((units _group) select _i)]];
					lbSetData [2001, _index, ((units _group) select _i)];
					lbsetcolor[2001, _index, [1,1,1,0.5]];
					_type = (typeof ((units _group) select _i));_c = 0;
					while{_c < count (xCam_Icon_Pool select 0)} do
					{
						if((((xCam_Icon_Pool select 0) select _c) select 0) == _type) then
						{
							lbSetPicture [2001, _index, (((xCam_Icon_Pool select 0) select _c) select 1)];
							lbSetPictureColor [2001, _index, ((cXam_Color_Array select 36) select 0)];
							lbSetTooltip [2001, _index, format["Type: %1 | Skill: %2 | Damage: %3 | Weapon: %4",_type,skill ((units _group) select _i),getdammage ((units _group) select _i),primaryWeapon ((units _group) select _i)]];_c = count (xCam_Icon_Pool select 0);
						};
						_c = _c + 1;
					};
					_i = _i + 1;
				};
				lbSetCurSel [2001, 0];
				{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018];
			}
			else
			{
				{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018];
				sleep 0.2;
				{lbclear _x} foreach [2001,2002];
			};
		}
		else
		{
			{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018];
			sleep 0.2;
			{lbclear _x} foreach [2001,2002];
		};
		xCam_Loading = false;
	};
	xCam_Last_GroupID = (lbCurSel 2000);
	ctrlSetText[1016, format[" Units: %1",(lbsize 2001)]];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
};