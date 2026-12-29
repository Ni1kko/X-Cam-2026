//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_mode","_pos","_obj","_type","_i","_data","_index","_selection","_dir","_pic","_temp","_model","_entry","_cData","_array","_eData"];

_mode = _this select 0;_pos = [];_obj = objNull;_type = "";_data = [];_index = 0;_i = 0;_dir = 0;_pic = "";_model = "";_temp = "";_entry = "";_cData = [];_array = [];_eData = [];
if(_mode == 0) then {_selection = xCam_Selected_Objects} else {_selection = xCam_Vis_Array};
xCam_Selected_Objects = [];xCam_Coordinates = [];

ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Prepare multi brush ..."];
ctrlSetText[1504, "Please wait ..."];
{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];

lbSetCurSel [2107, 0];

if(_mode == 0) then
{
	for "_i" from 0 to ((count _selection) - 1) do
	{
		_obj = (_selection select _i);_type = (typeof _obj);
		if(!(format["%1",(_obj getvariable "xCamModData")] in ["<null>","any"])) then
		{
			_model = (_obj getvariable "xCamModData");
			if(!(format["%1",(_obj getvariable "xCamPicData")] in ["<null>","any"])) then
			{
				_pic = (_obj getvariable "xCamPicData");
			}
			else
			{
				_pic = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa";
			};
			_data pushback [_type,_pic,_model];
		};
	};
}
else
{
	for "_i" from 0 to ((count _selection) - 1) do
	{
		_obj = (_selection select _i);
		_model = [str(_obj),0] call xCam_fGetString;
		_entry = ["xCam\xCamP3D", _model, "_val", "STRING"] call iniDB_read;
		if(str(inidb_errno) == "true") then
		{
			_cData = (call compile _entry);
			_eData = [(_cData select 0),(_cData select 1),(_cData select 2)];
			
			if(!(format["%1",(_obj getvariable "xCamBBV")] in ["<null>","any"])) then
			{
				_temp = (_obj getvariable "xCamBBV");
				_eData pushback _temp;
			};
			
			if(_mode == 1) then
			{
				_data pushback _eData;
			}
			else
			{
				if(!((_cData select 0) in _array)) then
				{
					_array pushback (_cData select 0);
					_data pushback _eData;
				};
			};
		};
	};
};
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
_data