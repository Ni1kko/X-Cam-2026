//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_c","_i","_a","_b","_size","_aPos","_bPos","_xPos","_yPos","_gPos","_action","_cell"];

_size = (xCam_Terrain_Grid select 0);_cell = (xCam_Terrain_Grid select 1);_c = 0;_i = 0;_a = 0;_b = 0;_aPos = [];_bPos = [];_xPos = [];_yPos = [];_gPos = [];_action = true;

_aPos = [(getPosATL xCam_Unit_Selected select 0),(getPosATL xCam_Unit_Selected select 1),0];
_xPos = ((round((_aPos select 0) / _cell)) * _cell);
_yPos = ((round((_aPos select 1) / _cell)) * _cell);

//xCam_Terrain_Grid = [5,2.5,0.5,1,0,[],[[0,0,0,1],[1,1,1,1],[0,1,0,1],[1,0,0,1],[0,0,1,1],[1,1,0,1],[0,1,1,1],[1,0,1,1]]];

_gPos = [_xPos,_yPos,0];

_aPos = [((_gPos select 0) - (_size * _cell)),((_gPos select 1) - (_size * _cell)),0];

for [{_c = 0},{_c <= (_size * 2)},{_c = _c + 1}] do
{
	for [{_a = 0},{_a < (_size * 2)},{_a = _a + 1}] do
	{
		_xPos = [(_aPos select 0) + (_a * _cell),(_aPos select 1) + (_cell * _c),(xCam_Terrain_Grid select 2)];
		_yPos = [(_aPos select 0) + ((_a * _cell) + _cell),(_aPos select 1) + (_cell * _c),(xCam_Terrain_Grid select 2)];
		drawLine3D [_yPos, _xPos, ((xCam_Terrain_Grid select 6) select (xCam_Terrain_Grid select 4))];
	};
};
for [{_i = 0},{_i <= (_size * 2)},{_i = _i + 1}] do
{
	for [{_a = 0},{_a < (_size * 2)},{_a = _a + 1}] do
	{
		_xPos = [(_aPos select 0) + (_cell * _i),(_aPos select 1) + (_a * _cell),(xCam_Terrain_Grid select 2)];
		_yPos = [(_aPos select 0) + (_cell * _i),(_aPos select 1) + ((_a * _cell) + _cell),(xCam_Terrain_Grid select 2)];
		drawLine3D [_yPos, _xPos, ((xCam_Terrain_Grid select 6) select (xCam_Terrain_Grid select 4))];
	};
};