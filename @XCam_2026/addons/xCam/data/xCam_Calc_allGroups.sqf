//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

if(((xCam_Visual_Val select 3) select 0) == 1) then {if(count xCam_West_Array > 0) then {{if(!(_x in [xCam_Group_Selected,xCam_Group_Temp])) then {[_x,((xCam_Visual_Val select 3) select 6),((xCam_Visual_Val select 3) select 5),0] call xCam_fCalcBoxGroup}} foreach xCam_West_Array}};
if(((xCam_Visual_Val select 3) select 1) == 1) then {if(count xCam_East_Array > 0) then {{if(!(_x in [xCam_Group_Selected,xCam_Group_Temp])) then {[_x,((xCam_Visual_Val select 3) select 6),((xCam_Visual_Val select 3) select 5),0] call xCam_fCalcBoxGroup}} foreach xCam_East_Array}};
if(((xCam_Visual_Val select 3) select 2) == 1) then {if(count xCam_Guer_Array > 0) then {{if(!(_x in [xCam_Group_Selected,xCam_Group_Temp])) then {[_x,((xCam_Visual_Val select 3) select 6),((xCam_Visual_Val select 3) select 5),0] call xCam_fCalcBoxGroup}} foreach xCam_Guer_Array}};
if(((xCam_Visual_Val select 3) select 3) == 1) then {if(count xCam_Civ_Array > 0) then {{if(!(_x in [xCam_Group_Selected,xCam_Group_Temp])) then {[_x,((xCam_Visual_Val select 3) select 6),((xCam_Visual_Val select 3) select 5),0] call xCam_fCalcBoxGroup}} foreach xCam_Civ_Array}};