//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_data","_i","_c","_string","_od","_obj"];

_data = [];_i = 0;_c = 0;_string = "";_od = -1;_obj = objNull;

if(count xCam_Selected_Objects > 1) then
{
	if((!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object in xCam_Selected_Objects))) then
	{
		if((xCam_Key_Para select 0) == 1) then
		{
			[xCam_Nearest_Object,0] spawn xCam_fSelectObjGrp;
		}
		else
		{
			_obj = xCam_Nearest_Object;
			_scr = [0,57,0,0,0,1,0] spawn xCam_fKeyControl;
			waituntil {scriptdone _scr};
			[_obj] spawn xCam_fSelectObjGrp;
		};
	}
	else
	{
		if((ctrlenabled 4105) && (!((ctrlText 4102) in ["Object groups","Prefabs","Filter types"]))) then
		{
			if((lbsize 4105) > 2) then
			{
				xCam_Button_Action = 0;
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
				{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				ctrlSetText[2027, " Create different object groups from all filter entries ?"];
				ctrlSetText[1504, "Press [Ok] to confirm"];
				ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);

				waituntil{(xCam_Button_Action > 0)};

				if(xCam_Button_Action == 1) then
				{
					xCam_Button_Action = 0;xCam_Brush_Typ = 0;
					ctrlshow [2750, false];ctrlenable [2750, false];
					{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
					if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
				}
				else
				{
					_i = 1;xCam_Button_Action = 0;
					for "_i" from 1 to ((lbsize 4105) - 1) do
					{
						_string = format["xCam_Filter_%1",_i];
						if(!(format["%1",(call compile _string)] in ["<null>","any"])) then
						{
							_od = [0] call xCam_fGetNextGroup;
							{_x setVariable ["xCamPreId",format["%1",_od],false]} foreach (call compile _string);
						};
					};
					sleep 0.1;
					ctrlshow [2750, false];ctrlenable [2750, false];
					{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
					if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
					[70,1,((lbsize 4105) - 1)] spawn xCam_fMessageBox;
				};
			};
		}
		else
		{
			if([2] call xCam_fGetNextGroup) then
			{
				_od = [0] call xCam_fGetNextGroup;
				{_x setVariable ["xCamPreId",format["%1",_od],false]} foreach xCam_Selected_Objects;
				[34,1] spawn xCam_fMessageBox;
				if((ctrlText 4102) == "Object groups") then {[] spawn xCam_fRefreshObjGroups};
			}
			else
			{
				[33,1] spawn xCam_fMessageBox;
			};
		};
	};
}
else
{
	if(count xCam_PreSelected_Objects > 1) then
	{
		if([3] call xCam_fGetNextGroup) then
		{
			_od = [0] call xCam_fGetNextGroup;
			{_x setVariable ["xCamPreId",format["%1",_od],false]} foreach xCam_PreSelected_Objects;
			xCam_PreSelected_Objects = [];
			[34,1] spawn xCam_fMessageBox;
		}
		else
		{
			[33,1] spawn xCam_fMessageBox;
		};
	}
	else
	{
		if(!(xCam_Unit_Selected == xCam_Logic)) then
		{
			_obj = xCam_Unit_Selected;
			[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
			sleep 0.1;
			[_obj] spawn xCam_fSelectObjGrp;
		}
		else
		{
			if(count xCam_Selected_Objects == 1) then
			{
				[(xCam_Selected_Objects select 0)] spawn xCam_fSelectObjGrp;
			}
			else
			{
				if(!(isNull xCam_Nearest_Object)) then
				{
					[xCam_Nearest_Object] spawn xCam_fSelectObjGrp;
				};
			};
		};
	};
};
xCam_Object_Refresh = true;