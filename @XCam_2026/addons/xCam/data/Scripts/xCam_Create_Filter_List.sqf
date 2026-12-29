//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_index","_array","_c"];

_index = -1;_c = 0;

_array =	[
				["Object type","Filters the objects of the selection by type"],["Object orientation","Filters the objects of the selection by orientation. Use mouse wheel to set resolution"],["Object position","Filters the objects of the selection by position. Use mouse wheel to set resolution"],
				["Object height","Filters the objects of the selection by height. Use mouse wheel to set resolution"],["Object height ASL","Filters the objects of the selection by ASL height. Use mouse wheel to set resolution"],["Object bounding box Z","Filters the objects of the selection by the bounding box height. Use mouse wheel to set resolution"],
				["Random grouping","Makes random object groups. Use mouse wheel to set the number of groups"],["Set random scaling","Allows you to set a min/max scaling value for all objects of the selection"],["Set random pitchbank","Allows you to set a min/max pitchbank value for all objects of the selection"]
			];

if(count xCam_Filter_Objects > 1) then
{
	ctrlSetText[4102, "Filter types"];
	lbclear 4105;
	if((lbsize 4105) == 0) then {_index = lbAdd [4105, ""];lbSetData [4105, _index, ""]};
	{_index = lbAdd [4105, (_x select 0)];lbSetData [4105, _index, (_x select 0)];lbSetPicture [4105, _index, "\a3\modules_f_curator\data\iconchemlight_ca.paa"];lbSetPictureColor [4105, _index, ((cXam_Color_Array select 36) select 0)];lbSetTooltip [4105, _index, (_x select 1)]} foreach _array;
	lbSetCurSel [4105, 0];

	xCam_Selected_Objects = xCam_Filter_Objects;
	xCam_Ref_Obj = (xCam_Selected_Objects select 0);
	if(((xCam_Visual_Val select 5) select 0) == 1) then
	{
		xCam_BB_Values = [xCam_Ref_Obj] call xCam_fLoadBBValue;
		if(count xCam_BB_Values > 0) then {if((xCam_BB_Values select 3) > 0) then {if((xCam_BB_Values select 3) == 1) then {xCam_rota_Axis = 1} else {xCam_rota_Axis = 2}} else {xCam_rota_Axis = 0};[48,1,format["%1",xCam_BB_Values]] spawn xCam_fMessageBox} else {xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0};
	}
	else
	{
		xCam_BB_Values = [1,1,1,0,0];xCam_rota_Axis = 0;
	};
	xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
	{[_x,(xCam_Edit_Values select 6),(xCam_Edit_Values select 5)] spawn xCam_fShowBrushSel} foreach xCam_Selected_Objects;
	{call compile format["%1 = nil",_x]} foreach xCam_Filter_Arrays;
	xCam_Filter_Arrays = [];
}
else
{
	lbclear 4105;ctrlSetText[4102, "Prefabs"];
	xCam_All_Prefabs = call xCam_fListPrefabs;
	if(count xCam_Filter_Arrays > 0) then
	{
		while{_c < count xCam_Filter_Arrays} do
		{
			call compile format["%1 = nil",(xCam_Filter_Arrays select _c)];
			_c = _c + 1;
		};
		xCam_Filter_Arrays = [];
	};
	xCam_Selected_Objects = [];
};