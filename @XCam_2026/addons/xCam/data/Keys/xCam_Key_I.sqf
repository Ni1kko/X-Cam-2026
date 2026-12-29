//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data","_pos","_obj","_data","_tH","_xData"];

_data = [];_pos = [];_obj = objNull;_data = [];_tH = 0;_xData = [];

if(count xCam_Selected_Objects > 0) then
{
	if(!(format["%1",(xCam_Ref_Obj getvariable "xCamSlopeVal")] in ["<null>","any"])) then
	{
		if((call compile (xCam_Ref_Obj getvariable "xCamSlopeVal")) == 1) then
		{
			xCam_Slo = false;xCam_List_Status set[6,0];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		}
		else
		{
			xCam_Asl_Value = -100;xCam_Asl_Mode = 0;xCam_List_Status set[5,0];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
			xCam_Slo = true;xCam_List_Status set[6,1];
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		};
	};
	{
		if(!(format["%1",(_x getvariable "xCamSlopeVal")] in ["<null>","any"])) then
		{
			if((call compile (_x getvariable "xCamSlopeVal")) == 0) then
			{
				if(!(format["%1",(_x getvariable "xCamAslVal")] in ["<null>","any"])) then 
				{
					if(!((call compile (_x getvariable "xCamAslVal")) == -100)) then 
					{	
						_x setVariable ["xCamAslVal","-100",false];
					};
				};
				_x setVariable ["xCamSlopeVal","1",false];
				_x setVectorUp (surfacenormal (getPosATL _x));
			}
			else
			{
				_x setVariable ["xCamSlopeVal","0",false];
				_x setVectorUp [0,0,1];
			};
			
		};
	}	foreach xCam_Selected_Objects;
	xCam_Coordinates = xCam_Selected_Objects call xCam_fSetObjectBox;
}
else
{
	if((!(xCam_Unit_Selected == xCam_Logic)) || (!(isNull xCam_Mouse_Object))) then
	{
		if(xCam_Slo) then
		{
			if(!(isNull xCam_Mouse_Object)) then 
			{
				xCam_Mouse_Object setVariable ["xCamSlopeVal","0",false];
				xCam_Mouse_Object setVectorUp [0,0,1];
			} 
			else 
			{
				xCam_Unit_Selected setVariable ["xCamSlopeVal","0",false];
				xCam_Unit_Selected setVectorUp [0,0,1];
			};
			xCam_Slo = false;xCam_List_Status set[6,0];[85,1] spawn xCam_fMessageBox;
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		} 
		else 
		{
			if(!(isNull xCam_Mouse_Object)) then 
			{
				if(!(format["%1",(xCam_Mouse_Object getvariable "xCamAslVal")] in ["<null>","any"])) then 
				{
					if(!((call compile (xCam_Mouse_Object getvariable "xCamAslVal")) == -100)) then 
					{	
						xCam_Mouse_Object setVariable ["xCamAslVal","-100",false];xCam_Asl_Value = -100;xCam_Asl_Mode = 0;
						xCam_List_Status set[5,0];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
					};
				};
				xCam_Mouse_Object setVariable ["xCamSlopeVal","1",false];
				xCam_Mouse_Object setVectorUp (surfacenormal (getPosATL xCam_Mouse_Object));
			} 
			else 
			{
				if(!(format["%1",(xCam_Unit_Selected getvariable "xCamAslVal")] in ["<null>","any"])) then 
				{
					if(!((call compile (xCam_Unit_Selected getvariable "xCamAslVal")) == -100)) then 
					{	
						xCam_Unit_Selected setVariable ["xCamAslVal","-100",false];xCam_Asl_Value = -100;xCam_Asl_Mode = 0;
						xCam_List_Status set[5,0];((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1725) ctrlCommit 0.3;
					};
				};
				xCam_Unit_Selected setVariable ["xCamSlopeVal","1",false];
				xCam_Unit_Selected setVectorUp (surfacenormal (getPosATL xCam_Unit_Selected));
			};
			xCam_Slo = true;xCam_List_Status set[6,1];[84,1] spawn xCam_fMessageBox;
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		};
	}
	else
	{
		if(xCam_Slo) then
		{
			xCam_Slo = false;xCam_List_Status set[6,0];[85,1] spawn xCam_fMessageBox;
			((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1726) ctrlCommit 0.3;
		}
		else
		{
			[45,1] spawn xCam_fMessageBox;
		};
	};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);