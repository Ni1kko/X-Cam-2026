//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_value"];

_value = _this select 0;

if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
{
	xCam_Unit_Temp removeWeapon (primaryWeapon xCam_Unit_Temp);
	xCam_Unit_Temp addWeapon _value;
	if(count (getArray(configFile >> "cfgWeapons" >> _value >> "muzzles")) > 1) then
	{
		xCam_Unit_Temp selectWeapon ((getArray(configFile >> "cfgWeapons" >> _value >> "muzzles")) select 0);
	}
	else
	{
		xCam_Unit_Temp selectWeapon _value;
	};
}
else
{
	xCam_Unit_Selected removeWeapon (primaryWeapon xCam_Unit_Selected);
	xCam_Unit_Selected addWeapon _value;
	if(count (getArray(configFile >> "cfgWeapons" >> _value >> "muzzles")) > 1) then
	{
		xCam_Unit_Selected selectWeapon ((getArray(configFile >> "cfgWeapons" >> _value >> "muzzles")) select 0);
	}
	else
	{
		xCam_Unit_Selected selectWeapon _value;
	};
};