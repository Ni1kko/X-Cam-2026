//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_configData","_configEntry","_i","_className","_array1","_array2","_simAllTypes","_icon","_index","_cfgs","_c"];

_i = 1;_array1 = [];_array2 = [];_configEntry = "";_className = "";_icon = "";_pic = "";_index = 0;_c = 0;_cfgs = ["CfgVehicles","CfgWeapons","CfgMagazines"];

lbclear 4305;

while{_c < count _cfgs} do
{
	_configData = configFile >> (_cfgs select _c);
	for [{_i = 1},{_i < count _configData},{_i = _i + 1}] do
	{
		_configEntry = _configData select _i;
		if(isClass _configEntry) then
		{
			_className = configname _configEntry;
			if(_className != "") then
			{
				_icon = getText(_configEntry >> "icon");
				_pic = getText(_configEntry >> "picture");
				if((count (toArray(_icon))) > 0) then
				{
					if(((toArray(_icon)) select ((count (toArray(_icon))) - 4)) == 46) then
					{
						if(!(_icon in _array2)) then
						{
							_array2 pushback _icon;
							_index = lbAdd [4305, _icon];lbSetData [4305, _index, _icon];
							lbSetPicture [4305, _index, _icon];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
						};
					};
				};
				if((count (toArray(_pic))) > 0) then
				{
					if(((toArray(_pic)) select ((count (toArray(_pic))) - 4)) == 46) then
					{
						if(!(_pic in _array2)) then
						{
							_array2 pushback _pic;
							_index = lbAdd [4305, _pic];lbSetData [4305, _index, _pic];
							lbSetPicture [4305, _index, _pic];lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
						};
					};
				};
			};

		};
	};
	_c = _c + 1;
};
lbSetCurSel [4305,0];