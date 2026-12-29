//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_btn","_xcord","_ycord","_id","_leds","_mode","_entry","_isDB"];

_ctrl = _this select 0;_btn = _this select 1;_xcord = _this select 2;_ycord = _this select 3;_id = _this select 4;_mode = _this select 5;_entry = "";_isDB = false;

_lists =	[
				[[4000,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4017,4019,4021,4013,4014,4018,4020,4022,4015,4016],"Fav_Val"],[[4100,4101,4102,4103,4104,4105,4106,4107,4108,4109,4110,4111,4112,4117,4113,4114,4118,4115,4116],"Pre_Val"],
				[[4200,4201,4202,4203,4204,4205,4206,4207,4208,4209,4210,4211,4212,4213,4214,4215,4216,4217,4218,4219,4220,4221],"Hot_Val"],[[4300,4301,4302,4303,4304,4305,4306,4307,4308,4309,4310,4311,4312,4313,4314,4315,4316],"Sys_Val"],
				[[4400,4401,4402,4403,4404,4405,4406,4407,4408,4409,4410,4411,4412,4413,4414,4415,4416,4417,4418],"Sea_Val"]
			];
			
_leds = [1720,1721,1722,1723,1724,1725,1726,1729];

switch (_mode) do
{
	case 0:	{
				if((xCam_List_Status select _id) == 0) then
				{
					xCam_List_Status set[_id,1];
					[((_lists select _id) select 1)] call xCam_fLoadCtrlSize;
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlCommit 0.3;
					{ctrlenable [_x, true];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach ((_lists select _id) select 0);
					if(_id == 3) then {lbclear 4305};
				} 
				else 
				{
					xCam_List_Status set[_id,0];
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlCommit 0;
					{ctrlenable [_x, false];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach ((_lists select _id) select 0);
				};
				_isDB = "xCam\xCamSettings" call iniDB_exists;
				if(_isDB) then {_entry = ["xCam\xCamSettings", "List_Status", "set_0", xCam_List_Status] call iniDB_write};
			};
	case 1:	{
				if((xCam_List_Status select _id) == 1) then
				{
					[((_lists select _id) select 1)] call xCam_fLoadCtrlSize;
					{ctrlenable [_x, true];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach ((_lists select _id) select 0);
				};
			};
	case 2:	{
				[((_lists select _id) select 1)] call xCam_fLoadCtrlSize;
				{ctrlenable [_x, false];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach ((_lists select _id) select 0);
			};
	case 3:	{
				[((_lists select _id) select 1),0] call xCam_fLoadCtrlSize;
				sleep 0.5;
				{[0,0,0,0,2,_x] spawn xCam_fButtonMove} foreach [5,6,7,8,9];
			};
	case 4:	{
				{[0,0,0,0,3,_x] spawn xCam_fButtonMove} foreach [5,6,7,8,9];
			};
	case 5:	{
				[(xCam_Key_Para select 0)] execVM "\xCam\xCam\data\Keys\xCam_Key_U.sqf";
			};
	case 6:	{
				[] execVM "\xCam\xCam\data\Keys\xCam_Key_I.sqf";
			};
	case 7:	{
				if(!(xCam_Sim)) then
				{
					xCam_Sim = true;xCam_List_Status set[_id,1];[77,1] spawn xCam_fMessageBox;
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlCommit 0.3;
					if(count xCam_Selected_Objects > 0) then
					{
						{_x allowDamage true;_x enableSimulation true} foreach xCam_Selected_Objects;
					}
					else
					{
						if(isNull xCam_Mouse_Object) then
						{
							if(!(xCam_Unit_Selected == xCam_Logic)) then
							{
								xCam_Unit_Selected allowDamage true;xCam_Unit_Selected enableSimulation true;
							};
						}
						else
						{
							xCam_Unit_Selected allowDamage true;xCam_Unit_Selected enableSimulation true;
						};
					};
				}
				else
				{
					xCam_Sim = false;xCam_List_Status set[_id,0];[78,1] spawn xCam_fMessageBox;
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_leds select _id)) ctrlCommit 0.3;
					if(count xCam_Selected_Objects > 0) then
					{
						{_x allowDamage false;_x enableSimulation false} foreach xCam_Selected_Objects;
					}
					else
					{
						if(isNull xCam_Mouse_Object) then
						{
							if(!(xCam_Unit_Selected == xCam_Logic)) then
							{
								xCam_Unit_Selected allowDamage false;xCam_Unit_Selected enableSimulation false;
							};
						}
						else
						{
							xCam_Unit_Selected allowDamage false;xCam_Unit_Selected enableSimulation false;
						};
					};
				};
			};
	Default {};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);