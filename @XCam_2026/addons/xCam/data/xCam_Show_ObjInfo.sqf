//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_index","_color","_pl","_bbv","_entry","_isDB"];

_obj = objNull;_index = 0;_color = ((cXam_Color_Array select 7) select 0);_pl = "";_bbv = xCam_BB_Values;_entry = "";_isDB = false;

//if(!(ctrlenabled 4217)) then {ctrlshow [4217, true];ctrlenable [4217, true];ctrlshow [4205, false];ctrlenable [4205, false]};

if((!(xCam_Unit_Selected == xCam_Logic)) && (!(isNull xCam_Unit_Selected))) then
{
	_obj = xCam_Unit_Selected;
}
else
{
	if(!(isNull xCam_Ref_Obj)) then
	{
		_obj = xCam_Ref_Obj;
	} 
	else 
	{
		if(!(isNull xCam_Mouse_Object)) then
		{
			_obj = xCam_Mouse_Object;
		} 
		else 
		{
			if(count xCam_Selected_Objects > 0) then
			{
				_obj = (xCam_Selected_Objects select 0);
			}
			else
			{
				if(count xCam_Selected_Objects == 0) then
				{
					if(!(isNull xCam_Nearest_Object)) then
					{
						_obj = xCam_Nearest_Object;_bbv = [1,1,1,0,0];
						_isDB = "xCam\xCamObjects" call iniDB_exists;
						if(_isDB) then
						{
							_entry = ["xCam\xCamObjects", format["%1",(typeof _obj)], "val", "STRING"] call iniDB_read;
							if(str(inidb_errno) == "true") then
							{
								_bbv = (call compile _entry);
							};
						};
					};
				};
			};
		};
	};
};
	
