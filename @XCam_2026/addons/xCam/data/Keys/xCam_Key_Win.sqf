//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_pos1","_pos2","_data","_cdata","_action","_i","_def"];

_data = [];_cdata = [];_action = 0;_i = 0;

_def =	[
			[
				[
					[5004,"Orientation","Randomize the orientation of all selected objects (use mousewheel to change value)"],
					[5005,"Position X","Randomize the x position of all selected objects (use mousewheel to change value)"],
					[5006,"Position Y","Randomize the y position of all selected objects (use mousewheel to change value)"],
					[5007,"Position Z","Randomize the z position of all selected objects (use mousewheel to change value)"],
					[5008,"Position A","All objects swap their positions to each other."],
					[5009,"Reset all","Resets all changes to the last saved value"]
				],
				[
					[5026,"Range of the random orientation"],
					[5027,"Maximum value for the random x deviance"],
					[5028,"Maximum value for the random y deviance"],
					[5019,"Maximum value for the random z deviance"],
					[5020,"Percentage, how many objects are affected by the change."]
				]
			],
			[
				[
					[5004,"Orientation","Randomize the orientation for the next brush object (use mousewheel to change value)"],
					[5005,"Position Z","Randomize the z position for the next brush object (use mousewheel to change value)"],
					[5006,"Scaling","Randomize the scale value for the next brush object (use mousewheel to change value)"],
					[5007,"PitchBank","Randomize the pitchbank value for the next brush object (use mousewheel to change value)"],
					[5008,"Scale mode","Change scale mode between 'up & down', 'only up', 'only down'"],
					[5009,"Reset all","Resets all values to zero"]
				],
				[
					[5026,"Range of the random orientation"],
					[5027,"Range of the random z position"],
					[5028,"Range of the random scale value"],
					[5019,"Range of the random pitchbank value"],
					[5020,"-1 = 'only down', 0 = 'up & down', 1 = 'only up'"]
				]
			],
			[
				[
					[5004,"Orientation","Increases the rotation for each object copy by this value"],
					[5005,"Position X","Changes the position x for each object copy by this value"],
					[5006,"Position Y","Changes the position y for each object copy by this value"],
					[5007,"Position Z","Changes the position z for each object copy by this value"],
					[5008,"Randomize A","Randomize all values for each object copy"],
					[5009,"Reset all","Resets all values to zero"]
				],
				[
					[5026,"Value for the next change for the rotation"],
					[5027,"Value for the next change for the x position"],
					[5028,"Value for the next change for the y position"],
					[5019,"Value for the next change for the z position"],
					[5020,"Value for the next random change for all settings"]
				]
			],
			[
				[
					[5004,"Grid size","Changes the count of the visible cells"],
					[5005,"Cell size","Changes the size of the cells"],
					[5006,"Grid height","Changes the ATL height of the grid"],
					[5007,"Grid mode","Without any function atm"],
					[5008,"Grid color","Changes the color of the whole grid"],
					[5009,"Reset all","Resets all values to zero"]
				],
				[
					[5026,"Current used grid size"],
					[5027,"Current used cell size"],
					[5028,"Current used ATL height"],
					[5019,"Current used grid mode"],
					[5020,"Current used color mode"]
				]
			]
		];

if((count xCam_Selected_Objects > 0) || (!(isNull xCam_Mouse_Object)) || (xCam_Brush_Typ in [3,5])) then
{
	if((!(isNull xCam_Mouse_Object)) || (xCam_Brush_Typ in [3,5])) then
	{
		ctrlSetText[5002, "Randomize"];_action = 1;
		{ctrlSetText[(_x select 0), (_x select 1)]} foreach ((_def select 1) select 0);
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 2)} foreach ((_def select 1) select 0);
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 1)} foreach ((_def select 1) select 1);
	}
	else
	{
		ctrlSetText[5002, "Randomize"];_action = 1;
		{ctrlSetText[(_x select 0), (_x select 1)]} foreach ((_def select 0) select 0);
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 2)} foreach ((_def select 0) select 0);
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 1)} foreach ((_def select 0) select 1);
	};
}
else
{
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		ctrlSetText[5002, "Automatic"];_action = 2;
		{ctrlSetText[(_x select 0), (_x select 1)]} foreach ((_def select 2) select 0);
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 2)} foreach ((_def select 2) select 0);
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 1)} foreach ((_def select 2) select 1);
	}
	else
	{
		if(((xCam_Visual_Val select 5) select 2) == 1) then
		{
			ctrlSetText[5002, "Terrain visualisation"];_action = 3;
			{ctrlSetText[(_x select 0), (_x select 1)]} foreach ((_def select 3) select 0);
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 2)} foreach ((_def select 3) select 0);
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 0)) ctrlSetTooltip (_x select 1)} foreach ((_def select 3) select 1);
		}
		else
		{
			ctrlSetText[5002, "Player list"];_action = 4;
		};
	};
};

