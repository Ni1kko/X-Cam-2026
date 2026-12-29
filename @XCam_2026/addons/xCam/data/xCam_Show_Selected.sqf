//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_curObj","_isFade","_sPos","_array","_i","_text","_a","_u","_driver","_data","_mousePos","_obj","_index"];

sleep 1;

_curObj = xCam_Logic;_driver = objNull;_isFade = false;_sPos = position xCam_Logic;_array = [];_i = 0;_a = 0;_u = 0;_text = "";
_data = [[38,0],[40,1],[25,6],[27,7],[29,2],[31,3],[33,4],[35,5]];_mousePos = 0;_obj = objNull;_index = 0;
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);

while{dialog} do
{
	if(!(xCam_Loading)) then
	{
		if(_mousePos == ((xCam_Cam_Para select 3) + (xCam_Cam_Para select 4))) then
		{
			xCam_Mouse_Move = false;
		}
		else
		{
			xCam_Mouse_Move = true;_mousePos = ((xCam_Cam_Para select 3) + (xCam_Cam_Para select 4));
		};
		
		{
			ctrlSetText[(_x select 0), format["%1",call (((xCam_Status_Data select (_x select 1)) select ((xCam_Status_Index select (_x select 1)) select 0)) select 3)]];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip format["%1",call (((xCam_Status_Data select (_x select 1)) select ((xCam_Status_Index select (_x select 1)) select 0)) select 3)]
		}	foreach _data;
		
		if((ctrlvisible 1500) || (ctrlvisible 1507)) then
		{
			{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023];
		}
		else
		{
			{ctrlenable [_x, true]}foreach [3005,3006,3007,3008,3009,3010,3011,3020,3021,3023,3032];
			switch (xCam_nMode) do
			{
				case 1:	{
							if((lbsize 2001) > 0) then {{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]} else {{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]};
						};
				case 2:	{
							if((lbCurSel 2005) > 0) then
							{
								if((lbCurSel 2006) > 0) then {{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]} else {{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]};
							}
							else
							{
								if((lbsize 2006) > 0) then {{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]} else {{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]};
							};
						};
				case 3:	{
							if((lbCurSel 2105) > 0) then
							{
								if((lbCurSel 2106) > 0) then {{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]} else {{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]};
							}
							else
							{
								if((lbsize 2106) > 0) then {{ctrlenable [_x, true]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]} else {{ctrlenable [_x, false]}foreach [3024,3025,3026,3027,3028,3029,3030,3031,3012,3013,3014,3015,3016,3017,3018,3022]};
							};
							if(xCam_Info_Status == 0) then
							{
								if((ctrlText 4202) == "Object info") then {if(xCam_Object_Refresh) then {[] spawn xCam_fShowObjInfo}};
							};
						};
				Default {};
			};
		};
	};
	ctrlsettext[103, format["[%1,%2,%3,1]",((round((sliderPosition 97) * 100)) / 100),((round((sliderPosition 99) * 100)) / 100),((round((sliderPosition 101) * 100)) / 100)]];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 102) ctrlSetBackgroundColor [((round((sliderPosition 97) * 100)) / 100),((round((sliderPosition 99) * 100)) / 100),((round((sliderPosition 101) * 100)) / 100), 1];
	sleep 0.1;
};
{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [-1,-1,0.001,0.001];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [6016,6018,6019,6020,6021,6022,6023,6024,6025,6026,6027,6029];
closedialog 0;

if(!(isNull xCam_Mouse_Object)) then
{
	_obj = xCam_Mouse_Object;xCam_Mouse_Object = objNull;
	xCam_Logic setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0];
	if(format["%1",(_obj getvariable "xCamProName")] == "<null>") then {deletevehicle _obj};
}
else
{
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		_obj = xCam_Unit_Selected;xCam_Unit_Selected = xCam_Logic;
		xCam_Logic setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0];
		if(format["%1",(_obj getvariable "xCamProName")] == "<null>") then {deletevehicle _obj};
	}
	else
	{
		if(count xCam_Brush_Objects > 0) then {{deletevehicle _x} foreach xCam_Brush_Objects};
		xCam_Logic setposATL [((getPosATL player) select 0),((getPosATL player) select 1),0];
		if(count xCam_PreSelected_Objects > 0) then
		{
			{
				if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					_cdata = call compile (_x getvariable "xCamObjData");
					if((call compile (_x getvariable "xCamAslVal")) == -100) then
					{
						_x setposATL (call compile (_cdata select 0));
					}
					else
					{
						_x setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(call compile (_x getvariable "xCamAslVal"))];
					};
					_x setdir (_cdata select 1);_x setVariable ["xCamDeleted",nil,false];
					if(((call compile (_x getvariable "xCamSlopeVal")) == 1) && ((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVectorUp (surfacenormal (getPosATL _x))} else {_x setVectorUp [0,0,1]};
				};
			}	foreach xCam_PreSelected_Objects;
		};
	};
};

_data = ["xCam\xCamSettings", "Visual_Val", "idx_0", xCam_Visual_Val] call iniDB_write;

if(!(isNull xCam_Action_Unit)) then
{
	xCam_Cam cameraEffect ["terminate","back"];
	xCam_Action_Unit switchCamera "INTERNAL";
}
else
{
	xCam_Cam cameraEffect ["terminate","back"];
	player switchCamera "INTERNAL";
};
if(!(isNull xCam_Working_Dummy)) then {_obj = xCam_Working_Dummy;xCam_Working_Dummy = objNull;deletevehicle _obj};
camDestroy xCam_Cam;
xCam_Cam = objNull;
xCam_ALL_Groups = [];xCam_PreSelected_Objects = [];xCam_Multi_Objects = [];xCam_Replace_Mode = 0;
xCam_All_UI_Visible = true;xCam_Vis_UI_Elements = [];xCam_Slo = false;xCam_Asl_Value = -100;xCam_Sim = false;
{_x hideObject true} foreach xCam_Brush_Arrows;