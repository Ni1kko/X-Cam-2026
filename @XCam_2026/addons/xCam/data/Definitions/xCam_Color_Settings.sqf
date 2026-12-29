//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_mode","_setting"];

_mode = _this select 0;_setting = [];

switch (_mode) do
{
	case 0:
	{
		_setting	=	[
							[
								"Color Settings",
								["Save","Save all changes to the current color set",{[] spawn xCam_fSaveColor}],
								["Reset","Reset to default color set",{[xCam_Color_Active] call xCam_fLoadColor}],
								["New","Save the current color setting as a new color set",{[] spawn xCam_fNewColor}],
								["Delete","Delete current Color set",{[] spawn xCam_fDeleteColor}]
							],
							[
								"MainColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 0) select 0) select 0)},{[0,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 0) select 0) select 1)},{[0,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 0) select 0) select 2)},{[0,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 0) select 0) select 3)},{[0,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"HeadLineColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 1) select 0) select 0)},{[1,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 1) select 0) select 1)},{[1,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 1) select 0) select 2)},{[1,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 1) select 0) select 3)},{[1,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"HeadLineShadow",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 2) select 0) select 0)},{[2,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 2) select 0) select 1)},{[2,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 2) select 0) select 2)},{[2,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 2) select 0) select 3)},{[2,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"BackGroundColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 3) select 0) select 0)},{[3,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 3) select 0) select 1)},{[3,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 3) select 0) select 2)},{[3,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 3) select 0) select 3)},{[3,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"HeadLineFontColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 4) select 0) select 0)},{[4,0,1] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 4) select 0) select 1)},{[4,1,1] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 4) select 0) select 2)},{[4,2,1] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 4) select 0) select 3)},{[4,3,1] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"StatusLineCaptionColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 5) select 0) select 0)},{[5,0,1] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 5) select 0) select 1)},{[5,1,1] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 5) select 0) select 2)},{[5,2,1] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 5) select 0) select 3)},{[5,3,1] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"StatusLineButtonTextColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 6) select 0) select 0)},{[6,0,1] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 6) select 0) select 1)},{[6,1,1] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 6) select 0) select 2)},{[6,2,1] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 6) select 0) select 3)},{[6,3,1] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"FirstListColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 7) select 0) select 0)},{[7,0,2] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 7) select 0) select 1)},{[7,1,2] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 7) select 0) select 2)},{[7,2,2] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 7) select 0) select 3)},{[7,3,2] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SecondListColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 8) select 0) select 0)},{[8,0,2] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 8) select 0) select 1)},{[8,1,2] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 8) select 0) select 2)},{[8,2,2] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 8) select 0) select 3)},{[8,3,2] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"ThirdListColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 9) select 0) select 0)},{[9,0,2] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 9) select 0) select 1)},{[9,1,2] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 9) select 0) select 2)},{[9,2,2] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 9) select 0) select 3)},{[9,3,2] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"FirstButtonTextColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 10) select 0) select 0)},{[10,0,1] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 10) select 0) select 1)},{[10,1,1] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 10) select 0) select 2)},{[10,2,1] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 10) select 0) select 3)},{[10,3,1] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"FirstButtonBackGroundColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 11) select 0) select 0)},{[11,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 11) select 0) select 1)},{[11,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 11) select 0) select 2)},{[11,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 11) select 0) select 3)},{[11,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"FirstButtonActiveColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 12) select 0) select 0)},{[12,0,8] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 12) select 0) select 1)},{[12,1,8] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 12) select 0) select 2)},{[12,2,8] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 12) select 0) select 3)},{[12,3,8] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SecondButtonTextColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 13) select 0) select 0)},{[13,0,1] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 13) select 0) select 1)},{[13,1,1] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 13) select 0) select 2)},{[13,2,1] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 13) select 0) select 3)},{[13,3,1] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SecondButtonBackGroundColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 14) select 0) select 0)},{[14,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 14) select 0) select 1)},{[14,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 14) select 0) select 2)},{[14,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 14) select 0) select 3)},{[14,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SecondButtonActiveColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 15) select 0) select 0)},{[15,0,8] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 15) select 0) select 1)},{[15,1,8] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 15) select 0) select 2)},{[15,2,8] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 15) select 0) select 3)},{[15,3,8] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"StatusButtonBackgroundColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 16) select 0) select 0)},{[16,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 16) select 0) select 1)},{[16,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 16) select 0) select 2)},{[16,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 16) select 0) select 3)},{[16,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"StatusButtonActiveColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 17) select 0) select 0)},{[17,0,8] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 17) select 0) select 1)},{[17,1,8] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 17) select 0) select 2)},{[17,2,8] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 17) select 0) select 3)},{[17,3,8] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SelectedListColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 18) select 0) select 0)},{[18,0,2] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 18) select 0) select 1)},{[18,1,2] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 18) select 0) select 2)},{[18,2,2] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 18) select 0) select 3)},{[18,3,2] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SliderBackGroundColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 19) select 0) select 0)},{[19,0,3] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 19) select 0) select 1)},{[19,1,3] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 19) select 0) select 2)},{[19,2,3] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 19) select 0) select 3)},{[19,3,3] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SliderActiveColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 20) select 0) select 0)},{[20,0,4] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 20) select 0) select 1)},{[20,1,4] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 20) select 0) select 2)},{[20,2,4] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 20) select 0) select 3)},{[20,3,4] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"TooltipBackGroundColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 21) select 0) select 0)},{[21,0,5] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 21) select 0) select 1)},{[21,1,5] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 21) select 0) select 2)},{[21,2,5] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 21) select 0) select 3)},{[21,3,5] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"TooltipFrameColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 22) select 0) select 0)},{[22,0,6] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 22) select 0) select 1)},{[22,1,6] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 22) select 0) select 2)},{[22,2,6] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 22) select 0) select 3)},{[22,3,6] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"TooltipTextColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 23) select 0) select 0)},{[23,0,7] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 23) select 0) select 1)},{[23,1,7] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 23) select 0) select 2)},{[23,2,7] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 23) select 0) select 3)},{[23,3,7] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"ListFont",
								["FontType",[0,(count xCam_Font_Set),1,0],{(((cXam_Color_Array select 24) select 0) select 0)},{[24,0,8] spawn xCam_fChangeColor}],
								["FontSize",[0.010,0.030,0.001,1],{(((cXam_Color_Array select 24) select 0) select 1)},{[24,1,8] spawn xCam_fChangeColor}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"HeadlineFont",
								["FontType",[0,(count xCam_Font_Set),1,0],{(((cXam_Color_Array select 25) select 0) select 0)},{[25,0,8] spawn xCam_fChangeColor}],
								["FontSize",[0.010,0.050,0.001,1],{(((cXam_Color_Array select 25) select 0) select 1)},{[25,1,8] spawn xCam_fChangeColor}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"FirstButtonFont",
								["FontType",[0,(count xCam_Font_Set),1,0],{(((cXam_Color_Array select 26) select 0) select 0)},{[26,0,8] spawn xCam_fChangeColor}],
								["FontSize",[0.010,0.030,0.001,1],{(((cXam_Color_Array select 26) select 0) select 1)},{[26,1,8] spawn xCam_fChangeColor}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"SecondButtonFont",
								["FontType",[0,(count xCam_Font_Set),1,0],{(((cXam_Color_Array select 27) select 0) select 0)},{[27,0,8] spawn xCam_fChangeColor}],
								["FontSize",[0.010,0.030,0.001,1],{(((cXam_Color_Array select 27) select 0) select 1)},{[27,1,8] spawn xCam_fChangeColor}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"ThirdButtonFont",
								["FontType",[0,(count xCam_Font_Set),1,0],{(((cXam_Color_Array select 28) select 0) select 0)},{[28,0,8] spawn xCam_fChangeColor}],
								["FontSize",[0.010,0.030,0.001,1],{(((cXam_Color_Array select 28) select 0) select 1)},{[28,1,8] spawn xCam_fChangeColor}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CaptionFont",
								["FontType",[0,(count xCam_Font_Set),1,0],{(((cXam_Color_Array select 29) select 0) select 0)},{[29,0,8] spawn xCam_fChangeColor}],
								["FontSize",[0.010,0.030,0.001,1],{(((cXam_Color_Array select 29) select 0) select 1)},{[29,1,8] spawn xCam_fChangeColor}],
								["",[],{},{}],
								["",[],{},{}],
								["",[],{},{}]
							],
							[
								"CrossHairColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 30) select 0) select 0)},{[30,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 30) select 0) select 1)},{[30,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 30) select 0) select 2)},{[30,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 30) select 0) select 3)},{[30,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SelectionFrameColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 31) select 0) select 0)},{[31,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 31) select 0) select 1)},{[31,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 31) select 0) select 2)},{[31,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 31) select 0) select 3)},{[31,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SelectionAreaColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 32) select 0) select 0)},{[32,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 32) select 0) select 1)},{[32,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 32) select 0) select 2)},{[32,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 32) select 0) select 3)},{[32,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"FirstLedColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 33) select 0) select 0)},{[33,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 33) select 0) select 1)},{[33,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 33) select 0) select 2)},{[33,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 33) select 0) select 3)},{[33,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"SecondLedColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 34) select 0) select 0)},{[34,0,0] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 34) select 0) select 1)},{[34,1,0] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 34) select 0) select 2)},{[34,2,0] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 34) select 0) select 3)},{[34,3,0] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"XCamTextColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 35) select 0) select 0)},{[35,0,1] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 35) select 0) select 1)},{[35,1,1] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 35) select 0) select 2)},{[35,2,1] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 35) select 0) select 3)},{[35,3,1] spawn xCam_fChangeColor}],
								["",[],{},{}]
							],
							[
								"IconColor",
								["Red",[0,1,0.1,100],{(((cXam_Color_Array select 36) select 0) select 0)},{[36,0,9] spawn xCam_fChangeColor}],
								["Green",[0,1,0.1,100],{(((cXam_Color_Array select 36) select 0) select 1)},{[36,1,9] spawn xCam_fChangeColor}],
								["Blue",[0,1,0.1,100],{(((cXam_Color_Array select 36) select 0) select 2)},{[36,2,9] spawn xCam_fChangeColor}],
								["Opacity",[0,1,0.1,100],{(((cXam_Color_Array select 36) select 0) select 3)},{[36,3,9] spawn xCam_fChangeColor}],
								["",[],{},{}]
							]
						];
	};
	Default {_setting = [0]};
};

if(count _setting == 1) then
{
	_setting = [];
};
_setting