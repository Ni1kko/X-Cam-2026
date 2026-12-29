//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_unit","_group","_fObj","_color"];

_unit = objNull;_group = grpNull;_fObj = [];
_color = (((cXam_Color_Array select 21) select 0) + ((cXam_Color_Array select 22) select 0) + ((cXam_Color_Array select 23) select 0));

while{xCam_Map_Visible && dialog} do
{
	_fObj = (nearestObjects [[(xCam_Map_Pos select 0),(xCam_Map_Pos select 1),0], ["MAN","TANK","StaticWeapon","CAR","AIR","SHIP"], 25]);
	if(count _fObj > 0) then
	{
		if(!((format["%1",typeof (_fObj select 0)]) in xCam_Bad_Objects)) then
		{
			if(count (crew (_fObj select 0)) > 0) then
			{
				_unit = (vehicle ((crew (_fObj select 0)) select 0));
				_group = (group _unit);
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000) ctrlSetTooltip format["%1 // Alive: %2",_group,({(alive _x)} count (units _group))];
			}
			else
			{
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000) ctrlSetTooltip format["X: %1 | Y: %2 | A: %3",(xCam_Map_Pos select 0),(xCam_Map_Pos select 1),getTerrainHeightASL [(xCam_Map_Pos select 0),(xCam_Map_Pos select 1)]];
			};
		}
		else
		{
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000) ctrlSetTooltip format["X: %1 // Y: %2",(xCam_Map_Pos select 0),(xCam_Map_Pos select 1)];
		};
	}
	else
	{
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000) ctrlSetTooltip format["X: %1 // Y: %2",(xCam_Map_Pos select 0),(xCam_Map_Pos select 1)];
	};
	sleep 0.3;
};