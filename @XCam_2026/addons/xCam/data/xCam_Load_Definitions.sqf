//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

xCam_Button_Array1 = [(xCam_Button_Layer select 0)] call xCam_fLoadSglDef1;
xCam_Button_Array2 = [(xCam_Button_Layer select 1)] call xCam_fLoadSglDef2;
xCam_Button_Array3 = [(xCam_Button_Layer select 2)] call xCam_fLoadSglDef3;
xCam_Button_Array4 = [(xCam_Button_Layer select 3)] call xCam_fLoadSglDef4;
xCam_Button_Array5 = [(xCam_Button_Layer select 4)] call xCam_fLoadSglDef5;

{
	ctrlSetText	[(((xCam_Button_Array1 select _x) select 0) select 1),(((xCam_Button_Array1 select _x) select 1) select 0)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array1 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array1 select _x) select 0) select 0);
}	foreach [1,2,3,4,5,6,7,8];

{
	ctrlSetText	[(((xCam_Button_Array2 select _x) select 0) select 1),(((xCam_Button_Array2 select _x) select 1) select 0)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array2 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array2 select _x) select 0) select 0);
}	foreach [1,2,3,4,5,6,7,8];

{
	ctrlSetText	[(((xCam_Button_Array3 select _x) select 0) select 1),(((xCam_Button_Array3 select _x) select 1) select 0)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array3 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array3 select _x) select 0) select 0);
}	foreach [1,2,3,4,5,6,7,8];

{
	ctrlSetText	[(((xCam_Button_Array4 select _x) select 0) select 1),(((xCam_Button_Array4 select _x) select 1) select 0)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array4 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array4 select _x) select 0) select 0);
}	foreach [1,2,3,4];

{
	ctrlSetText	[(((xCam_Button_Array5 select _x) select 0) select 1),(((xCam_Button_Array5 select _x) select 1) select 0)];
	((uiNamespace getVariable "xCam_Ctrls") displayCtrl (((xCam_Button_Array5 select _x) select 0) select 1)) ctrlSetTooltip (((xCam_Button_Array5 select _x) select 0) select 0);
}	foreach [1,2,3,4];

{sliderSetRange [_x, 0, 1]} foreach [97,99,101,108];