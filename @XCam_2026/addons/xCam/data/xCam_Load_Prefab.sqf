//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_unit","_group","_type","_c","_configData","_configEntry","_className","_icon","_model"];

_i = 0;_unit = objNull;_group = grpNull;_type = "";_c = 0;_configData = "";_configEntry = "";_className = "";_icon = "";_model = "";

if(xCam_nMode == 3) then
{
	if((ctrlText 4102) == "Prefabs") then
	{
		if((lbCurSel 4105) > 0) then
		{
			if(!(xCam_Unit_Selected == xCam_Logic)) then {[0,57,0,0,0,1,0] spawn xCam_fKeyControl};
		}
		else
		{
			
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	