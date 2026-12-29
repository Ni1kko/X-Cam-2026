//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_cdata","_cdata","_i","_dir","_pos","_val"];

_mode = _this select 0;_cdata = [];_cdata = [];_i = 0;_dir = 0;_pos = [];_val = 0;

if(!((xCam_Unit_Selected == xCam_Logic))) then
{
	switch (_mode) do
	{
		case 0:	{
					ctrlSetText[5026, "360"];
					xCam_Automatic_Values set[_mode, (call compile (ctrlText 5026))];
				};	
		case 1:	{
					ctrlSetText[5027, format["%1",((((boundingBoxReal xCam_Unit_Selected select 1) select 0) * 2) * (xCam_BB_Values select 0))]];
					xCam_Automatic_Values set[_mode, (call compile (ctrlText 5027))];
				};
		case 2:	{
					ctrlSetText[5028, format["%1",((((boundingBoxReal xCam_Unit_Selected select 1) select 1) * 2) * (xCam_BB_Values select 1))]];
					xCam_Automatic_Values set[_mode, (call compile (ctrlText 5028))];
				};
		case 3:	{
					ctrlSetText[5019, format["%1",((((boundingBoxReal xCam_Unit_Selected select 1) select 2) * 2) * (xCam_BB_Values select 2))]];
					xCam_Automatic_Values set[_mode, (call compile (ctrlText 5019))];
				};
		case 4:	{

				};
		case 5:	{
					xCam_Automatic_Values = [0,0,0,0,0];
					{ctrlSetText[(_x select 0), format["%1",(xCam_Automatic_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
				};
		default	{};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);