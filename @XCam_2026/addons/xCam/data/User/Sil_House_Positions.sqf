//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_i","_pos","_buildings","_positions","_radius","_myList","_b","_g","_obj","_typ"];

_pos = _this select 0;_radius = (call compile (_this select 1));
_buildings = [];_i = 0;_positions = [];_obj = objNull;_typ = "Sign_Arrow_Large_Green_F";
_myList = nearestObjects [_pos, [], _radius];_g = 1;

{
	if((canmove _x) && (format["%1",behaviour _x] == "ERROR")) then 
	{
		_buildings set [count _buildings,_x];
	};
}	foreach _myList;

if(!(xCam_Unit_Selected == xCam_Logic)) then {_typ = typeof xCam_Unit_Selected};

for "_i" from 0 to ((count _buildings) - 1) do
{
	_b = _buildings select _i;
	
	if(!(((_b buildingpos 1) select 0) == 0)) then
	{
		_g = 1;
		while{(((_b buildingpos _g) select 0) > 0)} do
		{
			_obj = createVehicle [_typ, (_b buildingpos _g), [], 0, "NONE"];
			_obj allowDamage false;_obj enableSimulation false;
			_obj setposATL (_b buildingpos _g);_obj setdir (direction _b);
			[_obj,(_b buildingpos _g),(direction _obj)] call xCam_fInsertObject;
			_g = _g + 1;
		};
	};
};