if((ctrlText 4202) == "Object info") then
{
	if(xCam_Object_Refresh) then
	{
		lbclear 4217;
		if(!(isNull _obj)) then
		{
			_color = ((cXam_Color_Array select 7) select 0);
			_index = lbAdd [4217, format["T : %1",if((typeof _obj) == "") then {_obj} else {typeof _obj}]];lbSetData [4217, _index, "1"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "Type of selected object"];
			_index = lbAdd [4217, format["P : %1",(_obj getvariable "xCamProName")]];lbSetData [4217, _index, "2"];if(!(format["%1",(_obj getvariable "xCamProName")] == "<null>")) then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, [1,0,0,1]]};lbSetTooltip [4217, _index, "Saved project name"];
			_index = lbAdd [4217, format["G : %1",(_obj getvariable "xCamPreId")]];lbSetData [4217, _index, "3"];if(!(format["%1",(_obj getvariable "xCamPreId")] == "<null>")) then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, [1,0,0,1]]};lbSetTooltip [4217, _index, "Saved object group ID"];
			_index = lbAdd [4217, ""];lbSetData [4217, _index, "0"];
			_index = lbAdd [4217, format["X : %1",((getPosATL _obj) select 0)]];lbSetData [4217, _index, "4"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "Object position X"];
			_index = lbAdd [4217, format["Y : %1",((getPosATL _obj) select 1)]];lbSetData [4217, _index, "5"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "Object position Y"];
			_index = lbAdd [4217, format["Z : %1",((getPosATL _obj) select 2)]];lbSetData [4217, _index, "6"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "Object position Z"];
			_index = lbAdd [4217, format["D : %1",(direction _obj)]];lbSetData [4217, _index, "7"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "Object orientation"];
			_index = lbAdd [4217, format["A : %1  [%2]",((getPosASL _obj) select 2),if(!((_obj getvariable "xCamAslVal") == "-100")) then {"On"} else {"Off"}]];lbSetData [4217, _index, "8"];if(format["%1",(_obj getvariable "xCamAslVal")] == "<null>") then {lbsetcolor[4217, _index, [1,0,0,1]]} else {if((_obj getvariable "xCamAslVal") == "-100") then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]}};lbSetTooltip [4217, _index, "Object position ASL (ASL mode)"];
			_index = lbAdd [4217, format["S : %1",(_obj getvariable "xCamScaleVal")]];lbSetData [4217, _index, "9"];if(format["%1",(_obj getvariable "xCamScaleVal")] == "<null>") then {lbsetcolor[4217, _index, [1,0,0,1]]} else {if((_obj getvariable "xCamScaleVal") == "1") then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]}};lbSetTooltip [4217, _index, "Random scaling value"];
			_index = lbAdd [4217, format["P : %1",((call compile (_obj getvariable "xCamPitchVal")) select 0)]];lbSetData [4217, _index, "10"];if(format["%1",(_obj getvariable "xCamPitchVal")] == "<null>") then {lbsetcolor[4217, _index, [1,0,0,1]]} else {if(((call compile (_obj getvariable "xCamPitchVal")) select 0) == 0) then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]}};lbSetTooltip [4217, _index, "Random pitch value"];
			_index = lbAdd [4217, format["B : %1",((call compile (_obj getvariable "xCamPitchVal")) select 1)]];lbSetData [4217, _index, "11"];if(format["%1",(_obj getvariable "xCamPitchVal")] == "<null>") then {lbsetcolor[4217, _index, [1,0,0,1]]} else {if(((call compile (_obj getvariable "xCamPitchVal")) select 1) == 0) then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]}};lbSetTooltip [4217, _index, "Random bank value"];
			_index = lbAdd [4217, format["L : %1",(_obj getvariable "xCamSlopeVal")]];lbSetData [4217, _index, "12"];if(format["%1",(_obj getvariable "xCamSlopeVal")] == "<null>") then {lbsetcolor[4217, _index, [1,0,0,1]]} else {if((_obj getvariable "xCamSlopeVal") == "1") then {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]} else {lbsetcolor[4217, _index, _color]}};lbSetTooltip [4217, _index, "Object slope behaviour"];
			_index = lbAdd [4217, ""];lbSetData [4217, _index, "0"];
			_index = lbAdd [4217, format["Bx : %1",((boundingBoxReal _obj select 1) select 0)]];lbSetData [4217, _index, "13"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "BoundingBox size X"];
			_index = lbAdd [4217, format["By : %1",((boundingBoxReal _obj select 1) select 1)]];lbSetData [4217, _index, "14"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "BoundingBox size Y"];
			_index = lbAdd [4217, format["Bz : %1",((boundingBoxReal _obj select 1) select 2)]];lbSetData [4217, _index, "15"];lbsetcolor[4217, _index, _color];lbSetTooltip [4217, _index, "BoundingBox size Z"];
			_index = lbAdd [4217, format["Cx : %1",(_bbv select 0)]];lbSetData [4217, _index, "16"];lbsetcolor[4217, _index, if((_bbv select 0) == 1) then {_color} else {((cXam_Color_Array select 9) select 0)}];lbSetTooltip [4217, _index, "Copy distance factor X"];
			_index = lbAdd [4217, format["Cy : %1",(_bbv select 1)]];lbSetData [4217, _index, "17"];lbsetcolor[4217, _index, if((_bbv select 1) == 1) then {_color} else {((cXam_Color_Array select 9) select 0)}];lbSetTooltip [4217, _index, "Copy distance factor Y"];
			_index = lbAdd [4217, format["Cz : %1",(_bbv select 2)]];lbSetData [4217, _index, "18"];lbsetcolor[4217, _index, if((_bbv select 2) == 1) then {_color} else {((cXam_Color_Array select 9) select 0)}];lbSetTooltip [4217, _index, "Copy distance factor Z"];
			_index = lbAdd [4217, if((_bbv select 3) > 1) then {format["Ry : %1",(_bbv select 4)]} else {format["Rx : %1",(_bbv select 4)]}];lbSetData [4217, _index, "19"];lbsetcolor[4217, _index, if((_bbv select 4) != 0) then {((cXam_Color_Array select 9) select 0)} else {_color}];lbSetTooltip [4217, _index, "User-defined rotation axis"];
			_index = lbAdd [4217, ""];lbSetData [4217, _index, "0"];
			_index = lbAdd [4217, if(!(format["%1",(_obj getvariable "xCamSimMode")] in ["<null>","any"])) then {format["SI : %1",(_obj getvariable "xCamSimMode")]} else {"SI : 1"}];lbSetData [4217, _index, "20"];if(format["%1",(_obj getvariable "xCamSimMode")] in ["<null>","any"]) then {lbsetcolor[4217, _index, _color]} else {if((_obj getvariable "xCamSimMode") == "1") then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]}};lbSetTooltip [4217, _index, "Object simulation On/Off"];
			_index = lbAdd [4217, if(!(format["%1",(_obj getvariable "xCamInitLine")] in ["<null>","any"])) then {format["IC : %1",(_obj getvariable "xCamInitLine")]} else {"IC : empty"}];lbSetData [4217, _index, "21"];if(format["%1",(_obj getvariable "xCamInitLine")] in ["<null>","any"]) then {lbsetcolor[4217, _index, _color]} else {lbsetcolor[4217, _index, ((cXam_Color_Array select 9) select 0)]};lbSetTooltip [4217, _index, format["Objects init code: %1",(_obj getvariable "xCamInitLine")]];
			lbsetcolor[4217, (lbCurSel 4217), ((cXam_Color_Array select 18) select 0)];
			if(xCam_Object_Refresh) then {lbSetCurSel [4217, 0]};
		};
	};
};