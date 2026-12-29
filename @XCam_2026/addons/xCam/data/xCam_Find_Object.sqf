//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_i","_c","_obj","_index","_temp","_isA","_cData","_entry","_model","_isM","_scr"];

_obj = _this select 0;_i = 1;_c = 0;_index = 0;_temp = objNull;_isA = false;_entry = "";_model = "";_cData = [];_isM = false;_scr = "";

if(!(format["%1",(_obj getvariable "xCamProName")] == "<null>")) then
{
	if(count xCam_Selected_Objects == 1) then
	{
		xCam_Selected_Objects = [_obj];xCam_Ref_Obj = _obj;
		[xCam_Ref_Obj] spawn xCam_fPrepareSelection;
	}
	else
	{
		if(!(format["%1",(_obj getvariable "xCamProName")] == xCam_Cur_Pro_Name)) then
		{
			if(!(xCam_Prefab_Objects)) then
			{
				ctrlshow [2750, true];ctrlenable [2750, true];
				{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				ctrlSetText[2027, format[" Switch project %1 ...",(_obj getvariable "xCamProName")]];
				{ctrlenable [_x, false]} foreach [1512,1513,1504,1502,1503,1856,1857];
				
				if(!(xCam_Unit_Selected == xCam_Logic)) then
				{
					_scr = [0,57,0,0,0,1,0] spawn xCam_fKeyControl;
					sleep 0.1;
					waituntil {scriptdone _scr};
				};
				lbclear 2107;_index = lbAdd [2107, ""];lbSetData [2107, _index, ""];
				xCam_Cur_Obj_Group = format["%1_%2_%3",xCam_World,(_obj getvariable "xCamProName"),_c];
				xCam_Cur_Pro_Name = format["%1",(_obj getvariable "xCamProName")];
				
				_cData = (call compile xCam_Cur_Obj_Group);
				{
					if(!(format["%1",(_x getvariable "xCamPicData")] in ["<null>","any"])) then {_data = (_x getvariable "xCamPicData")} else {_data = "\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"};
					_index = lbAdd [2107, format["%1",(typeof _x)]];
					lbSetData [2107, _index, (typeof _x)];
					lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
					lbSetPicture [2107, _index, _data];
					lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
					lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _x),(_x getvariable "xCamScaleVal"),(_x getvariable "xCamPitchVal"),(_x getvariable "xCamAslVal")]];
					ctrlSetText[1504, str(_x)];
				}	foreach _cData;
				
				ctrlshow [2750, false];ctrlenable [2750, false];
				{ctrlenable [_x, true]} foreach [1512,1513,1504,1502,1503,1856,1857];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			};
		};
		ctrlSetText[1017, format[" Project: %1",xCam_Cur_Obj_Group]];
		while{_i < (lbsize 2107)} do
		{
			_temp = ((call compile xCam_Cur_Obj_Group) select (_i - 1));
			if((!(isNull _temp)) && (!(isNil "_temp"))) then
			{
				if(_temp == _obj) then
				{
					if(count _this > 1) then {xCam_Old_Pos = true};
					lbSetCurSel [2107, _i];
					_i = (lbsize 2107);
					if((lbsize 2106) == 1) then {lbclear 2106};
				};
			};
			_i = _i + 1;
		};
	};
}
else
{
	if(!(xCam_Cur_Obj_Group == "")) then
	{
		if(count xCam_Selected_Objects == 0) then
		{
			if(!(xCam_Unit_Selected == xCam_Logic)) then
			{
				_scr = [0,57,0,0,0,1,0] spawn xCam_fKeyControl;
				waituntil {scriptdone _scr};
			};
			_model = [str(_obj),0] call xCam_fGetString;
			_entry = ["xCam\xCamP3D", _model, "_val", "STRING"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_isM = true;
			}
			else
			{
				if(!((typeof _obj) == "")) then
				{
					_data = getText (configFile >> "CfgVehicles" >> (typeof _obj) >> "model");
					_model = [_data] call xCam_fGetModel;
					_entry = ["xCam\xCamP3D", _model, "_val", "STRING"] call iniDB_read;
					if(str(inidb_errno) == "true") then
					{
						_isM = true;
					};
				};
			};
			if(_isM) then
			{
				_cData = (call compile _entry);
				xCam_Key_Para set[3,((getPosATL _obj) select 2)];xCam_Key_Para set[4,(direction _obj)];xCam_Basis_Dir = (xCam_Key_Para select 4);
				if((lbCurSel 2105) > 0) then
				{
					lbSetCurSel [2105, 0];
					sleep 0.1;
				};
				if((lbCurSel 2107) > 0) then
				{
					lbSetCurSel [2107, 0];
					sleep 0.1;
				};
				lbclear 2106;
				_index = lbAdd [2106, format["%1",(_cData select 0)]];
				lbSetData [2106, _index, _obj];
				lbsetcolor[2106, _index, ((cXam_Color_Array select 7) select 0)];
				lbSetTooltip [2106, _index, format["Data: %1",_cData]];
				xCam_Temp_Data = [(_cData select 0),"\a3\Modules_F_Curator\Data\iconSkiptime_ca.paa"];
				lbSetCurSel [2106, 0];
				xCam_Mouse_Object = createVehicle [(_cData select 0), [0,0,0], [], 0, "NONE"];
				if(!(xCam_Sim)) then {xCam_Mouse_Object allowDamage false;xCam_Mouse_Object enableSimulation false};
				xCam_Temp_Created = xCam_Mouse_Object;
				xCam_Mouse_Object setVariable ["xCamModData",(_cData select 2),false];xCam_Mouse_Object setVariable ["xCamPicData",(_cData select 1),false];
				xCam_Mouse_Object setVariable ["xCamPitchVal","[0,0,0]",false];xCam_Mouse_Object setVariable ["xCamScaleVal","1",false];xCam_Mouse_Object setVariable ["xCamSimMode","1",false];
				if(xCam_Slo) then {xCam_Mouse_Object setVariable ["xCamSlopeVal","1",false]} else {xCam_Mouse_Object setVariable ["xCamSlopeVal","0",false]};
				if(xCam_Asl_Mode == 0) then
				{
					xCam_Mouse_Object setposATL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),0];
					xCam_Mouse_Object setVariable ["xCamAslVal","-100",false];
				}
				else
				{
					xCam_Asl_Value = ((ATLtoASL (getPosATL _obj)) select 2);
					xCam_Mouse_Object setposASL [((getPosATL _obj) select 0),((getPosATL _obj) select 1),xCam_Asl_Value];
					xCam_Mouse_Object setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
				};
				xCam_Mouse_Object setdir (xCam_Key_Para select 4);
				if([(_cData select 0),5] call xCam_fFindMulti) then
				{
					_data = [(_cData select 0),(_cData select 1),(_cData select 2)];
					xCam_Temp_Favorite pushback _data;
					if((ctrlText 4002) == "Default") then
					{
						_index = lbAdd [4005, (_cData select 0)];lbSetData [4005, _index, format["%1",_data]];
						lbsetcolor[4005, _index, ((cXam_Color_Array select 7) select 0)];
						lbSetPicture [4005, _index, (_cData select 1)];
						lbSetPictureColor [4005, _index, ((cXam_Color_Array select 36) select 0)];
						lbSetTooltip [4005, _index, (_cData select 0)];
					};
				};
				xCam_Unit_Selected = objNull;
				xCam_Select_Vis = true;
			};
		};
	}
	else
	{
		[0,1] spawn xCam_fMessageBox;
	};
};