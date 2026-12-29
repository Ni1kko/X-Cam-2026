//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_mode"];

_mode = _this select 0;

if(_mode == 0) then
{
	if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
	{
		xCam_Unit_Temp unassignItem "NVGoggles";
		xCam_Unit_Temp removeItem "NVGoggles";
		xCam_Unit_Temp removePrimaryWeaponItem "acc_pointer_IR";
		xCam_Unit_Temp addPrimaryWeaponItem "acc_flashlight"; 
		xCam_Unit_Temp enableGunLights "forceon";
	}
	else
	{
		xCam_Unit_Selected unassignItem "NVGoggles";
		xCam_Unit_Selected removeItem "NVGoggles";
		xCam_Unit_Selected removePrimaryWeaponItem "acc_pointer_IR";
		xCam_Unit_Selected addPrimaryWeaponItem "acc_flashlight"; 
		xCam_Unit_Selected enableGunLights "forceon";
	};
}
else
{
	if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
	{
		{
			_x unassignItem "NVGoggles";
			_x removeItem "NVGoggles";
			_x removePrimaryWeaponItem "acc_pointer_IR";
			_x addPrimaryWeaponItem "acc_flashlight";
		}	foreach units xCam_Group_Temp;
		xCam_Group_Temp enableGunLights "forceon";
	}
	else
	{
		{
			_x unassignItem "NVGoggles";
			_x removeItem "NVGoggles";
			_x removePrimaryWeaponItem "acc_pointer_IR";
			_x addPrimaryWeaponItem "acc_flashlight";
		}	foreach units xCam_Group_Selected;
		xCam_Group_Selected enableGunLights "forceon";
	};
};