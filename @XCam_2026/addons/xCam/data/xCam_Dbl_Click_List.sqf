//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_lst"];

_lst = _this select 0;

switch (_lst) do
{
	case 43:{
				if(((xCam_Visual_Val select 0) select (lbCurSel _lst)) == 0) then {(xCam_Visual_Val select 0) set[(lbCurSel _lst),1],lbsetcolor[43, (lbCurSel _lst), [0,0,0,1]]} else {(xCam_Visual_Val select 0) set[(lbCurSel _lst),0],lbsetcolor[43, (lbCurSel _lst), [0,0,0,0]]};
			};
	case 45:{
				if(((xCam_Visual_Val select 1) select (lbCurSel _lst)) == 0) then {(xCam_Visual_Val select 1) set[(lbCurSel _lst),1],lbsetcolor[45, (lbCurSel _lst), [0,0,0,1]]} else {(xCam_Visual_Val select 1) set[(lbCurSel _lst),0],lbsetcolor[45, (lbCurSel _lst), [0,0,0,0]]};
			};
	case 47:{
				if(((xCam_Visual_Val select 2) select (lbCurSel _lst)) == 0) then {(xCam_Visual_Val select 2) set[(lbCurSel _lst),1],lbsetcolor[47, (lbCurSel _lst), [0,0,0,1]]} else {(xCam_Visual_Val select 2) set[(lbCurSel _lst),0],lbsetcolor[47, (lbCurSel _lst), [0,0,0,0]]};
			};
	case 49:{
				if(((xCam_Visual_Val select 3) select (lbCurSel _lst)) == 0) then {(xCam_Visual_Val select 3) set[(lbCurSel _lst),1],lbsetcolor[49, (lbCurSel _lst), [0,0,0,1]]} else {(xCam_Visual_Val select 3) set[(lbCurSel _lst),0],lbsetcolor[49, (lbCurSel _lst), [0,0,0,0]]};
			};
	Default {};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);