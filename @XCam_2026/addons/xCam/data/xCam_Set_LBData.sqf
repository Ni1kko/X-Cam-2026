//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_type","_leader","_index","_list","_c"];

_leader = _this select 0;_list = _this select 1;_index = _this select 2;_type = "";_c = 0;

if((vehicle _leader) == _leader) then
{
	_type = (typeof _leader);
	for "_c" from 0 to ((count (xCam_Icon_Pool select 0)) - 1) do
	{
		if((((xCam_Icon_Pool select 0) select _c) select 0) == _type) then
		{
			lbSetPicture [_list, _index, (((xCam_Icon_Pool select 0) select _c) select 1)];
			lbSetPictureColor [_list, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [_list, _index, _type];_c = count (xCam_Icon_Pool select 0);
		};
	};
}
else
{
	_type = (typeof (vehicle _leader));
	for "_c" from 0 to ((count (xCam_Icon_Pool select 1)) - 1) do
	{
		if((((xCam_Icon_Pool select 1) select _c) select 0) == _type) then
		{
			lbSetPicture [_list, _index, (((xCam_Icon_Pool select 1) select _c) select 1)];
			lbSetPictureColor [_list, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [_list, _index, _type];_c = count (xCam_Icon_Pool select 1);
		};
	};
};