//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	[
			"_configData","_configEntry","_i","_classVeh","_nameVeh","_simType","_simAllTypes","_index","_c","_e","_strM","_s","_o","_isDel","_dbDel",
			"_array","_mode","_data","_array1","_array2","_id","_entry","_d","_name","_file","_className","_pic","_icon","_dispName","_faction","_model","_prev","_temp"
		];

_mode = _this select 0;_i = 1;_array1 = [];_array2 = [];_id = 0;_entry = "";_index = "";_c = 0;_d = 0;_e = 0;_name = "";_temp = [];_model = "";_strM = "";_s = 0;_o = 0;
_className = "";_pic = "";_icon = "";_dispName = "";_faction = "";_prev = "";_simAllTypes = [];_simType = "";_nameVeh = "";_classVeh = "";_configEntry = [];_dbDel = true;

_file = [["Library_Obj","_xCamLibraryObjects"],["Library_Veh","_xCamLibraryVehicles"]];

_array =	[
				["Emitters","Locations","Sides","Modules","Backpacks","Weapons (Launchers)","Weapons (Primary)","Weapons (Handguns)","Items (Vests)","Items (Headgear)","Intel","Explosives"],
				["Emitters","Locations","Sides","Modules","Misc","Objects","Ammo","Backpacks","Objects (Signs)","Wrecks","Structures (Infrastructure)","Structures","Objects (Sea)","Objects (Training)","Tents","Objects (Construction)","Men (ARMY)","Men (RACS)","Men (SLA)"]
			];
			
_data = 	[
				["house","thing","thingx","thingX","thingeffect","flagcarrier","fire","fountain","vasi","church"],
				["soldier","car","carx","tankX","tank","helicopterrtd","airplanex","ship","shipX","shipx","submarinex","UAVPilot"]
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
				_className = configname _configEntry;
				_classVeh = getText(_configEntry >> "vehicleClass");
				_nameVeh = getText(configFile >> "CfgVehicleClasses" >> _classVeh >> "displayName");
				_simType = getText(_configEntry >> "simulation");
				_pic = getText(_configEntry >> "icon");
				_icon = getText (configfile >> "CfgVehicleIcons" >> (getText (_configEntry >> "icon")));
				_dispName = getText(_configEntry >> "displayName");
				_faction = getText(_configEntry >> "faction");
				_model = getText(_configEntry >> "model");
				_simAllTypes = (_data select _mode);
				if(_simType in _simAllTypes) then
				{
					if((_dispName != "") && (_nameVeh != "") && (_model != "") && (!(_nameVeh in (_array select _mode)))) then 
					{
						if(!(["'", _dispName, false] call BIS_fnc_inString)) then
						{
							_strM = toArray(_model);
							if(!(_model in ["\A3\Weapons_f\dummyweapon.p3d","\A3\Weapons_f\empty.p3d","\core\default\default.p3d","bmp"])) then
							{
								if(!(46 in _strM)) then {_model = format["%1.p3d",_model]};
								if((count (toArray(_pic))) > 0) then {if(!(((toArray(_pic)) select ((count (toArray(_pic))) - 4)) == 46)) then {_prev = ""} else {_prev = _pic}} else {_prev = ""};
								if(_prev == "") then {if((count (toArray(_icon))) > 0) then {if(!(((toArray(_icon)) select ((count (toArray(_icon))) - 4)) == 46)) then {_prev = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"} else {_prev = _icon}} else {_prev = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"}};
								_array2 = [_className,_nameVeh,_faction,_dispName,_prev,_model];
								if(!(_nameVeh in _array1)) then
								{
									_array1 set [(count _array1),_nameVeh];
									call compile format["dat%1 = []",_c];
									call compile format["dat%1 set [(count dat%1),_className]",_c];
									call compile format["xcam%1 = %2",_className,_array2];
									ctrlSetText[1050, format["Sorting classes ... %1",_nameVeh]];
									if(count _this > 1) then {ctrlSetText[1504, format["Saving classes ... %1",_nameVeh]]};
									_c = _c + 1;
									sleep 0.001;
								}
								else
								{
									_id = (_array1 find _nameVeh);
									if(_id >= 0) then
									{
										if(!(call compile format["_className in dat%1",_id])) then
										{
											if(!(["base", str(_className), false] call BIS_fnc_inString)) then
											{
												call compile format["dat%1 set [(count dat%1),_className]",_id];
												call compile format["xcam%1 = %2",_className,_array2];
											};
										};
									};
								};
							};
						};
					};
				};
			};
		};
	};
	_i = _i + 1;
};

for "_d" from 0 to ((count _array1) - 1) do
{
	_name = (_array1 select _d);
	_data = call compile format["dat%1",_d];_e = 0;
	_entry = [format["xCam\%1\%2",((_file select _mode) select 0),((_file select _mode) select 1)], ((_file select _mode) select 1), format["idx_%1",_d], [_name,(count _data)]] call iniDB_write;
	if(_mode == 0) then {_entry = ["xCam\xCamSettings", "Class_Filter", format["idx_%1",_d], _name] call iniDB_write;xCam_Class_Filter pushback _name};
	for "_e" from 0 to ((count _data) - 1) do
	{
		_index = call compile format["xcam%1",(_data select _e)];
		_entry = [format["xCam\%1\%2",((_file select _mode) select 0),_name], _name, format["idx_%1",_e], _index] call iniDB_write;
		call compile format["xcam%1 = nil",(_data select _e)];
		_s = _s + 1;
	};
	ctrlSetText[2027, format[" Rebuild object library ... %1",_s]];
	call compile format["dat%1 = nil",_d];
	ctrlSetText[1050, format["Saving library ... %1",(_array1 select _d)]];
	if(count _this > 1) then {ctrlSetText[1504, format["Saving library ... %1",(_array1 select _d)]]};
	sleep 0.001;
};
if(_mode == 0) then {[68,20,_s] spawn xCam_fMessageBox};