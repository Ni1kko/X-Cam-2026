//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private ["_building","_count","_i"];

_building = _this select 0;_i = 1;_count = 0;

while{(((_building buildingpos _i) select 0) > 0)} do {_i = _i + 1;_count = _count + 1};

_count