//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_data"];

_data = [];

if(xCam_nMode == 3) then
{
	if((ctrlText 4202) == "Positions") then
	{
		if(xCam_LastCam_Id == 0) then
		{
			if((lbCurSel 4205) > 0) then
			{
				xCam_LastCam_Para = [[(xCam_curPos select 0),(xCam_curPos select 1),0],[(xCam_Cam_Para select 0),(xCam_Cam_Para select 1),(xCam_Cam_Para select 2),(xCam_Cam_Para select 3),(xCam_Cam_Para select 4),(xCam_Cam_Para select 5),(xCam_Cam_Para select 6),(xCam_Cam_Para select 7)]];
				_data = (call compile (lbData[4205, lbCurSel 4205]));
				
				xCam_curPos set[0, ((_data select 1) select 0)];xCam_curPos set[1, ((_data select 1) select 1)];
				xCam_Cam_Para set[0, ((_data select 2) select 0)];xCam_Cam_Para set[1, ((_data select 2) select 1)];xCam_Cam_Para set[2, ((_data select 2) select 2)];xCam_Cam_Para set[3, ((_data select 2) select 3)];
				xCam_Cam_Para set[4, ((_data select 2) select 4)];xCam_Cam_Para set[5, ((_data select 2) select 5)];xCam_Cam_Para set[6, ((_data select 2) select 6)];xCam_Cam_Para set[7, ((_data select 2) select 7)];
				
				xCam_Logic setpos (_data select 1);xCam_Logic setdir (xCam_Cam_Para select 7);
				
				xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);xCam_c = (call compile xCam_d);
				xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
				xCam_Cam camsetpos xCam_p;
				xCam_Cam camCommit 0;
				
				xCam_LastCam_Id = 1;
			};
		}
		else
		{
			if((lbCurSel 4205) > 0) then
			{
				_data = (call compile (lbData[4205, lbCurSel 4205]));
				
				xCam_curPos set[0, ((_data select 1) select 0)];xCam_curPos set[1, ((_data select 1) select 1)];
				xCam_Cam_Para set[0, ((_data select 2) select 0)];xCam_Cam_Para set[1, ((_data select 2) select 1)];xCam_Cam_Para set[2, ((_data select 2) select 2)];xCam_Cam_Para set[3, ((_data select 2) select 3)];
				xCam_Cam_Para set[4, ((_data select 2) select 4)];xCam_Cam_Para set[5, ((_data select 2) select 5)];xCam_Cam_Para set[6, ((_data select 2) select 6)];xCam_Cam_Para set[7, ((_data select 2) select 7)];
				
				xCam_Logic setpos (_data select 1);xCam_Logic setdir (xCam_Cam_Para select 7);
				
				xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);xCam_c = (call compile xCam_d);
				xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
				xCam_Cam camsetpos xCam_p;
				xCam_Cam camCommit 0;
			}
			else
			{
				_data = xCam_LastCam_Para;
				
				
				xCam_curPos set[0, ((_data select 0) select 0)];xCam_curPos set[1, ((_data select 0) select 1)];
				xCam_Cam_Para set[0, ((_data select 1) select 0)];xCam_Cam_Para set[1, ((_data select 1) select 1)];xCam_Cam_Para set[2, ((_data select 1) select 2)];xCam_Cam_Para set[3, ((_data select 1) select 3)];
				xCam_Cam_Para set[4, ((_data select 1) select 4)];xCam_Cam_Para set[5, ((_data select 1) select 5)];xCam_Cam_Para set[6, ((_data select 1) select 6)];xCam_Cam_Para set[7, ((_data select 1) select 7)];
				
				xCam_Logic setpos (_data select 0);xCam_Logic setdir (xCam_Cam_Para select 7);
				
				xCam_i = (call compile xCam_r);xCam_h = (call compile xCam_a);xCam_c = (call compile xCam_d);
				xCam_p = [(xCam_curPos select 0) + ((Sin xCam_h) * (Sin xCam_i) * xCam_c),(xCam_curPos select 1) + ((Sin xCam_h) * (Cos xCam_i) * xCam_c),(cos xCam_h * xCam_c) + ((xCam_curPos select 2) + 0.4)];
				xCam_Cam camsetpos xCam_p;
				xCam_Cam camCommit 0;
				
				xCam_LastCam_Id = 0;
			};
		};
	};
};

ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	