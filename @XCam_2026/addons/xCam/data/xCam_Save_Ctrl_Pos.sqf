//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_pos1","_pos2"];

_pos1 = [];_pos2 = [];

xCam_Ctrl_Pos_Btn_1 = [];xCam_Ctrl_Pos_Btn_2 = [];xCam_Ctrl_Pos_Btn_3 = [];xCam_Ctrl_Pos_BG_L_M = [];xCam_Ctrl_Pos_BG_L_R = [];xCam_Ctrl_Pos_Lst_obj = [];xCam_Ctrl_Pos_Vis_obj = [];xCam_Ctrl_Pos_Vis_bb = [];xCam_Ctrl_Pos_Vis_obj_3 = [];
xCam_Ctrl_Pos_Lst_L_M1 = [];xCam_Ctrl_Pos_Lst_L_M2 = [];xCam_Ctrl_Pos_Lst_L_U = [];xCam_Ctrl_Pos_Sts_1 = [];xCam_Ctrl_Pos_Sts_2 = [];xCam_Ctrl_Pos_Sts_3 = [];xCam_Ctrl_Pos_Lst_Lin = [];xCam_Ctrl_Pos_Vis_obj_2 = [];xCam_Ctrl_Working_H = [];
xCam_Ctrl_Pos_Lst_sys = [];xCam_Ctrl_Pos_Lst_veh = [];xCam_Ctrl_Pos_Map = [];xCam_Ctrl_Fav_Lst = [];xCam_Ctrl_Pre_Lst = [];xCam_Ctrl_Hot_Lst = [];xCam_Ctrl_Sys_Lst = [];xCam_Ctrl_Win_Lst = [];xCam_Ctrl_Sea_Lst = [];

{xCam_Ctrl_Pos_Btn_1 pushback (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x))} foreach [3000,3001,3002,3004,1800,1801,1802,1803];
{xCam_Ctrl_Pos_Btn_2 pushback (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x))} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023];
{xCam_Ctrl_Pos_BG_L_M pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1000,1009,1200,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,2017,1886,1887,1888,1889,1890,1891,1892,1893];
{xCam_Ctrl_Pos_BG_L_R pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1001,1002,1003,1004,1005,1006,1007,1008,1010,1011,1012,1017];
{xCam_Ctrl_Pos_Lst_L_M1 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1005,1011];
{xCam_Ctrl_Pos_Lst_L_M2 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [2001];
{xCam_Ctrl_Pos_Lst_L_U pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [2000];
{xCam_Ctrl_Pos_Btn_3 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [3012,3013,3014,3015,3016,3017,3018,3022,3023];
{xCam_Ctrl_Pos_Sts_1 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [24,25,27,29,31,33,35,38,40];
{xCam_Ctrl_Pos_Sts_2 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1513,1514,2018];
{xCam_Ctrl_Pos_Sts_3 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1517,1518,2019];
{xCam_Ctrl_Pos_Lst_obj pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [2005,2006,2007,2010,2011,2012];
{xCam_Ctrl_Pos_Lst_veh pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [2105,2106,2107,2110,2111,2112];
{xCam_Ctrl_Pos_Lst_Lin pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1009];
{xCam_Ctrl_Pos_Vis_obj pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,2020,1812,1813,1846,1847,1848,1849,150,1903];
{xCam_Ctrl_Pos_Vis_bb pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [71,70,82,83,86,87,1812,1813,150,1903];
{xCam_Ctrl_Pos_Vis_obj_2 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [93,94];
{xCam_Ctrl_Pos_Vis_obj_3 pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [95,96,97,98,99,100,101,102,103,104,105,107,108];
{xCam_Ctrl_Pos_Lst_sys pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2013,2014,2016,2063];
{xCam_Ctrl_Pos_Map pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [7000,7001,7002,7003,7004,7005,7006,7007,7008,7009,7010,1901];
{xCam_Ctrl_Fav_Lst pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [4000,4001,4005,4007,4016];
{xCam_Ctrl_Pre_Lst pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [4100,4101,4105,4107,4116];
{xCam_Ctrl_Hot_Lst pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [4200,4201,4205,4207,4216,4217];
{xCam_Ctrl_Sys_Lst pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [4300,4301,4305,4307,4316];
{xCam_Ctrl_Sea_Lst pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [4400,4401,4405,4407,4416];

xCam_Ctrl_Working_H = [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 41)),(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 68)),(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 69))];

_pos1 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 5002)); 
{
	_pos2 = (ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)); 
	xCam_Ctrl_Win_Lst pushback [(_pos2 select 0) - (_pos1 select 0),(_pos2 select 1) - (_pos1 select 1),_x];

}	foreach [5000,5001,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5026,5027,5028,5019,5020,5021,5022,5023,5024,5025,5029,5030,5031,5032,5033,5034];

{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + 1,((_x select 0) select 2),((_x select 0) select 3)];((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0} foreach xCam_Ctrl_Pos_Map;

xCam_Mission_Player setVariable ["xcam","ON",false];