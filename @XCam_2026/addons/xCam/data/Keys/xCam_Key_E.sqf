//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_cdata","_index","_delay","_i","_c","_proj","_obj","_temp","_model","_pic","_data","_oldV"];

_obj = objNull;_cdata = [];_index = 0;_delay = (xCam_Cam_Delay select 0);_i = 0;_c = 0;_proj = "";_obj = objNull;_temp = objNull;_model = "";_pic = "";_data = [];_oldV = [];

if(count xCam_Selected_Objects > 0) then
{
	if((xCam_Key_Para select 0) == 1) then
	{
		{
			if(!(format["%1",(_x getvariable "xCamFirstData")] in ["<null>","any"])) then
			{
				_cdata = call compile (_x getvariable "xCamFirstData");
				if(!(format["%1",(_x getvariable "xCamFirstType")] in ["<null>","any"])) then
				{
					if(!((typeof _x) == (_x getvariable "xCamFirstType"))) then
					{
						if(!(format["%1",(_x getvariable "xCamObjData")] in ["<null>","any"])) then
						{
							_data = call compile (_x getvariable "xCamObjData");
							_oldV = call compile (_x getvariable "xCamFirstValue");
							_proj = (call compile (_data select 2));
							_c = (_proj find _x);
							_i = _forEachIndex;
							_obj = createVehicle [(_x getvariable "xCamFirstType"),(call compile (_cdata select 0)), [], 0, "NONE"];
							if((_oldV select 1) == -100) then {_obj setposATL (call compile (_cdata select 0))} else {_obj setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 0),(_oldV select 1)]};
							_obj setdir (_cdata select 1);
							if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
							_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamProName",(_x getvariable "xCamProName"),false];
							_obj setVariable ["xCamOldData",(_x getvariable "xCamOldData"),false];_obj setVariable ["xCamPicData",(_x getvariable "xCamPicData"),false];_obj setVariable ["xCamModData",(_x getvariable "xCamModData"),false];
							_obj setVariable ["xCamFirstData",(_x getvariable "xCamFirstData")];_obj setVariable ["xCamFirstType",(_x getvariable "xCamFirstType")];_obj setVariable ["xCamSlopeVal",(_x getvariable "xCamSlopeVal")];
							_obj setVariable ["xCamScaleVal",(_x getvariable "xCamScaleVal"),false];_obj setVariable ["xCamAslVal",(_x getvariable "xCamAslVal"),false];_obj setVariable ["xCamPitchVal",(_x getvariable "xCamPitchVal"),false];
							_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
							_obj setVariable ["xCamOldValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
							_obj setVariable ["xCamSimMode",(_x getvariable "xCamSimMode")];
							if(!(format["%1",(_x getvariable "xCamPreId")] in ["<null>","any"])) then {_obj setVariable ["xCamPreId",(_x getvariable "xCamPreId"),false]};
							if(((call compile (_obj getvariable "xCamSlopeVal")) == 1) && ((call compile (_obj getvariable "xCamAslVal")) == -100)) then {_obj setVectorUp (surfacenormal (getPosATL _obj))} else {_obj setVectorUp [0,0,1]};
							xCam_Selected_Objects set[_i, _obj];
							call compile format["%1 set[%2, _obj]",(_cdata select 2),_c];
							deletevehicle _x;
						};
					}
					else
					{
						_data = call compile (_x getvariable "xCamObjData");
						_oldV = call compile (_x getvariable "xCamFirstValue");
						_x setVariable ["xCamObjData",format["%1",_cdata],false];
						if((_oldV select 1) == -100) then 
						{
							_x setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
						} 
						else 
						{
							_x setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(_oldV select 1)];
						};
						_x setVariable ["xCamAslVal",format["%1",(_oldV select 1)],false];
						_x setdir (_cdata select 1);
						if(((call compile (_x getvariable "xCamSlopeVal")) == 1) && ((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVectorUp (surfacenormal (getPosATL _x))} else {_x setVectorUp [0,0,1]};
					};
				};
			};
		}	foreach xCam_Selected_Objects;
	}
	else
	{
		{
			_cdata = call compile (_x getvariable "xCamOldData");
			_oldV = call compile (_x getvariable "xCamOldValue");
			if(!(format["%1",(_x getvariable "xCamFirstType")] in ["<null>","any"])) then
			{
				_x setVariable ["xCamObjData",format["%1",_cdata],false];
				if((_oldV select 1) == -100) then
				{
					_x setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
				} 
				else 
				{
					_x setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(_oldV select 1)];
				};
				_x setVariable ["xCamAslVal",format["%1",(_oldV select 1)],false];
				_x setdir (_cdata select 1);
				if(((call compile (_x getvariable "xCamSlopeVal")) == 1) && ((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVectorUp (surfacenormal (getPosATL _x))} else {_x setVectorUp [0,0,1]};
			};
		}	foreach xCam_Selected_Objects;
	};
	[xCam_Ref_Obj] call xCam_fCheckASL;
	xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
}
else
{
	if(isNull xCam_Mouse_Object) then
	{
		if(!(xCam_Unit_Selected == xCam_Logic)) then
		{
			if(xCam_nMode == 2) then
			{
				if(simulationEnabled xCam_Unit_Selected) then
				{
					xCam_Unit_Selected enableSimulation false;[9,1] spawn xCam_fMessageBox;
				}
				else
				{
					xCam_Unit_Selected enableSimulation true;[8,1] spawn xCam_fMessageBox;
				};
			}
			else
			{
				if(!(format["%1",(xCam_Unit_Selected getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					if((xCam_Key_Para select 0) == 0) then
					{
						_cdata = call compile (xCam_Unit_Selected getvariable "xCamObjData");
						_oldV = call compile (xCam_Unit_Selected getvariable "xCamAslVal");
						xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
						if(_oldV == -100) then
						{
							xCam_Key_Para set[3, ((call compile (_cdata select 0)) select 2)];
							xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
						} 
						else 
						{
							xCam_Unit_Selected setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),_oldV];
							xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",_oldV],false];
							xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Unit_Selected)) select 2);
						};
						xCam_Key_Para set[4, (_cdata select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
					}
					else
					{
						if(!(format["%1",(xCam_Unit_Selected getvariable "xCamFirstData")] in ["<null>","any"])) then
						{
							_temp = xCam_Unit_Selected;_cdata = call compile (_temp getvariable "xCamFirstData");
							if(!(format["%1",(_temp getvariable "xCamFirstType")] in ["<null>","any"])) then
							{
								if(!((typeof _temp) == (_temp getvariable "xCamFirstType"))) then
								{
									_data = call compile (_temp getvariable "xCamObjData");
									_oldV = call compile (_temp getvariable "xCamFirstValue");
									_proj = (call compile (_data select 2));
									_c = (_proj find _temp);
									_obj = createVehicle [(_temp getvariable "xCamFirstType"),(call compile (_cdata select 0)), [], 0, "NONE"];
									if((_oldV select 1) == -100) then {_obj setposATL (call compile (_cdata select 0));xCam_Key_Para set[3, ((call compile (_cdata select 0)) select 2)]} else {_obj setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 0),(_oldV select 1)]};
									_obj setdir (_cdata select 1);
									if(!(xCam_Sim)) then {_obj allowDamage false;_obj enableSimulation false};
									_obj setVariable ["xCamObjData",format["%1",_cdata],false];_obj setVariable ["xCamCreated","1",false];_obj setVariable ["xCamProName",(_temp getvariable "xCamProName"),false];
									_obj setVariable ["xCamOldData",(_temp getvariable "xCamOldData"),false];_obj setVariable ["xCamPicData",(_temp getvariable "xCamPicData"),false];_obj setVariable ["xCamModData",(_temp getvariable "xCamModData"),false];
									_obj setVariable ["xCamFirstData",(_temp getvariable "xCamFirstData")];_obj setVariable ["xCamFirstType",(_temp getvariable "xCamFirstType")];_obj setVariable ["xCamSlopeVal",(_temp getvariable "xCamSlopeVal")];
									_obj setVariable ["xCamScaleVal",(_temp getvariable "xCamScaleVal"),false];_obj setVariable ["xCamAslVal",(_temp getvariable "xCamAslVal"),false];_obj setVariable ["xCamPitchVal",(_temp getvariable "xCamPitchVal"),false];
									_obj setVariable ["xCamFirstValue",format["%1",[(call compile (_temp getvariable "xCamScaleVal")),(call compile (_temp getvariable "xCamAslVal")),(call compile (_temp getvariable "xCamPitchVal"))]],false];
									_obj setVariable ["xCamOldValue",format["%1",[(call compile (_temp getvariable "xCamScaleVal")),(call compile (_temp getvariable "xCamAslVal")),(call compile (_temp getvariable "xCamPitchVal"))]],false];
									_obj setVariable ["xCamSimMode",(_temp getvariable "xCamSimMode"),false];
									if(!(format["%1",(_temp getvariable "xCamPreId")] in ["<null>","any"])) then {_obj setVariable ["xCamPreId",(_temp getvariable "xCamPreId"),false]};
									if(((call compile (_obj getvariable "xCamSlopeVal")) == 1) && ((call compile (_obj getvariable "xCamAslVal")) == -100)) then {_obj setVectorUp (surfacenormal (getPosATL _obj))} else {_obj setVectorUp [0,0,1]};
									call compile format["%1 set[%2, _obj]",(_cdata select 2),_c];
									xCam_Key_Para set[4, (_cdata select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
									xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
									xCam_Unit_Selected = _obj;
									deletevehicle _temp;
								}
								else
								{
									_cdata = call compile (xCam_Unit_Selected getvariable "xCamFirstData");
									_oldV = call compile (xCam_Unit_Selected getvariable "xCamFirstValue");
									xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
									if((_oldV select 1) == -100) then
									{
										xCam_Key_Para set[3, ((call compile (_cdata select 0)) select 2)];
										xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
									} 
									else 
									{
										xCam_Unit_Selected setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(_oldV select 1)];
										xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",(_oldV select 1)],false];
									};
									xCam_Key_Para set[4, (_cdata select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
								};
							}
							else
							{
								_cdata = call compile (xCam_Unit_Selected getvariable "xCamFirstData");
								_oldV = call compile (xCam_Unit_Selected getvariable "xCamFirstValue");
								xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
								if((_oldV select 1) == -100) then
								{
									xCam_Key_Para set[3, ((call compile (_cdata select 0)) select 2)];
									xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
								} 
								else 
								{
									xCam_Unit_Selected setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(_oldV select 1)];
									xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",(_oldV select 1)],false];
								};
								xCam_Key_Para set[4, (_cdata select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
							};
							[xCam_Unit_Selected] call xCam_fCheckASL;
						};
					};
				}
				else
				{
					if(!(format["%1",(xCam_Unit_Selected getvariable "xCamTempData")] in ["<null>","any"])) then
					{
						_cdata = call compile (xCam_Unit_Selected getvariable "xCamTempData");
						xCam_Logic setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
						if(xCam_Asl_Mode == 0) then
						{
							xCam_Key_Para set[3, ((call compile (_cdata select 0)) select 2)];
							xCam_Unit_Selected setposATL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),((call compile (_cdata select 0)) select 2)];
						} 
						else 
						{
							xCam_Unit_Selected setposASL [((call compile (_cdata select 0)) select 0),((call compile (_cdata select 0)) select 1),(_cdata select 2)];
							xCam_Asl_Value = (_cdata select 2);
						};
						xCam_Key_Para set[4, (_cdata select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
					}
					else
					{
						if(!(format["%1",(xCam_Unit_Selected getvariable "xCamVehData")] in ["<null>","any"])) then
						{
							_cdata = call compile (xCam_Unit_Selected getvariable "xCamVehData");
							_oldV = call compile (xCam_Unit_Selected getvariable "xCamFirstValue");
							xCam_Logic setposATL [(call compile ((_cdata select 0) select 0)),(call compile ((_cdata select 0) select 1)),((_cdata select 0) select 2)];
							if((_oldV select 1) == -100) then
							{
								xCam_Key_Para set[3, ((_cdata select 0) select 2)];
								xCam_Unit_Selected setposATL [(call compile ((_cdata select 0) select 0)),(call compile ((_cdata select 0) select 1)),((_cdata select 0) select 2)];
							} 
							else 
							{
								xCam_Unit_Selected setposASL [(call compile ((_cdata select 0) select 0)),(call compile ((_cdata select 0) select 1)),(_oldV select 1)];
								xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",(_oldV select 1)],false];
							};
							xCam_Key_Para set[4, (_cdata select 1)];xCam_Basis_Dir = (xCam_Key_Para select 4);
						};
					};
				};
			};
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);