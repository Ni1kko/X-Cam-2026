//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_array","_i","_index"];

_mode = _this select 0;_array = [];_i = 0;_index = 0;

switch (_mode) do
{
	case 0:	{
				lbclear 2040;
				_array = (weapons xCam_Unit_Selected);
				for "_i" from 0 to ((count _array) - 1) do
				{
					_index = lbAdd [2040, format["%1",(_array select _i)]];
					lbSetData [2040, _index, format["%1",(_array select _i)]];
					lbsetcolor[2040, _index, ((cXam_Color_Array select 7) select 0)];
					//lbSetPicture [2040, _index, _data];
					lbSetTooltip [2040, _index, format["%1",(_array select _i)]];
				};
				lbSetCurSel [2040, 0];
			};
	case 1:	{
				lbclear 2040;
				_array = (magazines xCam_Unit_Selected);
				for "_i" from 0 to ((count _array) - 1) do
				{
					_index = lbAdd [2040, format["%1",(_array select _i)]];
					lbSetData [2040, _index, format["%1",(_array select _i)]];
					lbsetcolor[2040, _index, ((cXam_Color_Array select 7) select 0)];
					//lbSetPicture [2040, _index, _data];
					lbSetTooltip [2040, _index, format["%1",(_array select _i)]];
				};
				lbSetCurSel [2040, 0];
			};
	case 2:	{
				lbclear 2040;
				_array = (weaponsitems xCam_Unit_Selected);
				for "_i" from 0 to ((count _array) - 1) do
				{
					_index = lbAdd [2040, format["%1",(_array select _i)]];
					lbSetData [2040, _index, format["%1",(_array select _i)]];
					lbsetcolor[2040, _index, ((cXam_Color_Array select 7) select 0)];
					//lbSetPicture [2040, _index, _data];
					lbSetTooltip [2040, _index, format["%1",(_array select _i)]];
				};
				lbSetCurSel [2040, 0];
			};
	case 3:	{
				lbclear 2040;
				_array = (waypoints (group xCam_Unit_Selected));
				for "_i" from 0 to ((count _array) - 1) do
				{
					_index = lbAdd [2040, format["%1",(_array select _i)]];
					lbSetData [2040, _index, format["%1",(_array select _i)]];
					lbsetcolor[2040, _index, ((cXam_Color_Array select 7) select 0)];
					//lbSetPicture [2040, _index, _data];
					lbSetTooltip [2040, _index, format["%1 | %2 | %3 | %4",waypointBehaviour [xCam_Group_Selected,(lbCurSel 2040)],waypointCombatMode [xCam_Group_Selected,(lbCurSel 2040)],waypointSpeed [xCam_Group_Selected,(lbCurSel 2040)],waypointType [xCam_Group_Selected,(lbCurSel 2040)]]];
				};
				lbSetCurSel [2040, 0];
			};
	Default {};
};