if(_action > 0) then
{
	_pos1 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5002));
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5002) ctrlSetPosition [(xCam_Cam_Para select 3) - ((_pos1 select 2) / 2),(xCam_Cam_Para select 4),(_pos1 select 2),(_pos1 select 3)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5002) ctrlCommit 0;
	{
		_pos2 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 2)));
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 2)) ctrlSetPosition [(((xCam_Cam_Para select 3) + (_x select 0)) - ((_pos1 select 2) / 2)),(xCam_Cam_Para select 4) + (_x select 1),(_pos2 select 2),(_pos2 select 3)];
		((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 2)) ctrlCommit 0;

	}	foreach xCam_Ctrl_Win_Lst;
	
	if(xCam_Brush_Typ == 3) then
	{
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 0),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 1),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2) + (0.1 * SafeZoneW),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5000,5001];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5031,5032,5033,5034];
		{ctrlshow [_x, true];ctrlenable [_x, true]} foreach	[5031,5032,5033,5034];
		for "_i" from 0 to ((count xCam_Multi_List_E) - 1) do
		{
			_index = lbAdd [5031, (xCam_Multi_List_E select _i)];
			lbSetData [5031, _index, (xCam_Multi_List_E select _i)];
			lbSetTooltip [5031, _index, (xCam_Multi_List_E select _i)];
			if(_i == 0) then
			{
				lbsetcolor[5031, _index, ((cXam_Color_Array select 18) select 0)];
			}
			else
			{
				if((xCam_Multi_List_V select _i) == 0) then {lbsetcolor[5031, _index, ((cXam_Color_Array select 7) select 0)]} else {lbsetcolor[5031, _index, ((cXam_Color_Array select 9) select 0)]};
			};
		};
		lbSetCurSel [5031, 0];ctrlsettext[5033, format["%1",(xCam_Multi_List_V select 0)]];
	}
	else
	{
		if(count xCam_Selected_Objects > 1) then
		{
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 0),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 1),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2) + (0.1 * SafeZoneW),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5000,5001];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5031,5032,5033,5034];
			{ctrlshow [_x, true];ctrlenable [_x, true]} foreach	[5031,5032,5033,5034];
			_index = lbAdd [5031, "Setting range"];lbSetData [5031, _index, "Setting range"];lbsetcolor[5031, _index, ((cXam_Color_Array select 7) select 0)];
			_index = lbAdd [5031, "X-Axis scattering"];lbSetData [5031, _index, "x-axis scattering"];lbsetcolor[5031, _index, ((cXam_Color_Array select 7) select 0)];
			_index = lbAdd [5031, "Y-Axis scattering"];lbSetData [5031, _index, "y-axis scattering"];lbsetcolor[5031, _index, ((cXam_Color_Array select 7) select 0)];
			_index = lbAdd [5031, "Z-Axis scattering"];lbSetData [5031, _index, "z-axis scattering"];lbsetcolor[5031, _index, ((cXam_Color_Array select 7) select 0)];
			lbSetCurSel [5031, 0];ctrlsettext[5033, "0.1"];
		}
		else
		{
			if(_action < 4) then
			{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 0),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 1),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2) + (0.1 * SafeZoneW),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5000,5001];
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5031,5032,5033,5034];
				{ctrlshow [_x, true];ctrlenable [_x, true]} foreach	[5031,5032,5033,5034];lbclear 5031;
				_index = lbAdd [5031, "Setting range"];lbSetData [5031, _index, "Setting range"];lbsetcolor[5031, _index, ((cXam_Color_Array select 7) select 0)];
				lbSetCurSel [5031, 0];ctrlsettext[5033, "0.1"];
			};
		};
	};
	
	if(_action < 3) then
	{
		{ctrlshow [_x, true];ctrlenable [_x, true]} foreach	[5000,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5026,5027,5028,5019,5020,5021,5022,5023,5024,5025];
		if((ctrlText 5002) == "Randomize") then 
		{
			if((!(isNull xCam_Mouse_Object)) || (xCam_Brush_Typ in [3,5])) then
			{
				xCam_Random_Values set[0, 360];
				{ctrlSetText[(_x select 0), format["%1",(xCam_Brush_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
			}
			else
			{
				xCam_Random_Values set[0, 0];
				{ctrlSetText[(_x select 0), format["%1",(xCam_Random_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
			};
		}
		else
		{
			{ctrlSetText[(_x select 0), format["%1",(xCam_Automatic_Values select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
		};

		waituntil{!xCam_Key_Win};
		ctrlshow [2750, true];ctrlenable [2750, true];lbclear 5031;
		{
			_data = call compile (_x getvariable "xCamObjData");
			_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),(_data select 2)];
			if(!((call compile (_x getvariable "xCamAslVal")) == -100)) then {_x setVariable ["xCamAslVal",format["%1",((getPosASL _x) select 2)],false]};
			_x setVariable ["xCamObjData",format["%1",_cdata],false];
		}	foreach xCam_Selected_Objects;
		
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 0),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 1),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2) - (0.1 * SafeZoneW),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5000,5001];
		
		if((ctrlText 5002) == "Randomize") then 
		{
			if((!(isNull xCam_Mouse_Object)) || (xCam_Brush_Typ == 3)) then
			{
				{xCam_Brush_Values set[(_x select 1), (call compile (ctrlText (_x select 0)))]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
			}
			else
			{
				{xCam_Random_Values set[(_x select 1), (call compile (ctrlText (_x select 0)))]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
			};
		}
		else
		{
			{xCam_Automatic_Values set[(_x select 1), (call compile (ctrlText (_x select 0)))]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
		};
		{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [5000,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5026,5027,5028,5019,5020,5021,5022,5023,5024,5025,5031,5032,5033,5034];
		ctrlshow [2750, false];ctrlenable [2750, false];
	}
	else
	{
		if(_action == 4) then
		{
			{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [5000,5001,5002,5003,5009,5015,5029,5030];ctrlenable [5009, false];
			lbclear 5029;
			xCam_Player_Array = [player];
			{if(isPlayer _x) then {if(!(_x == player)) then {xCam_Player_Array pushback _x}}} foreach playableUnits;
			_index = lbAdd [5029, ""];lbSetData [5029, _index, ""];lbSetCurSel [5029, 0];
			lbSetCurSel [5029, 0];
			{_index = lbAdd [5029, format["%1",(name _x)]];lbSetData [5029, _index, _x]} foreach xCam_Player_Array;
			waituntil{!xCam_Key_Win};
			lbSetCurSel [5029, 0];
			{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [5000,5001,5002,5003,5009,5015,5029,5030];
		}
		else
		{
			//xCam_Terrain_Grid = [10,5,0.5,1,0];
			{ctrlshow [_x, true];ctrlenable [_x, true]} foreach	[5000,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5026,5027,5028,5019,5020,5021,5022,5023,5024,5025];
			{ctrlSetText[(_x select 0), format["%1",(xCam_Terrain_Grid select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
			waituntil{!xCam_Key_Win};
			_data = ["xCam\xCamSettings", "Terrain_Vis", "set_0", xCam_Terrain_Grid] call iniDB_write;
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetPosition [((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 0),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 1),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 2) - (0.1 * SafeZoneW),((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach [5000,5001];
			{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [5000,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5026,5027,5028,5019,5020,5021,5022,5023,5024,5025,5031,5032,5033,5034];
			ctrlshow [2750, false];ctrlenable [2750, false];
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);