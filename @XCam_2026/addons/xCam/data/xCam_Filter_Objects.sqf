//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_i","_a","_array","_entry","_index","_text","_r","_c","_d"];

_mode = _this select 0;_text = _this select 1;_array = [];_i = 0;_a = 0;_entry = "";_index = 0;_r = 0;_c = 0;_d = 0;
ctrlSetText[4102, _text];lbclear 4105;_index = lbAdd [4105, ""];lbSetData [4105, _index, ""];

if(count xCam_Filter_Arrays > 0) then
{
	while{_a < count xCam_Filter_Arrays} do
	{
		call compile format["%1 = nil",(xCam_Filter_Arrays select _a)];
		_a = _a + 1;
	};
	xCam_Filter_Arrays = [];
};
switch (_mode) do
{
	case 1:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					if(!(format["%1",(typeof _x)] in _array)) then
					{
						_array pushback format["%1",(typeof _x)];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1",(typeof _x)];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	case 2:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					if(!(format["%1",(round((direction _x) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))] in _array)) then
					{
						_array pushback format["%1",(round((direction _x) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1",(round((direction _x) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	case 3:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					if(!(format["%1%2",(round(((position _x) select 0) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1)),(round(((position _x) select 1) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))] in _array)) then
					{
						_array pushback format["%1%2",(round(((position _x) select 0) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1)),(round(((position _x) select 1) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1%2",(round(((position _x) select 0) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1)),(round(((position _x) select 1) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	case 4:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					if(!(format["%1",(round(((getPosATL _x) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))] in _array)) then
					{
						_array pushback format["%1",(round(((getPosATL _x) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1",(round(((getPosATL _x) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	case 5:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					if(!(format["%1",(round(((getPosASL _x) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))] in _array)) then
					{
						_array pushback format["%1",(round(((getPosASL _x) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1",(round(((getPosASL _x) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	case 6:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					if(!(format["%1",(round(((boundingBoxReal _x select 1) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))] in _array)) then
					{
						_array pushback format["%1",(round(((boundingBoxReal _x select 1) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1",(round(((boundingBoxReal _x select 1) select 2) * ((xCam_Filter_Resolution) select 1)) / ((xCam_Filter_Resolution) select 1))];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	case 7:	{
				xCam_Filter_Objects = xCam_Selected_Objects;
				{
					_d = round(random (xCam_Random_Groups - 1));
					if(!(format["%1",_d] in _array)) then
					{
						_array pushback format["%1",_d];
						call compile format["xCam_Filter_%1 = [_x]",(count _array)];
						if(!(format["xCam_Filter_%1",(count _array)] in xCam_Filter_Arrays)) then {xCam_Filter_Arrays pushback format["xCam_Filter_%1",(count _array)]};
					}
					else
					{
						_r = _array find format["%1",_d];
						if(_r >= 0) then {call compile format["xCam_Filter_%1 pushback _x",(_r + 1)]};
					};
					
				}	foreach xCam_Selected_Objects;
				for "_i" from 0 to ((count _array) - 1) do
				{
					_c = (count (call compile format["xCam_Filter_%1",(_i + 1)]));
					_index = lbAdd [4105, format["%1 (%2)",(_array select _i),_c]];lbSetData [4105, _index, (_array select _i)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_array select _i)];
				};
			};
	default	{};
};