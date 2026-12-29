//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_entry","_i","_c","_array","_string","_data"];

_entry = "";_i = 0;_c = 0;_string = "";_data = [];

_array =	[
				["Visual_Val","idx",["[[0,1,1,0,0,5,[1,1,1],[0,1,0.588315,1]],[1,0,0,0,6,[0.5,0.5,5.5],[0,0.646447,1,1]],[1,1,0,0,6,[2.25,2.25,4.75],[1,0,0,1]],[0,0,0,1,4,[3.75,3.75,3.75],[1,1,0,1],[1,0,0,1],[1,1,0,1],[0,1,0,1]],[1,0,0,1,6,[1,1,1],[0,0,1,1]],[1,0,0,1,[0.75,0.75,1],[0.598015,0.428496,0.864164,1]],-1,1,1]"]],
				["Camera","set",["1","4","5000","50","1","6","0","0","0","0","1.2","0.7"]],
				["Edit","set",["45","1","0.1","60","0.5","2","1","15","5","1.5","1","200000","0","3","","2000","100","0","0","1","0"]],
				["List_Status","set",["[0,0,0,0,0,0,0,0]"]],
				[
					"Colorsets","idx",
					[
						"First_Default","Grey_Normal","Grey_Bright","Grey_Dark","Modern",
						"Brown","Black","Yellow","Blue_Grey","Dark_Red","Orange_Grey",
						"Brown_Yellow","Young_Woman","Marine_Blue","Marine_Green",
						"Mediteran","Brown_Light","Blue","Second_Default",
						"Third_Default","Earth1","Earth2","Experiment",
						"Alternative","Silola","Alt_F4",
						"Orange_Grey_2","Experiment_2","Dark_Blue"
					]
				],
				["Defaultcolor","idx",["First_Default"]]
			];


for "_i" from 0 to ((count _array) - 1) do
{
	_c = 0;_string = ((_array select _i) select 1);_data = ((_array select _i) select 2);
	for "_c" from 0 to ((count _data) - 1) do
	{
		_entry = ["xCam\xCamSettings", format["%1",((_array select _i) select 0)], format["%1_%2",_string,_c], (_data select _c)] call iniDB_write;
	};
};

xCam_DataBase set[1, true];