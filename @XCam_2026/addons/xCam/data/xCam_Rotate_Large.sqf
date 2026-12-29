//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_keyID","_apos","_bpos","_dist","_dir","_val"];

_keyID = _this select 0;_apos = [];_bpos = [];_dir = 0;_dist = 0;_val = 0;

if(_keyID == 201) then {_val = -(xCam_Edit_Values select 0)} else {_val = (xCam_Edit_Values select 0)};

if((count xCam_Selected_Objects > 0) && ((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 0) == 0) && ((xCam_Mouse_Para select 4) == 0)) then
{
	if((xCam_Global_Change select 0) == 0) then
	{
		xCam_Global_Change set[0,((xCam_Global_Change select 0) + _val)];
		if((!(isNull xCam_Nearest_Object)) && (!(xCam_Nearest_Object in xCam_Selected_Objects))) then
		{
			[(getPosATL xCam_Nearest_Object select 0),(getPosATL xCam_Nearest_Object select 1)] call xCam_fRotateGroup;
		}
		else
		{
			[(getPosATL xCam_Ref_Obj select 0),(getPosATL xCam_Ref_Obj select 1)] call xCam_fRotateGroup;
		};
	};
}
else
{
	if(!(xCam_Unit_Selected == xCam_Logic)) then
	{
		if(count xCam_BB_Values > 0) then
		{
			if((xCam_BB_Values select 3) > 0) then
			{
				if((xCam_BB_Values select 3) == 1) then
				{
					xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 90) * (xCam_BB_Values select 4)),0];
					_apos = xCam_Basis_Pos call KK_fPositionToString;
					_dist = [[(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),(getPosATL xCam_Unit_Selected select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
					_dir = (((getPosATL xCam_Unit_Selected select 0) - ((call compile _apos) select 0)) atan2 ((getPosATL xCam_Unit_Selected select 1) - ((call compile _apos) select 1)));
					_bpos = [((call compile _apos) select 0) + (Sin (_dir + _val) * _dist),((call compile _apos) select 1) + (Cos (_dir + _val) * _dist),(getPosATL xCam_Unit_Selected select 2)];
					xCam_Unit_Selected setposATL _bpos;xCam_Unit_Selected setdir ((direction xCam_Unit_Selected) + _val);
					xCam_Key_Para set[4,((xCam_Key_Para select 4) + _val)];xCam_Basis_Dir = (xCam_Key_Para select 4);
				}
				else
				{
					xCam_Basis_Pos = [(getPosATL xCam_Unit_Selected select 0) + (Sin ((direction xCam_Unit_Selected) + 180) * (xCam_BB_Values select 4)),(getPosATL xCam_Unit_Selected select 1) + (Cos ((direction xCam_Unit_Selected) + 180) * (xCam_BB_Values select 4)),0];
					_apos = xCam_Basis_Pos call KK_fPositionToString;
					_dist = [[(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),(getPosATL xCam_Unit_Selected select 2)],[((call compile _apos) select 0),((call compile _apos) select 1),((call compile _apos) select 2)]] call BIS_fnc_distance2D;
					_dir = (((getPosATL xCam_Unit_Selected select 0) - ((call compile _apos) select 0)) atan2 ((getPosATL xCam_Unit_Selected select 1) - ((call compile _apos) select 1)));
					_bpos = [((call compile _apos) select 0) + (Sin (_dir + _val) * _dist),((call compile _apos) select 1) + (Cos (_dir + _val) * _dist),(getPosATL xCam_Unit_Selected select 2)];
					xCam_Unit_Selected setposATL _bpos;xCam_Unit_Selected setdir ((direction xCam_Unit_Selected) + _val);
					xCam_Key_Para set[4,((xCam_Key_Para select 4) + _val)];xCam_Basis_Dir = (xCam_Key_Para select 4);
				};
			}
			else
			{
				xCam_Key_Para set[4,((xCam_Key_Para select 4) + _val)];xCam_Basis_Dir = (xCam_Key_Para select 4);
				if(!(isNull xCam_Mouse_Object)) then {xCam_Mouse_Object setdir ((direction xCam_Mouse_Object) + _val)};
			};
		};
	};
};