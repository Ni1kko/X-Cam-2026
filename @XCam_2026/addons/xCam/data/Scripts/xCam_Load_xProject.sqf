//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_string","_action1","_action2","_action3","_i","_c","_a","_e","_isDB","_idx","_entry","_obj","_type","_pos","_dir","_data","_val","_first","_id"];

_string = _this select 0;_id = _this select 1;_i = 0;_c = 0;_a = 0;_e = 0;_action1 = true;_isDB = false;_idx = 0;_entry = "";_action2 = true;_action3 = true;_data = [];_val = [];_first = true;
_obj = objNull;_type = "";_pos = [];_dir = 0;

if(_id == 1) then {[_string,2] execVM "\xCam\xCam\data\Scripts\xCam_Load_xProject.sqf"};

while{_action1} do
{
	_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], format["obj_%1",_c], "STRING"] call iniDB_read;
	if(str(inidb_errno) == "true") then
	{
		_action2 = true;_a = 0;_data = [];
		while{_action2} do
		{
			_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], format["dat_%1",_a], "STRING"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_data pushback (call compile _entry);
				_a = _a + 1;
			}
			else
			{
				_action2 = false;
			};
		};
		_action3 = true;_c = _id;
		while{_action3} do
		{
			_entry = [format["xCam\Library_Pro\%1_%2",xCam_World,_string], format["Group_%1",_i], format["obj_%1",_c], "STRING"] call iniDB_read;
			if(str(inidb_errno) == "true") then
			{
				_val = (call compile _entry);
				if(_first) then {_first = false;xCam_Logic setposATL (call compile ((_val select 0) select 2));sleep 0.1};
				
				{
					_type = ((_data select (_x select 0)) select 0);
					_obj = createVehicle [_type, (call compile (_x select 2)), [], 0, "CAN_COLLIDE"];
					if(!(xCam_Sim)) then {_obj enableSimulation false;_obj allowDamage false};
					_obj setdir (_x select 1);
					_obj setposATL (call compile (_x select 2));
					_obj setVectorUp [0,0,1];
					[_obj,(call compile (_x select 2)),(direction _obj),((_data select (_x select 0)) select 1),((_data select (_x select 0)) select 2)] call xCam_fInsertObject;
					ctrlSetText[2027, format[" Loading project %1 ... %2",xCam_Cur_Obj_Group,(count (call compile xCam_Cur_Obj_Group))]];
					_e = _e + 1;ctrlSetText[1504, str(_obj)];
				}	foreach _val;
				
				_c = _c + 3;
			}
			else
			{
				_action3 = false;
			};
		};
		_i = _i + 1;
	}
	else
	{
		_action1 = false;
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);