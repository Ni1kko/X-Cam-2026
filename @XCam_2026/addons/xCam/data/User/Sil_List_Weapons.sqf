//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_array","_i","_index","_entry"];

_mode = _this select 0;_array = [];_i = 0;_index = 0;_entry = "";

switch (_mode) do
{
	case 0:	{
				for "_i" from 0 to ((count allUnits) - 1) do
				{
					_entry = primaryWeapon (allUnits select _i);
					if((!(_entry == "")) && (!(_entry in _array))) then
					{
						_array pushback _entry;
					};
				};
			};
	case 1:	{
				
			};
	case 2:	{
				
			};
	case 3:	{
				
			};
	Default {};
};
_array