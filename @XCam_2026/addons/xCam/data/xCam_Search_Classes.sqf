//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	[
			"_configData","_configEntry","_i","_classVeh","_nameVeh","_simType","_simAllTypes","_index","_c","_e","_strM","_string","_f",
			"_mode","_data","_array1","_array2","_id","_entry","_d","_name","_className","_pic","_icon","_dispName","_faction","_model","_prev"
		];

_mode = _this select 0;_string = _this select 1;_i = 1;_array1 = [];_array2 = [];_id = 0;_entry = "";_index = "";_c = 0;_d = 0;_e = 0;_name = "";_model = "";_strM = "";_f = 0;
_className = "";_pic = "";_icon = "";_dispName = "";_faction = "";_prev = "";_simAllTypes = [];_simType = "";_nameVeh = "";_classVeh = "";_configEntry = [];_searchStrg = "";

_simAllTypes = 	["house","thing","thingx","thingX","thingeffect","flagcarrier","fire","fountain","vasi","church"];

_configData = configFile >> "CfgVehicles";

for "_i" from 1 to ((count _configData) - 1) do
{
	_configEntry = _configData select _i;
	if(xCam_File_Load) then
	{
		if(isClass _configEntry) then
		{
			if(({getText(_configEntry >> "vehicleclass") == _x} count ["sounds", "mines"]) == 0) then
			{
				_className = configname _configEntry;_f = 0;
				_classVeh = getText(_configEntry >> "vehicleClass");
				_nameVeh = getText(configFile >> "CfgVehicleClasses" >> _classVeh >> "displayName");
				_simType = getText(_configEntry >> "simulation");
				_pic = getText(_configEntry >> "icon");
				_icon = getText (configfile >> "CfgVehicleIcons" >> (getText (_configEntry >> "icon")));
				_dispName = getText(_configEntry >> "displayName");
				_model = getText(_configEntry >> "model");
				if(_mode == 0) then {_searchStrg = _dispName} else {if(_mode == 1) then {_searchStrg = _className} else {_searchStrg = _model}};
				ctrlSetText[1504, str(_className)];
				_simType = getText(_configEntry >> "simulation");
				if(_simType in _simAllTypes) then
				{
					if(!(_searchStrg == "")) then 
					{
						_strM = toArray(_model);
						if(46 in _strM) then
						{
							if([_string, _searchStrg, false] call BIS_fnc_inString) then
							{
								if((count (toArray(_pic))) > 0) then {if(!(((toArray(_pic)) select ((count (toArray(_pic))) - 4)) == 46)) then {_prev = ""} else {_prev = _pic}} else {_prev = ""};
								if(_prev == "") then {if((count (toArray(_icon))) > 0) then {if(!(((toArray(_icon)) select ((count (toArray(_icon))) - 4)) == 46)) then {_prev = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"} else {_prev = _icon}} else {_prev = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"}};
								_index = lbAdd [4405, _className];lbSetData [4405, _index, format["%1",[_className,_prev,_model]]];
								lbSetPicture [4405, _index, _prev];
								lbSetPictureColor [4405, _index, ((cXam_Color_Array select 36) select 0)];
								lbSetTooltip [4405, _index, format["%1",[_className,_dispName,_prev,_model]]];
								ctrlSetText[1504, str(_className)];
							};
						};
					};
				};
			};
		};
	}
	else
	{
		_i = (count _configData);
	};
};
[106,1,((lbsize 4405) - 1)] spawn xCam_fMessageBox;