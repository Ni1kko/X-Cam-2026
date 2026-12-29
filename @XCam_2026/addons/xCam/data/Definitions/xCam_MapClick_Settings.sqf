//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_setting","_pos","_val"];

_pos = [];_val = "";

_setting	=	[
					[
						"Map_Click_Actions",
						["setpos Camera","if(xCam_Unit_Selected == xCam_Logic) then {xCam_Logic setposATL _pos}"],
						["setpos Player","player setposATL _pos"],
						["setpos XCam Unit","if(xCam_Unit_Selected != xCam_Logic) then {xCam_Unit_Selected setposATL _pos}"],
						["setpos XCam Group","nul = [_pos] spawn xCam_fPlaceGroup"],
						["Select XCam Unit","nul = [_pos,2] spawn xCam_fFindGroup"],
						["Select XCam Group","nul = [_pos,1] spawn xCam_fFindGroup"],
						["Destroy Objects","[_pos,_val] execVM 'xCam\User\Sil_Destroy_Objects.sqf'",["5","10","20","50","100","200"],"STRING",0],
						["Find House Positions","[_pos,_val] execVM 'xCam\User\Sil_House_Positions.sqf'",["5","10","20","50","100","200"],"STRING",1],
						["Create Explosion","nul = _val createvehicle _pos",["M_PG_AT","R_60mm_HE","M_Mo_82mm_AT_LG","Grenade"],"STRING",0],
						["Create DAC Zone WEST","nul = _val call DAC_fNewZone",["[_pos,500,500,1,0,['z100',[100,0,0],[5,2,50,8],[],[],[],[1,1,1,1]]]"],"ARRAY",1],
						["Create DAC Zone East","nul = _val call DAC_fNewZone",["[_pos,500,500,1,0,['z200',[200,0,0],[5,2,50,8],[],[],[],[0,0,0,0]]]"],"ARRAY",1]
					]
				];
_setting