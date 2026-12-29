//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_btn","_xcord","_ycord","_mode","_ctrls","_id","_a","_dif","_textC","_array","_obj"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_ycord = _this select 3;_mode = _this select 4;_ctrls = [];_id = 0;_a = -1;_dif = 0;_textC = [];_array = [];_obj = objNull;

if(_mode < 6) then
{
	_ctrls = [42,48,53,58,63,88];_a = 0;
	_textC = [[0,1,0,1],[0,0.75,1,1],[1,0.5,0,1],[1,1,0,1],[1,1,1,1],[0.75,0.5,0.25,1]];
	_dif = ((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_ctrls select _mode))) select 1) - ((ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 42)) select 1);
	
	if(_mode == 5) then
	{
		{sliderSetspeed [_x, 0.002, 0.002];sliderSetRange [_x, 0, 2]} foreach [97,99,101];
		ctrlsettext[71, "Copy distance & Rotation axis"];ctrlsettext[96, "x-axis"];ctrlsettext[98, "y-axis"];ctrlsettext[100, "z-axis"];ctrlsettext[86, "Load"];
	}
	else
	{
		{sliderSetspeed [_x, 0.1, 0.1];sliderSetRange [_x, 0, 1]} foreach [97,99,101];
		ctrlsettext[71, "Detail"];ctrlsettext[96, "Red"];ctrlsettext[98, "Green"];ctrlsettext[100, "Blue"];ctrlsettext[86, "Color"];
	};
	
	if((xCam_Visual_Val select 6) > -1) then
	{
		if((xCam_Visual_Val select 6) == _mode) then
		{
			xCam_Visual_Val set[6, -1];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Vis_obj + xCam_Ctrl_Pos_Vis_obj_2 + xCam_Ctrl_Pos_Vis_obj_3;
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0} foreach xCam_Ctrl_Pos_Vis_obj + xCam_Ctrl_Pos_Vis_obj_2 + xCam_Ctrl_Pos_Vis_obj_3;
			{ctrlshow [(_x select 1), false];ctrlenable [(_x select 1), false]} foreach xCam_Ctrl_Pos_Vis_obj + xCam_Ctrl_Pos_Vis_obj_3;
			if(xCam_nMode == 3) then {{[_x,1,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		}
		else
		{
			xCam_Visual_Val set[6, _mode];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + _dif,((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Vis_obj + xCam_Ctrl_Pos_Vis_obj_2 + xCam_Ctrl_Pos_Vis_obj_3;
			if(_mode == 5) then
			{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0} foreach xCam_Ctrl_Pos_Vis_obj;
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach xCam_Ctrl_Pos_Vis_bb;
			}
			else
			{
				{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach xCam_Ctrl_Pos_Vis_obj;
			};
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach xCam_Ctrl_Pos_Vis_obj_2 + xCam_Ctrl_Pos_Vis_obj_3;
			[_mode] call xCam_fMoveCtrls;
			if(xCam_nMode == 3) then {{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		};
	}
	else
	{
		xCam_Visual_Val set[6, _mode];
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + _dif,((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Vis_obj + xCam_Ctrl_Pos_Vis_obj_2 + xCam_Ctrl_Pos_Vis_obj_3;
		if(_mode == 5) then
		{
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0} foreach xCam_Ctrl_Pos_Vis_obj;
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach xCam_Ctrl_Pos_Vis_bb;
		}
		else
		{
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach xCam_Ctrl_Pos_Vis_obj;
		};
		{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach xCam_Ctrl_Pos_Vis_obj_2 + xCam_Ctrl_Pos_Vis_obj_3;
		[_mode] call xCam_fMoveCtrls;
		if(xCam_nMode == 3) then {{[_x,0,1] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		sleep 0.1;
		{ctrlshow [(_x select 1), true];ctrlenable [(_x select 1), true]} foreach xCam_Ctrl_Pos_Vis_obj;
	};
	if(_mode < 5) then 
	{
		{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [150,1903,107,108];
		if(ctrlVisible 95) then
		{
			{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [102,103];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [102,103];
		};
	} 
	else 
	{
		{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [102,103];
		{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [150,1903];
		if(ctrlVisible 95) then
		{
			{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [150,1903,107,108];
			{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [150,1903,107,108];
		};
	};
}
else
{
	_id = _this select 5;
	if(_id < 6) then
	{
		_array = [[43,44,45,46,47],[49,50,51,52],[54,55,56,57],[59,60,61,62],[64,65,66,67],[89,90,91]];
		_ctrls = (_array select _id);
		_a = _ctrls find _mode;
		if(((xCam_Visual_Val select _id) select _a) == 0) then {(xCam_Visual_Val select _id) set[_a,1];ctrlsettext[(_ctrls select _a), "X"]} else {(xCam_Visual_Val select _id) set[_a,0];ctrlsettext[(_ctrls select _a), ""]};
	}
	else
	{
		if((xCam_nMode) == 3) then
		{
			if(!(xCam_Cur_Obj_Group == "")) then
			{
				if(isNull xCam_Working_Dummy) then
				{
					xCam_Working_Dummy = createVehicle ["Sign_Arrow_Green_F", [0,0,0], [], 0, "NONE"];
					
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 41) ctrlSetPosition [((xCam_Ctrl_Working_H select 0) select 0),((xCam_Ctrl_Working_H select 0) select 1),((xCam_Ctrl_Working_H select 0) select 2),((xCam_Ctrl_Working_H select 0) select 3) + (0.46 * SafeZoneH)];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 68) ctrlSetPosition [((xCam_Ctrl_Working_H select 1) select 0),((xCam_Ctrl_Working_H select 1) select 1),((xCam_Ctrl_Working_H select 1) select 2),((xCam_Ctrl_Working_H select 1) select 3) + (0.46 * SafeZoneH)];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 69) ctrlSetPosition [((xCam_Ctrl_Working_H select 2) select 0),((xCam_Ctrl_Working_H select 2) select 1) + (0.46 * SafeZoneH),((xCam_Ctrl_Working_H select 2) select 2),((xCam_Ctrl_Working_H select 2) select 3)];
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [41,68,69];
					sleep 0.2;
					{ctrlshow [_x, true];ctrlenable [_x, true]} foreach [600,601,602,603,1904,1905,1906,1907];
				}
				else
				{
					_obj = xCam_Working_Dummy;
					xCam_Working_Dummy = objNull;
					deletevehicle _obj;
					{ctrlshow [_x, false];ctrlenable [_x, false]} foreach [600,601,602,603,1904,1905,1906,1907];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 41) ctrlSetPosition [((xCam_Ctrl_Working_H select 0) select 0),((xCam_Ctrl_Working_H select 0) select 1),((xCam_Ctrl_Working_H select 0) select 2),((xCam_Ctrl_Working_H select 0) select 3)];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 68) ctrlSetPosition [((xCam_Ctrl_Working_H select 1) select 0),((xCam_Ctrl_Working_H select 1) select 1),((xCam_Ctrl_Working_H select 1) select 2),((xCam_Ctrl_Working_H select 1) select 3)];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 69) ctrlSetPosition [((xCam_Ctrl_Working_H select 2) select 0),((xCam_Ctrl_Working_H select 2) select 1),((xCam_Ctrl_Working_H select 2) select 2),((xCam_Ctrl_Working_H select 2) select 3)];
					{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.2} foreach [41,68,69];
				};
				/*
				switch (xCam_Visual_Val select 8) do
				{
					case 0:	{ctrlsettext[92, "E"];xCam_Visual_Val set[8, 1]};
					case 1:	{ctrlsettext[92, "A"];xCam_Visual_Val set[8, 2]};
					case 2:	{ctrlsettext[92, "D"];xCam_Visual_Val set[8, 0]};
					default	{};
				};
				*/
			}
			else
			{
				[0,1] spawn xCam_fMessageBox;
			};
		}
		else
		{
			[95,1] spawn xCam_fMessageBox;
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);