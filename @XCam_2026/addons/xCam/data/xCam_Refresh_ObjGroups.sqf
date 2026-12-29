//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_c","_string","_data"];

_c = 0;_string = "";_data = [];xCam_Prefab_Ids = [];

lbclear 4105;_index = lbAdd [4105, ""];lbSetData [4105, _index, ""];
if(!(xCam_Cur_Obj_Group == "")) then
{
	for "_c" from 0 to ((count (call compile xCam_Cur_Obj_Group)) - 1) do
	{
		if(!(format["%1",(((call compile xCam_Cur_Obj_Group) select _c) getvariable "xCamPreId")] in ["<null>","any"])) then
		{
			_string = (((call compile xCam_Cur_Obj_Group) select _c) getvariable "xCamPreId");
			if(!(_string in _data)) then
			{
				_data pushback _string;xCam_Prefab_Ids pushback (call compile _string);
				_index = lbAdd [4105, format["Object group %1",(count _data)]];lbSetData [4105, _index, _string];
				lbSetPicture [4105, _index, "\a3\ui_f\data\map\markers\nato\n_unknown.paa"];
				lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];
				lbsetcolor[4105, _index, ((cXam_Color_Array select 7) select 0)];
			};
		};
	};
}
else
{
	[0,1] spawn xCam_fMessageBox;
};