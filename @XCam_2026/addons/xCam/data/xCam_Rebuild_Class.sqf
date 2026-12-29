//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	[
			"_configData","_configEntry","_i","_classVeh","_nameVeh","_simType","_simAllTypes","_index","_c","_e","_strM","_s","_o","_isDel","_dbDel","_isDB","_action","_sDat",
			"_array","_mode","_data","_array1","_array2","_id","_entry","_d","_name","_file","_className","_pic","_icon","_dispName","_faction","_model","_prev","_temp","_save","_string"
		];

_string = format["%1",_this select 0];_mode = _this select 1;_i = 0;_array1 = [];_array2 = [];_id = 0;_entry = "";_index = "";_c = 0;_d = 0;_e = 0;_name = "";_temp = [];_model = "";_strM = "";_s = 0;_o = 0;_isDB = false;_sDat = [];
_className = "";_pic = "";_icon = "";_dispName = "";_faction = "";_prev = "";_simAllTypes = [];_simType = "";_nameVeh = "";_classVeh = "";_configEntry = [];_dbDel = false;_action = false;_save = "";

_file 	= 	["Library_Obj","_xCamLibraryObjects"];
_array 	=	["Emitters","Locations","Sides","Modules","Backpacks","Weapons (Launchers)","Weapons (Primary)","Weapons (Handguns)","Items (Vests)","Items (Headgear)","Intel","Explosives"];
_data 	= 	["house","thing","thingx","thingX","thingeffect","flagcarrier","fire","fountain","vasi","church"];

_configData = format["getText(configFile >> 'CfgVehicleClasses' >> getText(_x >> 'vehicleClass') >> 'displayName') == '%1'",_string] configClasses (configFile >> "CfgVehicles");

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
				if(_simType in _data) then
				{
					if((_dispName != "") && (_nameVeh != "") && (_model != "") && (!(_nameVeh in _array))) then 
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
									_strM = [_model] call xCam_fGetModel;
									_save = ["xCam\xCamP3D", _strM, "_val", [_className,_prev,_model]] call iniDB_write;
									_e = ((call compile format["(count dat%1)",_c]) - 1);_d = _d + 1;
									_entry = [format["xCam\Library_Obj\%1",_nameVeh], _nameVeh, format["idx_%1",_e], _array2] call iniDB_write;
									ctrlSetText[1504, format["%1",_model]];
									_c = _c + 1;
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
												_strM = [_model] call xCam_fGetModel;
												_entry = ["xCam\xCamP3D", _strM, "_val", "STRING"] call iniDB_read;
												if(str(inidb_errno) == "true") then
												{
													_dbDel = ["xCam\xCamP3D", _strM] call iniDB_deletesection;
												};
												_save = ["xCam\xCamP3D", _strM, "_val", [_className,_prev,_model]] call iniDB_write;
												_e = ((call compile format["(count dat%1)",_id]) - 1);_d = _d + 1;
												_entry = [format["xCam\Library_Obj\%1",_nameVeh], _nameVeh, format["idx_%1",_e], _array2] call iniDB_write;
												ctrlSetText[1504, format["%1",_model]];
												ctrlSetText[2027, format[" Rebuild class %1 ... %2",_string,_d]];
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

_e = 0;xCam_Button_Action = 0;
while{_e < count _array1} do
{
	call compile format["dat%1 = nil",_e];
	_e = _e + 1;
};
if(_mode == 0) then
{
	_entry = ["xCam\Library_Obj\_xCamLibraryObjects", "_xCamLibraryObjects", format["idx_%1",((count xCam_Library_Filter) - 1)], [_string,_d]] call iniDB_write;
	_entry = ["xCam\xCamSettings", "Class_Filter", format["idx_%1",((count xCam_Library_Filter) - 1)], _string] call iniDB_write;xCam_Class_Filter pushback _string;
};
[68,1,_d] spawn xCam_fMessageBox;