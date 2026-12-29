//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_data","_dbDel","_isDB","_i","_idx","_entry","_result","_action"];

_string = (lbText[2051, lbCurSel 2051]);_data = "";_dbDel = true;_isDB = false;_i = 0;_idx = 0;_entry = "";_result = "";_action = true;

if((lbCurSel 2051) > 0) then
{
	ctrlshow [2750, true];ctrlenable [2750, true];

	["Input_Val"] call xCam_fLoadCtrlSize;

	{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
	ctrlSetText[2027, format[" Delete selected init code ?",_string]];
	ctrlSetText[1504, "Press [Ok] to confirm"];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1504);

	waituntil{(xCam_Button_Action > 0)};
	if(xCam_Button_Action == 1) then
	{
		xCam_Button_Action = 0;
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
		ctrlshow [2750, false];ctrlenable [2750, false];
	}
	else
	{
		xCam_Button_Action = 0;
		{ctrlenable [_x, false]}foreach [1502,1503];
		ctrlSetText[2027, " Please wait ..."];
		_idx = (lbCurSel 2051);_i = 1;
		lbSetCurSel [2051, 0];lbDelete [2051, _idx];
		_dbDel = ["xCam\xCamInitline", "xCamInitline"] call iniDB_deletesection;
		if(_dbDel) then
		{
			while{_i <= ((lbsize 2051) - 1)} do
			{
				_entry = (lbText[2051, _i]);
				_entry = ["xCam\xCamInitline", "xCamInitline", format["init_%1",(_i - 1)], format["%1",_entry]] call iniDB_write;
				_i = _i + 1;
			};
			lbclear 2051;xCam_Load_ID = 9;_idx = 0;
			_index = lbAdd [2051, "script = _obj | mission = this"];lbSetData [2051, _index, "script = _obj | mission = this"];
			lbSetPicture [2051, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];lbSetPictureColor [2051, _index, ((cXam_Color_Array select 36) select 0)];
			lbsetcolor[2051, _index, ((cXam_Color_Array select 7) select 0)];
			while{_action} do
			{
				_entry = ["xCam\xCamInitline", "xCamInitline", format["init_%1",_idx], "STRING"] call iniDB_read;
				if(str(inidb_errno) == "true") then
				{
					_index = lbAdd [2051, format["%1",_entry]];lbSetData [2051, _index, format["%1",_entry]];lbSetTooltip [2051, _index, format["%1",_entry]];
					lbSetPicture [2051, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];lbSetPictureColor [2051, _index, ((cXam_Color_Array select 36) select 0)];
					lbsetcolor[2051, _index, ((cXam_Color_Array select 7) select 0)];
					_idx = _idx + 1;
				}
				else
				{
					_action = false;
				};
			};
			lbSetCurSel [2051, 0];
		};
	};

	ctrlshow [2750, false];ctrlenable [2750, false];
	{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
}
else
{
	[112,1] spawn xCam_fMessageBox;
};