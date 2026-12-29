//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_type","_data","_pic","_mod","_libLst"];

_type = "";_data = [];_pic = "";_mod = "";_libLst = false;

if(!(xCam_Cur_Obj_Group == "")) then
{
	if((count xCam_Selected_Objects == 0) && (count xCam_Vis_Array == 0)) then
	{
		if(!((ctrlText 4002) == "Favorites")) then
		{
			if((lbCurSel 4005) > 0) then
			{	
				if(xCam_Brush_Typ == 0) then
				{
					if((xCam_nMode) == 3) then
					{
						if(!(xCam_Unit_Selected == xCam_Logic)) then
						{
							if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
							{
								xCam_Multi_Type = (typeof xCam_Unit_Selected);xCam_Brush_Typ = 3;
								[xCam_Multi_Type] execVM "\xCam\xCam\data\xCam_Show_Multi.sqf";xCam_Nearest_Object = objNull;
							};
						}
						else
						{
							[59,1] spawn xCam_fMessageBox;
						};
					};
				}
				else
				{
					[58,1] spawn xCam_fMessageBox;
				};
			}
			else
			{
				_libLst = true;
			};
		}
		else
		{
			_libLst = true;
		};
		if(_libLst) then
		{
			if(!(xCam_Unit_Selected == xCam_Logic)) then
			{
				if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
				{
					xCam_unit setpos (position xCam_Unit_Selected);
					xCam_Logic setpos (position xCam_Unit_Selected);
					xCam_Brush_Typ = 3;
					if((lbCurSel 2106) > 0) then
					{
						[] execVM "\xCam\xCam\data\xCam_Show_Simple.sqf";
					}
					else
					{
						_type = (typeof xCam_Unit_Selected);
						_pic = (xCam_Unit_Selected getvariable "xCamPicData");
						_mod = (xCam_Unit_Selected getvariable "xCamModData");
						[_type,_pic,_mod] execVM "\xCam\xCam\data\xCam_Show_Simple.sqf";
					};
					xCam_Nearest_Object = objNull;
				}
				else
				{
					[59,1] spawn xCam_fMessageBox;
				};
			}
			else
			{
				[59,1] spawn xCam_fMessageBox;
			};
		};
	}
	else
	{
		if((count xCam_Selected_Objects > 1) || (count xCam_Vis_Array > 1)) then
		{
			if(count xCam_Selected_Objects > 1) then {xCam_Multi_Objects = [0] call xCam_fCreateMulti} else {xCam_Multi_Objects = [1] call xCam_fCreateMulti};
			if(count xCam_Multi_Objects > 1) then
			{
				if(count xCam_Vis_Array > 1) then
				{
					xCam_Vis_Array = [];
					_scr = [xCam_Multi_Objects,1] spawn xCam_fTempFavorite;
				}
				else
				{
					_data = xCam_Multi_Objects select (random ((count xCam_Multi_Objects) - 1));
					_obj = createVehicle [(_data select 0), (getPosATL xCam_Logic), [], 0, "NONE"];
					if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
					_obj setVariable ["xCamPicData",(_data select 1),false];
					_obj setVariable ["xCamModData",(_data select 2),false];
					xCam_Temp_Created = _obj;
					_obj setVectorUp [0,0,1];
					xCam_Unit_Selected = _obj;
					xCam_Mouse_Object = objNull;
					if(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"]) then
					{
						_type = (typeof xCam_Unit_Selected);xCam_Brush_Typ = 3;
						[_type] execVM "\xCam\xCam\data\xCam_Show_Multi.sqf";xCam_Nearest_Object = objNull;
					};
				};
			};
		};
	};
}
else
{
	[0,1] spawn xCam_fMessageBox;
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);