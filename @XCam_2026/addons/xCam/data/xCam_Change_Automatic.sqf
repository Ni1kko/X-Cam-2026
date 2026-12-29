//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_val","_id"];

_val = _this select 0;_id = _this select 1;

if(!((ctrlText 5002) == 'Terrain visualisation')) then
{
	{xCam_Automatic_Values set[(_x select 1), (call compile (ctrlText (_x select 0)))]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];

	switch (_id) do
	{
		case 0:	{
					if(_val > 0) then
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) + (call compile (ctrlText 5033)))];
					}
					else
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) - (call compile (ctrlText 5033)))];
					};
					ctrlSetText[5026, format["%1",(xCam_Automatic_Values select _id)]];
				};
		case 1:	{
					if(_val > 0) then
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) + (call compile (ctrlText 5033)))];
					}
					else
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) - (call compile (ctrlText 5033)))];
					};
					ctrlSetText[5027, format["%1",(xCam_Automatic_Values select _id)]];
				};
		case 2:	{
					if(_val > 0) then
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) + (call compile (ctrlText 5033)))];
					}
					else
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) - (call compile (ctrlText 5033)))];
					};
					ctrlSetText[5028, format["%1",(xCam_Automatic_Values select _id)]];
				};
		case 3:	{
					if(_val > 0) then
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) + (call compile (ctrlText 5033)))];
					}
					else
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) - (call compile (ctrlText 5033)))];
					};
					ctrlSetText[5019, format["%1",(xCam_Automatic_Values select _id)]];
				};
		case 4:	{
					if(_val > 0) then
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) + (call compile (ctrlText 5033)))];
					}
					else
					{
						xCam_Automatic_Values set[_id, ((xCam_Automatic_Values select _id) - (call compile (ctrlText 5033)))];
					};
					ctrlSetText[5020, format["%1",(xCam_Automatic_Values select _id)]];
				};
		default	{};
	};
}
else
{
	switch (_id) do
	{
		//xCam_Terrain_Grid = [5,2.5,0.5,1,0,[],[[0,0,0,1],[1,1,1,1],[0,1,0,1],[1,0,0,1],[0,0,1,1],[1,1,0,1],[0,1,1,1],[1,0,1,1]]];
		case 0:	{
					if(_val > 0) then
					{
						xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) + 1)];
					}
					else
					{
						if((xCam_Terrain_Grid select _id) > 1) then {xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) - 1)]};
					};
				};
		case 1:	{
					if(_val > 0) then
					{
						xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) + 0.25)];
					}
					else
					{
						if((xCam_Terrain_Grid select _id) > 0.5) then {xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) - 0.25)]};
					};
				};
		case 2:	{
					if(_val > 0) then
					{
						xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) + (call compile (ctrlText 5033)))];
					}
					else
					{
						if(((xCam_Terrain_Grid select _id) - (call compile (ctrlText 5033))) > 0) then
						{
							xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) - (call compile (ctrlText 5033)))];
						};
					};
				};
		case 3:	{
					if(_val > 0) then
					{
						xCam_Terrain_Grid set[_id, 1];
					}
					else
					{
						xCam_Terrain_Grid set[_id, 0];
					};
				};
		case 4:	{
					if(_val > 0) then
					{
						if((xCam_Terrain_Grid select _id) < 7) then {xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) + 1)]};
					}
					else
					{
						if((xCam_Terrain_Grid select _id) > 0) then {xCam_Terrain_Grid set[_id, ((xCam_Terrain_Grid select _id) - 1)]};
					};
				};
		default	{};
	};
	{ctrlSetText[(_x select 0), format["%1",(xCam_Terrain_Grid select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]];
};