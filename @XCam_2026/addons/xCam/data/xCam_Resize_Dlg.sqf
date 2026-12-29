//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private	["_mX","_pos"];

_mX = _this select 0;_pos = [];
{_pos pushback [(ctrlPosition ((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x)),_x]} foreach [1513,1514,1515,1516,1517,1518,2018,2019,1860,1861,106];

if((!(xCam_Ctrl_Action)) && (!(ctrlvisible 1510))) then
{
	if(!(format["%1",(xCam_Mission_Player getVariable "xcam")] in ["<null>","any"])) then
	{
		if(xCam_All_UI_Visible) then
		{
			xCam_Ctrl_Action = true;
			if(_mX < (((xCam_Ctrl_Pos_BG_L_R select 0) select 0) select 0) + (((xCam_Ctrl_Pos_BG_L_R select 0) select 0) select 2) + 0.12) then
			{
				if((xCam_Dialog_Size select 0) == 0) then
				{
					if(xCam_Selection_mode == 0) then
					{
						switch (xCam_nMode) do
						{
							case 1:	{
										xCam_Dialog_Size set[0,1];
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) + (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) + (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_M + _pos;
										if((xCam_Hline_Para select 0) == 1) then
										{
											{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + 0.65,((_x select 0) select 2) + (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_L_M1;
										};
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_BG_L_M + xCam_Ctrl_Pos_Lst_L_M1 + _pos);
										sleep 0.1;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,3019,3004,1803,3033,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023,1014,1804,1805,1806,1808,1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837];
										{ctrlshow[_x, true]} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,3019,3004,1803,3033,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023,1014,1804,1805,1806,1807,1902,1808,1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837];
										sleep 0.1;
									};
							case 2:	{
										xCam_Dialog_Size set[0,1];
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) + (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) + (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_obj;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_Lst_obj + xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
										sleep 0.1;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3004,1803,3033,3054,1809];
										sleep 0.1;
									};
							case 3:	{
										xCam_Dialog_Size set[0,1];
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) + (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) + (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_veh;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_Lst_veh + xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
										sleep 0.1;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3004,1803,3033,3154,1896];
										sleep 0.1;
									};
							case 4:	{
										xCam_Dialog_Size set[0,1];
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) + (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) + (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_sys;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_Lst_sys + xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
										sleep 0.1;
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 0;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3004,1803,3033,1013,3059,1810];
										sleep 0.1;
									};
							Default {};
						};
					};
				};
			}
			else
			{
				if((xCam_Dialog_Size select 0) == 1) then
				{
					switch (xCam_nMode) do
					{
						case 1:	{
									xCam_Dialog_Size set[0,0];
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,3019,3004,1803,3033,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023,1014,1804,1805,1806,1808];
									sleep 0.1;
									{ctrlshow[_x, false]} foreach [3024,3025,3026,3027,3028,3029,3030,3031,3032,3019,3004,1803,3033,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3020,3021,3022,3023,1014,1814,1815,1816,1817,1818,1819,1820,1821,1822,1823,1824,1825,1826,1827,1828,1829,1830,1831,1832,1833,1834,1835,1836,1837];
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_BG_L_M;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) - (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach _pos;
									if((xCam_Hline_Para select 0) == 1) then
									{
										{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1) + 0.65,((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_L_M1;
									};
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_BG_L_M + xCam_Ctrl_Pos_Lst_L_M1 + _pos);
									sleep 0.1;
								};
						case 2:	{
									xCam_Dialog_Size set[0,0];
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3004,1803,3033,3054,1809];
									sleep 0.1;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M);
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) - (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_obj;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) - (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach _pos;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_Lst_obj + xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
									sleep 0.1;
								};
						case 3:	{
									xCam_Dialog_Size set[0,0];
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3004,1803,3033,3154,1896];
									sleep 0.1;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M);
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) - (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_veh;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) - (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach _pos;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_Lst_veh + xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
									sleep 0.1;
								};
						case 4:	{
									xCam_Dialog_Size set[0,0];
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlSetFade 1;((uiNamespace getVariable "xCam_Ctrls") displayCtrl _x) ctrlCommit 0.1} foreach [3004,1803,3033,1013,3059,1810];
									sleep 0.1;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach (xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M);
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_BG_L_R;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0),((_x select 0) select 1),((_x select 0) select 2) - (0.042 * safezoneW),((_x select 0) select 3)]} foreach xCam_Ctrl_Pos_Lst_sys;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlSetPosition [((_x select 0) select 0) - (0.042 * safezoneW),((_x select 0) select 1),((_x select 0) select 2),((_x select 0) select 3)]} foreach _pos;
									{((uiNamespace getVariable "xCam_Ctrls") displayCtrl (_x select 1)) ctrlCommit 0.1} foreach (xCam_Ctrl_Pos_BG_L_R + xCam_Ctrl_Pos_Lst_sys + xCam_Ctrl_Pos_Lst_Lin + xCam_Ctrl_Pos_BG_L_M + _pos);
									sleep 0.1;
								};
						Default {};
					};
				};
			};
			xCam_Ctrl_Action = false;
		};
	};
};