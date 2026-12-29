//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_string","_char","_entry","_isDB","_action","_i","_set","_id","_fill","_a","_model","_g","_input","_dup","_mArray","_data"];

_string = "";_char = "";_entry = "";_isDB = false;_action = true;_i = 0;_set = [];_id = 1;_fill = true;_a = 0;_model = "";_g = 1;_dup = 1;_mArray = [];_data = "";
		
ctrlshow [2750, true];ctrlenable [2750, true];
{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetText[2027, " Create config file ..."];
ctrlSetText[1504, ""];
sleep 0.1;

_set = ["xCam_mikebart_objects","\xCAM\xCam_mikebart\icon\PB.paa","house","DestructTree","vertical"];
_input = format["config_%1",(_set select 0)];

_isDB = "xCam\Result" call iniDB_exists;
if(_isDB) then
{
	_fill = true;
_data = format
["///////////////////////////////;
////// %1 //////;
///////////////////////////////
class %1_Base: Static {displayName="""";accuracy=0.1;vehicleClass=""%1"";model="""";nameSound="""";animated=0;simulation=""%3"";cost=0;armor=300;ladders[]={};placement=""slope"";};
class %1_DET : %1_Base {destrType=""%4"";accuracy=1000;placement=""%5"";};
",(_set select 0),(_set select 1),(_set select 2),(_set select 3),(_set select 4)];
 
formatText ["%1", _data] call KK_fnc_makeFile;

	while{_fill} do
	{
		_char = (toLower(["xCam\Result", "Result", format["idx_%1",_id], "STRING"] call iniDB_read));
		_model = [_char] call xCam_fGetModel;_action = true;
		if(str(inidb_errno) == "true") then
		{
			if(_model in _mArray) then
			{
				while{_action} do
				{
					_model = format["%1_%2",_model,_dup];
					if(_model in _mArray) then
					{
						_dup = _dup + 1;
					}
					else
					{
						_mArray pushback _model;
						_action = false;
					};
				};
			}
			else
			{
				_mArray pushback _model;
			};
			_string = format["class xcam_%1: %2_DET {scope=2;displayName= ""xCam_%1"";icon=""%5"";model=""%4"";};",toLower(_model),(_set select 0),(_set select 0),_char,(_set select 1)];
			formatText ["%1", _string] call KK_fnc_makeFile;
			ctrlSetText[2027, format[" Create config file ... %1",_g]];
			ctrlSetText[1504, _string];_g = _g + 1;
			_id = _id + 1;
		}
		else
		{	
			_fill = false;
		};
	};
	format["%1.hpp",_input] call KK_fnc_makeFile;
};

sleep 0.1;
ctrlshow [2750, false];ctrlenable [2750, false];
{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);