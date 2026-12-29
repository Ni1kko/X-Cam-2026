//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_entry","_a","_action","_array","_edit","_insert"];

_entry = "";_a = 0;_action = true;_insert = "";

_edit =		[
				[xCam_Edit_Values,0],[xCam_Edit_Values,1],[xCam_Edit_Values,2],
				[xCam_Edit_Values,3],[xCam_Edit_Values,4],[xCam_Edit_Values,5],
				[xCam_Edit_Values,6],[xCam_Edit_Values,7],[xCam_Edit_Values,8],
				[xCam_Edit_Values,9],[xCam_Edit_Values,10],[xCam_Edit_Values,11],
				[xCam_Edit_Values,12],[xCam_Edit_Values,13],[xCam_Edit_Values,14],
				[xCam_Edit_Values,15],[xCam_Edit_Values,16],[xCam_Edit_Values,17],
				[xCam_Edit_Values,18],[xCam_Edit_Values,19],[xCam_Edit_Values,20]
			];
_array =	[
				[xCam_Cam_Para,14],[xCam_Cam_Para,13],[xCam_Cam_Para,8],
				[xCam_Cam_Para,9],[xCam_Cam_Para,10],[xCam_Cam_Para,11],
				[xCam_Cam_Delay,0],[xCam_Cam_Delay,1],[xCam_Cam_Delay,2],
				[xCam_Cam_Delay,3],[xCam_Cam_Para,15],[xCam_Cam_Para,16]
			];

while{_action} do
{
	_entry = ["xCam\xCamSettings", "Colorsets", format["idx_%1",_a], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(_entry == "")) then
		{
			xCam_Color_InUse pushback _entry;
		};
		_a = _a + 1;
	}
	else
	{
		_action = false;
	};
};
_action = true;_a = 0;
_entry = ["xCam\xCamSettings", "Camera", "set_11", "STRING"] call iniDB_read;
if(!(str(inidb_errno) == "true")) then
{
	_insert = ["xCam\xCamSettings", "Camera", "set_11", 0.7] call iniDB_write;
};
while{_action} do
{
	_entry = ["xCam\xCamSettings", "Camera", format["set_%1",_a], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(_entry == "")) then
		{
			((_array select _a) select 0) set[((_array select _a) select 1),(call compile _entry)];
		};
		_a = _a + 1;
	}
	else
	{
		_action = false;
	};
};

_action = true;_a = 0;

while{_action} do
{
	_entry = ["xCam\xCamSettings", "Edit", format["set_%1",_a], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(_entry == "")) then
		{
			if(!(_a == 14)) then
			{
				((_edit select _a) select 0) set[((_edit select _a) select 1),(call compile _entry)];
			}
			else
			{
				((_edit select _a) select 0) set[((_edit select _a) select 1),_entry];
			};
		};
		_a = _a + 1;
	}
	else
	{
		_action = false;
	};
};

_action = true;_a = 1;

while{_action} do
{
	_entry = ["xCam\xCamSettings", "Surface", format["set_%1",_a], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		if(!(_entry == "")) then
		{
			xCam_Multi_List_E set[(count xCam_Multi_List_E), _entry];
			xCam_Multi_List_V set[(count xCam_Multi_List_V), 0];
		};
		_a = _a + 1;
	}
	else
	{
		_action = false;
	};
};

_entry = ["xCam\xCamSettings", "List_Status", "set_0", "STRING"] call iniDB_read;
if(str(inidb_errno) == "true") then
{
	xCam_List_Status = (call compile _entry);
	{[0,0,0,0,_x,2] spawn xCam_fPressList} foreach [0,1,2,3,4];
};
_entry = ["xCam\xCamSettings", "Terrain_Vis", "set_0", "STRING"] call iniDB_read;
if(str(inidb_errno) == "true") then
{
	xCam_Terrain_Grid = (call compile _entry);
}
else
{
	_entry = ["xCam\xCamSettings", "Terrain_Vis", "set_0", xCam_Terrain_Grid] call iniDB_write
};