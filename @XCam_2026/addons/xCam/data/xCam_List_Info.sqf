//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_list","_c","_BB_Values","_entry","_data","_obj","_id"];

_list = _this select 0;_c = 0;_BB_Values = [];_entry = "";_data = [];_obj = objNull;_id = 0;

if((ctrlText 4202) == "Object info") then
{
	if((lbsize 4217) > 0) then
	{
		for "_c" from 0 to ((lbsize _list) - 1) do
		{
			if((ctrlText 4202) == "Object info") then
			{
				if((lbsize 4217) > 0) then
				{
					if((lbCurSel 4217) > 0) then
					{
						lbsetcolor[_list, _c, ((cXam_Color_Array select 7) select 0)];
					};
				};
			};
		};
		lbsetcolor[_list, (lbCurSel _list), ((cXam_Color_Array select 18) select 0)];
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);