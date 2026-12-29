//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_configData","_configEntry","_i","_className","_array1","_array2","_simAllTypes","_icon"];

_i = 1;_array1 = [];_array2 = [];_simAllTypes = ["soldier","car","carx","tankX","tank","helicopterX","airplanex","ship","shipX","shipx","submarinex","UAVPilot"];_configEntry = "";_className = "";_icon = "";

_configData = configFile >> "CfgVehicles";

for "_i" from 1 to ((count _configData) - 1) do
{
	_configEntry = _configData select _i;
	if(isClass _configEntry) then
	{
		if(({getText(_configEntry >> "vehicleclass") == _x} count ["sounds", "mines"]) == 0) then
		{
			if(getNumber(_configEntry >> "scope") > 0) then
			{
				_simType = getText(_configEntry >> "simulation");
				if(_simType in _simAllTypes) then
				{
					_className = configname _configEntry;
					if(_className != "") then
					{
						if(_simType == "soldier") then
						{
							_icon = getText (configfile >> "CfgVehicleIcons" >> (getText (_configEntry >> "icon")));
							if((count (toArray(_icon))) > 0) then
							{
								if(!(((toArray(_icon)) select ((count (toArray(_icon))) - 4)) == 46)) then
								{
									_icon = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa";
								};
							}
							else
							{
								_icon = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa";
							};
							if(!(_className in _array1)) then
							{
								_array1 pushback _className;
								(xCam_Icon_Pool select 0) pushback [_className,_icon];
							};
						}
						else
						{
							_icon = getText(_configEntry >> "icon");
							if((count (toArray(_icon))) > 0) then
							{
								if(!(((toArray(_icon)) select ((count (toArray(_icon))) - 4)) == 46)) then
								{
									_icon = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa";
								};
							}
							else
							{
								_icon = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa";
							};
							if((count (toArray(_icon))) > 0) then
							{
								if(!(_className in _array2)) then
								{
									_array2 pushback _className;
									(xCam_Icon_Pool select 1) pushback [_className,_icon];
								};
							};
						};
					};
				};
			};
		};
	};
};