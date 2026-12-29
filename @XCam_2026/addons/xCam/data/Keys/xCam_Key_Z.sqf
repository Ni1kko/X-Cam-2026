//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_obj","_data","_cdata","_edata","_apos","_bpos","_cpos","_dpos","_epos","_fpos","_gpos","_dir","_refObj"];

_obj = objNull;_data = [];_apos = [];_bpos = [];_cpos = [];_dpos = [];_epos = [];_fpos = [];_gpos = [];_dir = 0;_cdata = [];_edata = [];_refObj = objNull;

if(count xCam_Selected_Objects > 0) then
{
	if((count xCam_Selected_Objects > 0) && ((xCam_Mouse_Para select 4) == 0)) then
	{
		if(count xCam_Selected_Objects == 1) then {_refObj = (xCam_Selected_Objects select 0)} else {_refObj = xCam_Ref_Obj};
		if((!(isNull xCam_Nearest_Object)) || (!((xCam_Working_Height select 1) == 0))) then
		{
			if(!(isNull xCam_Nearest_Object)) then
			{
				_obj = xCam_Nearest_Object;_dpos = ((getPosASL _obj) select 2);
				if(!(format["%1",(_obj getvariable "xCamObjData")] in ["<null>","any"])) then
				{
					_cdata = call compile (_obj getvariable "xCamObjData");
					_apos = ((getPosATL _obj) select 2);
				}
				else
				{
					_apos = ((getPosATL _obj) select 2);
				};
			}
			else
			{
				_dpos = (xCam_Working_Height select 1);
				_apos = (xCam_Working_Height select 0);
			};
			
			_epos = (_dpos - ((getPosASL _refObj) select 2));
			_edata = call compile (_refObj getvariable "xCamObjData");
			_cpos = ((call compile (_edata select 0)) select 2);
			_fpos = (_apos - _cpos);
			if(count xCam_Selected_Objects == 1) then
			{
				_data = call compile ((xCam_Selected_Objects select 0) getvariable "xCamObjData");
				if(xCam_Asl_Mode > 0) then
				{
					if(!((xCam_Working_Height select 1) == 0)) then {xCam_Asl_Value = (xCam_Working_Height select 1)} else {xCam_Asl_Value = _dpos};
					(xCam_Selected_Objects select 0) setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
					(xCam_Selected_Objects select 0) setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),xCam_Asl_Value];
				}
				else
				{
					if(!((xCam_Working_Height select 0) == 0)) then
					{
						if((xCam_Working_Height select 2) == 0) then
						{
							xCam_Key_Para set[3, (xCam_Working_Height select 0)];
							(xCam_Selected_Objects select 0) setposATL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),0 + (xCam_Key_Para select 3)];
						}
						else
						{
							xCam_Asl_Value = (xCam_Working_Height select 1);xCam_Asl_Mode = 1;
							(xCam_Selected_Objects select 0) setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
							(xCam_Selected_Objects select 0) setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),xCam_Asl_Value];
							xCam_Key_Para set[3, 0];xCam_List_Status set[5,1];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
						};
					}
					else
					{
						xCam_Key_Para set[3, _apos];
						player globalchat format["apos = %1",_apos];
						(xCam_Selected_Objects select 0) setposATL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),0 + (xCam_Key_Para select 3)];
					};
				};
			}
			else
			{
				{
					_data = call compile (_x getvariable "xCamObjData");
					if((call compile (_x getvariable "xCamAslVal")) == -100) then
					{
						_bpos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),((call compile (_data select 0)) select 2) + _fpos];
						_x setposATL _bpos;
					}
					else
					{
						_gpos = (call compile (_x getvariable "xCamAslVal"));
						_x setposASL [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),(_gpos + _epos)];
						_x setVariable ["xCamAslVal",format["%1",(_gpos + _epos)],false];
					};
					_x setdir (_data select 1);
				}	foreach xCam_Selected_Objects;
			};
		};
		{
			_data = call compile (_x getvariable "xCamObjData");
			_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
			_x setVariable ["xCamObjData",format["%1",_cdata],false];
		}	foreach xCam_Selected_Objects;
	};
}
else
{
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		if(!(isNull xCam_Nearest_Object)) then
		{
			if(xCam_Asl_Mode > 0) then
			{
				xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Nearest_Object)) select 2);
				xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
			}
			else 
			{
				_apos = ((getPosATL xCam_Nearest_Object) select 2);xCam_Key_Para set[3, _apos];
				xCam_Unit_Selected setVariable ["xCamAslVal","-100",false];
			};
		}
		else
		{
			if(xCam_Asl_Mode > 0) then
			{
				if(!((xCam_Working_Height select 1) == 0)) then
				{
					xCam_Asl_Value = (xCam_Working_Height select 1);
				};
			}
			else
			{
				if(!((xCam_Working_Height select 0) == 0)) then
				{
					if((xCam_Working_Height select 2) == 0) then
					{
						xCam_Key_Para set[3, (xCam_Working_Height select 0)];
					}
					else
					{
						xCam_Asl_Value = (xCam_Working_Height select 1);xCam_Asl_Mode = 1;
						xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
						xCam_Key_Para set[3, 0];xCam_List_Status set[5,1];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
					};
				};
			};
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);