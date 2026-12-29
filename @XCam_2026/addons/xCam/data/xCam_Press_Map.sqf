//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_zoom"];

_zoom = ctrlMapScale ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000);

if(xCam_Map_Mode == 0) then
{
	xCam_Map_Mode = 1;
	ctrlSetText[7004, "Locked"];
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
	while{(dialog) && (xCam_Map_Mode == 1)} do
	{
		if(xCam_Map_Visible) then
		{
			if(!(isNull xCam_Unit_Selected)) then
			{
				if(!(xCam_Map_Zoom)) then
				{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000) ctrlMapAnimAdd [0.1, ctrlMapScale ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000), (getPosATL (vehicle xCam_Unit_Selected))];
					ctrlMapAnimCommit ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000);
					sleep 0.03;
					waituntil{ctrlMapAnimDone ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000)};
				}
				else
				{
					ctrlMapAnimClear ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000);
					sleep 0.1;
				};
			}
			else
			{
				ctrlMapAnimClear ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000);
				sleep 0.3;
			};
		}
		else
		{
			sleep 1;
		};
	};
}
else
{
	xCam_Map_Mode = 0;
	ctrlSetText[7004, "Unlocked"];
	ctrlMapAnimClear ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000);
	ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);
};