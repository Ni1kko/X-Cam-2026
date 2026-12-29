//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_sh","_data","_pos","_obj","_data","_tH","_xData"];

_sh = _this select 0;_data = [];_pos = [];_obj = objNull;_data = [];_tH = 0;_xData = [];

if(count xCam_Selected_Objects > 0) then
{
	if(!(isNull xCam_Ref_Obj)) then
	{
		if(_sh == 1) then
		{
			xCam_Press_U = 1;
			waituntil{xCam_Press_U == 2};
		};
		if(!(format["%1",(xCam_Ref_Obj getvariable "xCamAslVal")] in ["<null>","any"])) then
		{
			xCam_Slo = false;xCam_List_Status set[6,0];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
			{if(!(format["%1",(_x getvariable "xCamSlopeVal")] in ["<null>","any"])) then {if((call compile (_x getvariable "xCamSlopeVal")) == 1) then {_x setVariable ["xCamSlopeVal","0",false];_x setVectorUp [0,0,1]}}} foreach xCam_Selected_Objects;
			if((call compile (xCam_Ref_Obj getvariable "xCamAslVal")) == -100) then
			{
				if(_sh == 0) then
				{
					_tH = ((ATLtoASL (getPosATL xCam_Ref_Obj)) select 2);
					{
						_data = call compile (_x getvariable "xCamObjData");
						_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1)];
						_x setVariable ["xCamAslVal",format["%1",_tH],false];
						_x setposASL [(_pos select 0),(_pos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
					}	foreach xCam_Selected_Objects;
				}
				else
				{
					{
						_data = call compile (_x getvariable "xCamObjData");
						_tH = ((ATLtoASL (getPosATL _x)) select 2);
						_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1)];
						_x setVariable ["xCamAslVal",format["%1",_tH],false];
						_x setposASL [(_pos select 0),(_pos select 1),(call compile (_x getvariable "xCamAslVal"))];_x setdir (_data select 1);
					}	foreach xCam_Selected_Objects;
				};
				[71,1] spawn xCam_fMessageBox;
			}
			else
			{
				if(_sh == 0) then
				{
					_xData = call compile (xCam_Ref_Obj getvariable "xCamObjData");
					_tH = ((call compile (_xData select 0)) select 2);
					{
						_data = call compile (_x getvariable "xCamObjData");
						_pos = [((call compile (_data select 0)) select 0),((call compile (_data select 0)) select 1),_tH];
						_data set[0,[(_pos select 0),(_pos select 1),(_pos select 2)] call KK_fPositionToString];
						_x setVariable ["xCamObjData",format["%1",_data],false];_x setVariable ["xCamAslVal","-100",false];
						_x setposATL _pos;_x setdir (_data select 1);
					}	foreach xCam_Selected_Objects;
				}
				else
				{
					{_x setVariable ["xCamAslVal","-100",false]} foreach xCam_Selected_Objects;
				};
				[72,1] spawn xCam_fMessageBox;
			};
		};
		{
			_data = call compile (_x getvariable "xCamObjData");
			_data set[0,[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString];
			_x setVariable ["xCamObjData",format["%1",_data],false];
			_x setVariable ["xCamOldValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
		}	foreach xCam_Selected_Objects;
		
		[xCam_Ref_Obj] call xCam_fCheckASL;
		xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
	};
	xCam_Press_U = 0;
}
else
{
	if((!(xCam_Unit_Selected == xCam_Logic)) || (!(isNull xCam_Mouse_Object))) then
	{
		if(xCam_Asl_Mode == 0) then
		{
			xCam_Slo = false;xCam_List_Status set[6,0];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
			if(!(isNull xCam_Mouse_Object)) then 
			{
				xCam_Mouse_Object setVariable ["xCamSlopeVal","0",false];xCam_Mouse_Object setVectorUp [0,0,1];
				xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Mouse_Object)) select 2);
				xCam_Mouse_Object setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
				xCam_Mouse_Object setVariable ["xCamOldValue",format["%1",[(call compile (xCam_Mouse_Object getvariable "xCamScaleVal")),(call compile (xCam_Mouse_Object getvariable "xCamAslVal")),(call compile (xCam_Mouse_Object getvariable "xCamPitchVal"))]],false];
			} 
			else 
			{
				xCam_Unit_Selected setVariable ["xCamSlopeVal","0",false];xCam_Unit_Selected setVectorUp [0,0,1];
				xCam_Asl_Value = ((ATLtoASL (getPosATL xCam_Unit_Selected)) select 2);
				xCam_Unit_Selected setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false];
				xCam_Unit_Selected setVariable ["xCamOldValue",format["%1",[(call compile (xCam_Unit_Selected getvariable "xCamScaleVal")),(call compile (xCam_Unit_Selected getvariable "xCamAslVal")),(call compile (xCam_Unit_Selected getvariable "xCamPitchVal"))]],false];
			};
			if((xCam_Key_Para select 5) == 1) then
			{
				xCam_Asl_Mode = 2;[82,1] spawn xCam_fMessageBox;
			}
			else
			{
				xCam_Asl_Mode = 1;[71,1] spawn xCam_fMessageBox;
			};
			xCam_Key_Para set[3, 0];xCam_List_Status set[5,1];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
		} 
		else 
		{
			if((xCam_Key_Para select 5) == 1) then
			{
				xCam_Asl_Mode = 2;xCam_List_Status set[5,1];[82,1] spawn xCam_fMessageBox;
			}
			else
			{
				xCam_Asl_Value = -100;xCam_Asl_Mode = 0;xCam_List_Status set[5,0];[72,1] spawn xCam_fMessageBox;
				((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
				if(!(isNull xCam_Mouse_Object)) then 
				{
					if(!(format["%1",(xCam_Mouse_Object getvariable "xCamProName")] in ["<null>","any"])) then
					{
						xCam_Mouse_Object setVariable ["xCamAslVal","-100",false];
						xCam_Mouse_Object setVariable ["xCamOldValue",format["%1",[(call compile (xCam_Mouse_Object getvariable "xCamScaleVal")),(call compile (xCam_Mouse_Object getvariable "xCamAslVal")),(call compile (xCam_Mouse_Object getvariable "xCamPitchVal"))]],false];
					};
				} 
				else 
				{
					xCam_Key_Para set[3, ((getPosATL xCam_Unit_Selected) select 2)];
					if(!(format["%1",(xCam_Unit_Selected getvariable "xCamProName")] in ["<null>","any"])) then
					{
						xCam_Unit_Selected setVariable ["xCamAslVal","-100",false];
						xCam_Unit_Selected setVariable ["xCamOldValue",format["%1",[(call compile (xCam_Unit_Selected getvariable "xCamScaleVal")),(call compile (xCam_Unit_Selected getvariable "xCamAslVal")),(call compile (xCam_Unit_Selected getvariable "xCamPitchVal"))]],false];
					};
				};
			};
		};
	}
	else
	{
		if(xCam_Asl_Mode > 0) then
		{
			xCam_Asl_Value = -100;xCam_Asl_Mode = 0;xCam_List_Status set[5,0];[72,1] spawn xCam_fMessageBox;
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
		}
		else
		{
			[45,1] spawn xCam_fMessageBox;
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);