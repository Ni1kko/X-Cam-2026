//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	[
			"_configData","_configEntry","_i","_classVeh","_nameVeh","_simType","_simAllTypes","_index","_isDB","_dbDel",
			"_array","_mode","_data","_array1","_id","_name","_file","_dispName","_model","_c","_entry","_cData"
		];

_mode = _this select 0;_i = 1;_array1 = [];_id = 0;_index = "";_name = "";_model = "";_c = 0;_entry = "";_cData = [];
_dispName = "";_simAllTypes = [];_simType = "";_nameVeh = "";_classVeh = "";_configEntry = [];_isDB = false;_dbDel = false;

_file = [["Library_Obj","_xCamLibraryObjects"],["Library_Veh","_xCamLibraryVehicles"]];

_array =	[
				["Emitters","Locations","Sides","Modules","Backpacks","Weapons (Launchers)","Weapons (Primary)","Weapons (Handguns)","Items (Vests)","Items (Headgear)","Intel","Explosives"],
				["Emitters","Locations","Sides","Modules","Misc","Objects","Ammo","Backpacks","Objects (Signs)","Wrecks","Structures (Infrastructure)","Structures","Objects (Sea)","Objects (Training)","Tents","Objects (Construction)","Men (ARMY)","Men (RACS)","Men (SLA)"]
			];
			
_data = 	[
				["house","thing","thingx","thingX","thingeffect","flagcarrier","fire","fountain","vasi","church"],
				["soldier","car","carx","tankX","tank","helicopterX","airplanex","ship","shipX","shipx","submarinex","UAVPilot"]
			];

_configData = configFile >> "CfgVehicles";

while {_i < count _configData} do
{
	_configEntry = _configData select _i;
	if(isClass _configEntry) then
	{
		if(({getText(_configEntry >> "vehicleclass") == _x} count ["sounds", "mines"]) == 0) then
		{
			if(getNumber(_configEntry >> "scope") >= 0) then
			{
				_simType = getText(_configEntry >> "simulation");
				_simAllTypes = (_data select _mode);
				if(_simType in _simAllTypes) then
				{
					_classVeh = getText(_configEntry >> "vehicleClass");
					_nameVeh = getText(configFile >> "CfgVehicleClasses" >> _classVeh >> "displayName");
					if((_nameVeh != "") && (!(_nameVeh in _array1)) && (!(_nameVeh in (_array select _mode)))) then
					{
						_array1 set [(count _array1),_nameVeh];
						_index = lbAdd [5105, format["%1",_nameVeh]];
						lbSetData [5105, _index, format["%1",_nameVeh]];
						lbsetcolor[5105, _index, ((cXam_Color_Array select 7) select 0)];
						lbSetTooltip [5105, _index, format["%1",_nameVeh]];
						lbSetPicture [5105, _index, "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
						lbSetPictureColor [5105, _index, ((cXam_Color_Array select 36) select 0)];
						ctrlsettext[5102, format[" Please wait >>> searching classes >>> %1",_nameVeh]];
						if((ctrlText 5111) == "Rebuild") then
						{
							if(_nameVeh in xCam_Library_Filter) then
							{
								lbsetcolor[5105, _index, ((cXam_Color_Array select 9) select 0)];
							};
						};
					};
				};
			};
		};
	};
	_i = _i + 1;
};
if((ctrlText 5111) == "Rebuild") then
{
	[0,_array1] spawn xCam_fRebuildFilter;
};