//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_id","_mode"];

_id = _this select 0;_mode = _this select 1;_typ = _this select 2;

_lists =	[
				[[4000,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4017,4019,4021,4013,4014,4018,4020,4022,4015,4016],"Fav_Val"],[[4100,4101,4102,4103,4104,4105,4106,4107,4108,4109,4110,4111,4112,4117,4113,4114,4118,4115,4116],"Pre_Val"],
				[[4200,4201,4202,4203,4204,4205,4206,4207,4208,4209,4210,4211,4212,4213,4214,4215,4216,4217,4218,4219,4220,4221],"Hot_Val"],[[4300,4301,4302,4303,4304,4305,4306,4307,4308,4309,4310,4311,4312,4313,4314,4315,4316],"Sys_Val"],
				[[4400,4401,4402,4403,4404,4405,4406,4407,4408,4409,4410,4411,4412,4413,4414,4415,4416,4417,4418],"Sea_Val"]
			];
			
switch (_typ) do
{
	case 0:	{
				if(_mode == 0) then
				{
					if((xCam_List_Status select _id) == 1) then
					{
						{ctrlenable [_x, false];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0.1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3} foreach ((_lists select _id) select 0);
					}; 
				}
				else
				{
					if((xCam_List_Status select _id) == 1) then
					{
						{ctrlenable [_x, true];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3} foreach ((_lists select _id) select 0);
					};
				};
			};
	case 1:	{
				if(_mode == 1) then
				{
					if((xCam_List_Status select _id) == 1) then
					{
						{ctrlenable [_x, true];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3} foreach ((_lists select _id) select 0);
						if(_id == 2) then
						{
							if(xCam_Info_Status == 0) then
							{
								ctrlSetText[4202, "Object info"];
								ctrlshow [4217, true];ctrlenable [4217, true];ctrlshow [4205, false];ctrlenable [4205, false];
							}
							else
							{
								ctrlSetText[4202, "Positions"];
								ctrlshow [4217, false];ctrlenable [4217, false];ctrlshow [4205, true];ctrlenable [4205, true];
							};
						};
					};
					{ctrlenable [_x, true]} foreach [1704,1706,1708,1710,1712,1714,1716,1727];
				}
				else
				{
					{ctrlenable [_x, false];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach ((_lists select _id) select 0);
					{ctrlenable [_x, false]} foreach [1704,1706,1708,1710,1712,1714,1716,1727];
				};
			};
	case 2:	{
				if(_mode == 0) then
				{
					if((xCam_List_Status select _id) == 1) then
					{
						{ctrlenable [_x, false];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0} foreach ((_lists select _id) select 0);
					};
				}
				else
				{
					if((xCam_List_Status select _id) == 1) then
					{
						{ctrlenable [_x, true];((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.3} foreach ((_lists select _id) select 0);
					};
				};
			};
	Default {};
};