class SIL_RscText
{
	type=0;
	idc=-1;
	style=2;
	colorText[]={0.75,0.75,0.75,1};
	colorBackground[]={0,0,0,0};
	font="PuristaMedium";
	sizeEx=0.025;
};
class SIL_ActiveText
{
	idc=-1;
	type=11;
	font="PuristaMedium";
	sizeEx=0.024;
	color[]={0,0,0,0};
	colorActive[]={1,1,1,1};
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_EdtText
{
	type=2;
	idc=-1;
	style=0;
	colorText[]={0.75,0.75,0.75,1};
	colorBackground[]={0,0,0,0};
	colorDisabled[]={1,1,1,0.40000001};
	colorSelection[]={1,1,1,0.60000002};
	font="PuristaMedium";
	sizeEx=0.025;
};
class SIL_RscLine
{
	type=11;
	idc=-1;
	style="ST_LINE";
	colorText[]={0.75,0.75,0.75,1};
	colorBackground[]={0,0,0,0};
	font="PuristaMedium";
	sizeEx=0.001;
};
class SIL_Slider
{
	type=3;
	idc=-1;
	style=1024;
	color[]={1,1,1,1};
	coloractive[]={1,0,0,0.5};
	colorText[]={0,0,0,1};
	colorBackground[]={0,0,0,0};
	font="RobotoCondensed";
	sizeEx=0.02;
};
class SIL_vSlider
{
	type=3;
	idc=-1;
	style=0;
	color[]={1,1,1,1};
	coloractive[]={1,0,0,0.5};
	colorText[]={0,0,0,1};
	colorBackground[]={0,0,0,0};
	font="RobotoCondensed";
	sizeEx=0.02;
};
class SIL_RscActiveText
{
	type=11;
	idc=-1;
	style=2;
	color[]={0.75,0.75,0.75,1};
	colorActive[]={1,1,1,1};
	font="PuristaMedium";
	sizeEx=0.025;
	soundClick[]={};
	soundEnter[]={};
	soundEscape[]={};
	soundPush[]={"",0.2,1};
	default=0;
};
class SIL_StructuredText
{
	type=0;
	idc=-1;
	style="0x00+ 16";
	colorText[]={0.75,0.75,0.75,1};
	colorBackground[]={0,0,0,0};
	font="PuristaMedium";
	lineSpacing=1;
	sizeEx=0.037999999;
};
class SIL_StructuredTextCenter
{
	type=0;
	idc=-1;
	style="0x02+ 16";
	colorText[]={0.75,0.75,0.75,1};
	colorBackground[]={0,0,0,0};
	font="PuristaMedium";
	lineSpacing=1;
	sizeEx=0.037999999;
};
class SIL_RscListBox
{
	type=5;
	style="ST_LEFT";
	idc=-1;
	colorSelect[]={0.1,0.1,0.1,1};
	colorSelectBackground[]={1,1,1,0.30000001};
	colorSelect2[]={1,1,1,1};
	colorSelectBackground2[]={1,1,1,0.80000001};
	colorScrollbar[]={0.2,0.2,0.2,1};
	arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
	colorText[]={0.1,0.1,0.1,1};
	colorBackground[]={1,1,1,0};
	colorBorder[]={0,0,0,1};
	colorShadow[]={0,0,0,1};
	colorDisabled[]={0.89999998,0.89999998,0.89999998,1};
	colorSelection[]={0.5,0.5,0.5,1};
	soundSelect[]=
	{
		"",
		0,
		1
	};
	soundExpand[]=
	{
		"",
		0,
		1
	};
	soundCollapse[]=
	{
		"",
		0,
		1
	};
	font="PuristaMedium";
	sizeEx=0.039999999;
	rowHeight=0.041999999;
	offsetX=0.003;
	offsetY=0.003;
	offsetPressedX=0.0020000001;
	offsetPressedY=0.0020000001;
	colorFocused[]={1,0,0,0};
	borderSize=0;
	autoScrollSpeed=0;
	autoScrollDelay=0;
	autoScrollRewind=0;
	maxHistoryDelay=0;
	class ListScrollBar
	{
		color[]={1,1,1,1};
		colorActive[]={1,1,1,1};
		colorDisabled[]={1,1,1,0.30000001};
		thumb="\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		border="\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
		shadow=0;
	};
};
class SIL_RscListBoxD
{
	type=5;
	style="ST_LEFT";
	idc=-1;
	colorSelect[]={0.1,0.1,0.1,1};
	colorSelectBackground[]={0,0,0,0.30000001};
	colorSelect2[]={1,1,1,1};
	colorSelectBackground2[]={1,1,1,0.80000001};
	colorScrollbar[]={0.2,0.2,0.2,1};
	arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
	colorText[]={0.1,0.1,0.1,1};
	colorBackground[]={1,1,1,0};
	colorBorder[]={0,0,0,1};
	colorShadow[]={0,0,0,1};
	colorDisabled[]={0.89999998,0.89999998,0.89999998,1};
	colorSelection[]={0.5,0.5,0.5,1};
	soundSelect[]=
	{
		"",
		0,
		1
	};
	soundExpand[]=
	{
		"",
		0,
		1
	};
	soundCollapse[]=
	{
		"",
		0,
		1
	};
	font="PuristaMedium";
	sizeEx=0.039999999;
	rowHeight=0.041999999;
	offsetX=0.003;
	offsetY=0.003;
	offsetPressedX=0.0020000001;
	offsetPressedY=0.0020000001;
	colorFocused[]={1,0,0,0};
	borderSize=0;
	autoScrollSpeed=0;
	autoScrollDelay=0;
	autoScrollRewind=0;
	maxHistoryDelay=0;
	class ListScrollBar
	{
		color[]={1,1,1,1};
		colorActive[]={1,1,1,1};
		colorDisabled[]={1,1,1,0.30000001};
		thumb="\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		border="\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
		shadow=0;
	};
};
class SIL_RscListBoxG
{
	type=5;
	style=16;
	idc=-1;
	w=0.27500001;
	h=0.039999999;
	font="PuristaMedium";
	colorSelect[]={1,1,1,1};
	colorText[]={1,1,1,1};
	colorBackground[]={0.28,0.28,0.28,0};
	colorSelect2[]={1,1,1,1};
	colorSelectBackground[]={0.34999999,0.34999999,0.34999999,0.69999999};
	colorSelectBackground2[]={1,1,1,0};
	colorScrollbar[]={0.2,0.2,0.2,0};
	arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
	wholeHeight=0.44999999;
	rowHeight=0.039999999;
	color[]={0.69999999,0.69999999,0.69999999,0};
	colorActive[]={0,0,0,0};
	colorDisabled[]={1,0,0,0};
	sizeEx=0.023;
	soundSelect[]=
	{
		"",
		0.1,
		1
	};
	soundExpand[]=
	{
		"",
		0.1,
		1
	};
	soundCollapse[]=
	{
		"",
		0.1,
		1
	};
	maxHistoryDelay=1;
	autoScrollSpeed=0;
	autoScrollDelay=0;
	autoScrollRewind=1;
	class ListScrollBar
	{
		color[]={1,1,1,0.40000001};
		colorActive[]={1,1,1,1};
		colorDisabled[]={1,1,1,0.30000001};
		thumb="\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		border="\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
	};
};
class SIL_RscCombo
{
	style=16;
	type=4;
	shadow=0;
	colorSelect[]={0.1,0.1,0.1,1};
	soundExpand[]=
	{
		"",
		0.1,
		1
	};
	colorText[]={1,1,1,1};
	soundCollapse[]=
	{
		"",
		0.1,
		1
	};
	maxHistoryDelay=1;
	colorBackground[]={1,1,1,0.80000001};
	colorSelectBackground[]={0.85000002,0.85000002,0.85000002,0.69999999};
	color_Rscrollbar[]={1,0,0,1};
	soundSelect[]=
	{
		"",
		0,
		1
	};
	arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
	wholeHeight=0.44999999;
	color[]={1,1,1,1};
	colorActive[]={1,0,0,1};
	colorDisabled[]={1,1,1,0.25};
	font="PuristaMedium";
	sizeEx=0.023;
	class ComboScrollBar
	{
		color[]={1,1,1,0.40000001};
		colorActive[]={1,1,1,1};
		colorDisabled[]={1,1,1,0.30000001};
		thumb="\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowEmpty="\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		arrowFull="\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		border="\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
		shadow=0;
		scrollSpeed=0.059999999;
		width=0;
		height=0;
		autoScrollEnabled=1;
		autoScrollSpeed=-1;
		autoScrollDelay=5;
		autoScrollRewind=0;
	};
};
class SIL_buttons2
{
	idc=-1;
	type=1;
	style=2;
	font="PuristaMedium";
	sizeEx=0.02;
	colorText[]={0.20999999,0.25999999,0.23999999,0};
	colorFocused[]={0,0,0,0};
	colorDisabled[]={1,0,0,0};
	colorBackground[]={0.20999999,0.25999999,0.23999999,0.1};
	colorBackgroundDisabled[]={0,0,0,0};
	colorBackgroundActive[]={1,1,1,0.050000001};
	offsetX=0;
	offsetY=0;
	offsetPressedX=0;
	offsetPressedY=0;
	colorShadow[]={0,0,0,0};
	colorBorder[]={1,1,1,0};
	borderSize=0;
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0.1,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_buttons3
{
	idc=-1;
	type=1;
	style=2;
	font="PuristaMedium";
	sizeEx=0.02;
	colorText[]={0.20999999,0.25999999,0.23999999,1};
	colorFocused[]={0,0,0,1};
	colorDisabled[]={1,0,0,0};
	colorBackground[]={0.20999999,0.25999999,0.23999999,0};
	colorBackgroundDisabled[]={0,0,0,0};
	colorBackgroundActive[]={0,1,0,1};
	offsetX=0;
	offsetY=0;
	offsetPressedX=0;
	offsetPressedY=0;
	colorShadow[]={0,0,0,0};
	colorBorder[]={1,1,1,0};
	borderSize=0;
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0.1,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_buttons4
{
	idc=-1;
	type=1;
	style=2;
	font="PuristaMedium";
	sizeEx=0.02;
	colorText[]={0.89999998,0.89999998,0.89999998,1};
	colorFocused[]={0,0,0,0};
	colorDisabled[]={1,0,0,0};
	colorBackground[]={0.30000001,0.30000001,0.30000001,0};
	colorBackgroundDisabled[]={0,0,0,1};
	colorBackgroundActive[]={0.2,0.2,0.2,0};
	offsetX=0;
	offsetY=0;
	offsetPressedX=0;
	offsetPressedY=0;
	colorShadow[]={0,0,0,0};
	colorBorder[]={1,1,1,0};
	borderSize=0;
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0.1,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_buttons5
{
	idc=-1;
	type=1;
	style=2;
	font="PuristaMedium";
	sizeEx=0.02;
	colorText[]={0,0,0,1};
	colorFocused[]={0,0,0,0};
	colorDisabled[]={1,0,0,0};
	colorBackground[]={0.5,0.5,0.5,0};
	colorBackgroundDisabled[]={0,0,0,0};
	colorBackgroundActive[]={0.60000002,0.60000002,0.60000002,1};
	offsetX=0;
	offsetY=0;
	offsetPressedX=0;
	offsetPressedY=0;
	colorShadow[]={0,0,0,0};
	colorBorder[]={1,1,1,0};
	borderSize=0;
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0.1,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_buttons6
{
	idc=-1;
	type=1;
	style=2;
	font="PuristaMedium";
	sizeEx=0.02;
	colorText[]={0.1,0.1,0.1,1};
	colorFocused[]={0,0,0,1};
	colorDisabled[]={0.1,0.1,0.1,0.2};
	colorBackground[]={0.69999999,0.69999999,0.69999999,0};
	colorBackgroundDisabled[]={0.69999999,0.69999999,0.69999999,0};
	colorBackgroundActive[]={0.1,1,0.050000001,0};
	offsetX=0.003;
	offsetY=0.003;
	offsetPressedX=0.0020000001;
	offsetPressedY=0.0020000001;
	colorShadow[]={0,0,0,0};
	colorBorder[]={1,1,1,0};
	borderSize=0;
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0.1,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_buttons7
{
	idc=-1;
	type=1;
	style=2;
	font="PuristaMedium";
	sizeEx=0.02;
	colorText[]={0.89999998,0.89999998,0.89999998,1};
	colorFocused[]={0,0,0,1};
	colorDisabled[]={0.89999998,0.89999998,0.89999998,0.1};
	colorBackground[]={0.2,0.2,0.2,0};
	colorBackgroundDisabled[]={0.2,0.2,0.2,0};
	colorBackgroundActive[]={0.89999998,0.5,0.050000001,0};
	offsetX=0;
	offsetY=0;
	offsetPressedX=0;
	offsetPressedY=0;
	colorShadow[]={0,0,0,0};
	colorBorder[]={1,1,1,0};
	borderSize=0;
	soundEnter[]=
	{
		"",
		0,
		1
	};
	soundPush[]=
	{
		"",
		0.1,
		1
	};
	soundClick[]=
	{
		"",
		0,
		1
	};
	soundEscape[]=
	{
		"",
		0,
		1
	};
};
class SIL_combo
{
	idc=-1;
	type="CT_COMBO";
	style="ST_LEFT";
	colorSelect[]={0.89999998,0.89999998,0.89999998,1};
	colorSelectBackground[]={0.89999998,0.89999998,0.89999998,0.1};
	colorText[]={0.89999998,0.89999998,0.89999998,1};
	colorScrollbar[]={0,0,0,1};
	colorBackground[]={0,0,0,0.69999999};
	colorBorder[]={0,0,0,1};
	colorShadow[]={0,0,0,1};
	soundSelect[]=
	{
		"",
		0,
		1
	};
	soundExpand[]=
	{
		"",
		0,
		1
	};
	soundCollapse[]=
	{
		"",
		0,
		1
	};
	colorDisabled[]={0.89999998,0.89999998,0.89999998,1};
	colorSelection[]={0.5,0.5,0.5,1};
	borderSize=0;
	font="PuristaMedium";
	sizeEx=0.02;
	rowHeight=0.025;
	wholeHeight="10 * 0.025";
	text="";
	maxHistoryDelay=0;
	default=1;
	x=0;
	y=0;
	w=0;
	h=0;
	thumb="#(argb,8,8,3)color(1,1,1,1)";
	arrowEmpty="#(argb,8,8,3)color(1,1,1,1)";
	arrowFull="#(argb,8,8,3)color(1,1,1,1)";
	border="#(argb,8,8,3)color(1,1,1,1)";
	autoScrollSpeed=-1;
	autoScrollDelay=5;
	autoScrollRewind=0;
	class ScrollBar
	{
		color[]={1,1,1,0.60000002};
		colorActive[]={1,1,1,1};
		colorDisabled[]={1,1,1,0.30000001};
		thumb="#(argb,8,8,3)color(1,1,1,1)";
		arrowEmpty="#(argb,8,8,3)color(1,1,1,1)";
		arrowFull="#(argb,8,8,3)color(1,1,1,1)";
		border="#(argb,8,8,3)color(1,1,1,1)";
	};
};
class SIL_Map
{
	access=0;
	alphaFadeEndScale=0.40000001;
	alphaFadeStartScale=0.34999999;
	colorBackground[]={0.96899998,0.95700002,0.949,1};
	colorCountlines[]={0.57200003,0.354,0.18799999,0.25};
	colorCountlinesWater[]={0.491,0.57700002,0.70200002,0.30000001};
	colorForest[]={0.62400001,0.77999997,0.38800001,0.5};
	colorForestBorder[]={0,0,0,0};
	colorGrid[]={0.1,0.1,0.1,0.60000002};
	colorGridMap[]={0.1,0.1,0.1,0.60000002};
	colorInactive[]={1,1,1,0.5};
	colorLevels[]={0.28600001,0.177,0.093999997,0.5};
	colorMainCountlines[]={0.57200003,0.354,0.18799999,0.5};
	colorMainCountlinesWater[]={0.491,0.57700002,0.70200002,0.60000002};
	colorMainRoads[]={0.89999998,0.5,0.30000001,1};
	colorMainRoadsFill[]={1,0.60000002,0.40000001,1};
	colorNames[]={0.1,0.1,0.1,0.89999998};
	colorOutside[]={0,0,0,1};
	colorPowerLines[]={0.1,0.1,0.1,1};
	colorRailWay[]={0.80000001,0.2,0,1};
	colorRoads[]={0.69999999,0.69999999,0.69999999,1};
	colorRoadsFill[]={1,1,1,1};
	colorRocks[]={0,0,0,0.30000001};
	colorRocksBorder[]={0,0,0,0};
	colorSea[]={0.46700001,0.63099998,0.85100001,0.5};
	colorText[]={0,0,0,1};
	colorTracks[]={0.83999997,0.75999999,0.64999998,0.15000001};
	colorTracksFill[]={0.83999997,0.75999999,0.64999998,1};
	font="TahomaB";
	fontGrid="TahomaB";
	fontInfo="PuristaMedium";
	fontLabel="PuristaMedium";
	fontLevel="TahomaB";
	fontNames="PuristaMedium";
	fontUnits="TahomaB";
	h="SafeZoneH - 1.5 *      (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
	maxSatelliteAlpha=0.85000002;
	moveOnEdges=1;
	ptsPerSquareCLn=10;
	ptsPerSquareCost=10;
	ptsPerSquareExp=10;
	ptsPerSquareFor=9;
	ptsPerSquareForEdge=9;
	ptsPerSquareObj=9;
	ptsPerSquareRoad=6;
	ptsPerSquareSea=5;
	ptsPerSquareTxt=3;
	scaleDefault=0.16;
	scaleMax=1;
	scaleMin=0.001;
	shadow=0;
	showCountourInterval=0;
	sizeEx=0.039999999;
	sizeExGrid=0.02;
	sizeExInfo="(   (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
	sizeExLabel="(   (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
	sizeExLevel=0.02;
	sizeExNames="(   (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8) * 2";
	sizeExUnits="(   (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
	stickX[]=
	{
		0.2,
		"[""Gamma""",
		1,
		"1.5]"
	};
	stickY[]=
	{
		0.2,
		"[""Gamma""",
		1,
		"1.5]"
	};
	style=48;
	text="#(argb,8,8,3)color(1,1,1,1)";
	type=101;
	w="SafeZoneWAbs";
	x="SafeZoneXAbs";
	y="SafeZoneY + 1.5 *      (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
	class ActiveMarker
	{
		color[]={0.30000001,0.1,0.89999998,1};
		size=50;
	};
	class Bunker
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\bunker_ca.paa";
		importance="1.5 * 14 * 0.05";
		size=14;
	};
	class Bush
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0.44999999,0.63999999,0.33000001,0.40000001};
		icon="\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
		importance="0.2 * 14 * 0.05 * 0.05";
		size="14/2";
	};
	class BusStop
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\busstop_CA.paa";
		importance=1;
		size=24;
	};
	class Chapel
	{
		coefMax=4;
		coefMin=0.85000002;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\Chapel_CA.paa";
		importance=1;
		size=24;
	};
	class Church
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\church_CA.paa";
		importance=1;
		size=24;
	};
	class Command
	{
		coefMax=1;
		coefMin=1;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\waypoint_ca.paa";
		importance=1;
		size=18;
	};
	class Cross
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\Cross_CA.paa";
		importance=1;
		size=24;
	};
	class CustomMark
	{
		coefMax=1;
		coefMin=1;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\custommark_ca.paa";
		importance=1;
		size=24;
	};
	class Fortress
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\bunker_ca.paa";
		importance="2 * 16 * 0.05";
		size=16;
	};
	class Fountain
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\fountain_ca.paa";
		importance="1 * 12 * 0.05";
		size=11;
	};
	class Fuelstation
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\fuelstation_CA.paa";
		importance=1;
		size=24;
	};
	class Hospital
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\hospital_CA.paa";
		importance=1;
		size=24;
	};
	class Legend
	{
		color[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		font="PuristaMedium";
		h="3.5 *      (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
		sizeEx="(   (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
		w="10 *      (   ((safezoneW / safezoneH) min 1.2) / 40)";
		x="SafeZoneX +      (   ((safezoneW / safezoneH) min 1.2) / 40)";
		y="SafeZoneY + safezoneH - 4.5 *      (   (   ((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
	};
	class Lighthouse
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\lighthouse_CA.paa";
		importance=1;
		size=24;
	};
	class power
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\power_CA.paa";
		importance=1;
		size=24;
	};
	class powersolar
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\powersolar_CA.paa";
		importance=1;
		size=24;
	};
	class powerwind
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\powerwind_CA.paa";
		importance=1;
		size=24;
	};
	class powerwave
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\powerwave_CA.paa";
		importance=1;
		size=24;
	};
	class Quay
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\quay_CA.paa";
		importance=1;
		size=24;
	};
	class Rock
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0.1,0.1,0.1,0.80000001};
		icon="\A3\ui_f\data\map\mapcontrol\rock_ca.paa";
		importance="0.5 * 12 * 0.05";
		size=12;
	};
	class Ruin
	{
		coefMax=4;
		coefMin=1;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\ruin_ca.paa";
		importance="1.2 * 16 * 0.05";
		size=16;
	};
	class shipwreck
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\shipwreck_CA.paa";
		importance=1;
		size=24;
	};
	class SmallTree
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0.44999999,0.63999999,0.33000001,0.40000001};
		icon="\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
		importance="0.6 * 12 * 0.05";
		size=12;
	};
	class Stack
	{
		coefMax=4;
		coefMin=0.89999998;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\stack_ca.paa";
		importance="2 * 16 * 0.05";
		size=20;
	};
	class Task
	{
		coefMax=1;
		coefMin=1;
		color[]=
		{
			"(profilenamespace getvariable ['IGUI_TEXT_RGB_R',0])",
			"(profilenamespace getvariable ['IGUI_TEXT_RGB_G',1])",
			"(profilenamespace getvariable ['IGUI_TEXT_RGB_B',1])",
			"(profilenamespace getvariable ['IGUI_TEXT_RGB_A',0.8])"
		};
		colorCanceled[]={0.69999999,0.69999999,0.69999999,1};
		colorCreated[]={1,1,1,1};
		colorDone[]={0.69999999,1,0.30000001,1};
		colorFailed[]={1,0.30000001,0.2,1};
		icon="\A3\ui_f\data\map\mapcontrol\taskIcon_CA.paa";
		iconCanceled="\A3\ui_f\data\map\mapcontrol\taskIconCanceled_CA.paa";
		iconCreated="\A3\ui_f\data\map\mapcontrol\taskIconCreated_CA.paa";
		iconDone="\A3\ui_f\data\map\mapcontrol\taskIconDone_CA.paa";
		iconFailed="\A3\ui_f\data\map\mapcontrol\taskIconFailed_CA.paa";
		importance=1;
		size=27;
	};
	class Tourism
	{
		coefMax=4;
		coefMin=0.69999999;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\tourism_ca.paa";
		importance="1 * 16 * 0.05";
		size=16;
	};
	class Transmitter
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\transmitter_CA.paa";
		importance=1;
		size=24;
	};
	class Tree
	{
		coefMax=4;
		coefMin=0.25;
		color[]={0.44999999,0.63999999,0.33000001,0.40000001};
		icon="\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
		importance="0.9 * 16 * 0.05";
		size=12;
	};
	class ViewTower
	{
		coefMax=4;
		coefMin=0.5;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\viewtower_ca.paa";
		importance="2.5 * 16 * 0.05";
		size=16;
	};
	class Watertower
	{
		coefMax=1;
		coefMin=0.85000002;
		color[]={1,1,1,1};
		icon="\A3\ui_f\data\map\mapcontrol\watertower_CA.paa";
		importance=1;
		size=24;
	};
	class Waypoint
	{
		coefMax=1;
		coefMin=1;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\waypoint_ca.paa";
		importance=1;
		size=24;
	};
	class WaypointCompleted
	{
		coefMax=1;
		coefMin=1;
		color[]={0,0,0,1};
		icon="\A3\ui_f\data\map\mapcontrol\waypointCompleted_ca.paa";
		importance=1;
		size=24;
	};
};
class xCam_Dlg
{
	idd=10000;
	movingEnable=0;
	onLoad="uiNamespace setVariable [""xCam_Ctrls"", _this select 0]";
	controlsBackground[]=
	{
		"xCam_Plain"
	};
	duration=1;
	class xCam_Plain: SIL_RscActiveText
	{
		idc=1000;
		type=11;
		style=48;
		x="(0.161 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(1.2 * SafeZoneW)";
		h="(0.972 * SafeZoneH)";
		text="#(argb,8,8,3)color(1,1,1,1)";
		color[]={0,0,0,0};
		colorActive[]={0,0,0,0};
		onMouseMoving="xCam_Mouse_Move = true;[_this select 0, _this select 1, _this select 2,0] spawn xCam_fMouseCtrl";
		onMouseHolding="xCam_Mouse_Move = false";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1] execVM ""\xCam\xCam\data\xCam_Button_Ctrl.sqf""";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2] execVM ""\xCam\xCam\data\xCam_Button_Ctrl.sqf""";
		onMouseZChanged="[_this select 0,_this select 1] execVM ""\xCam\xCam\data\xCam_Wheel_Ctrl.sqf""";
		onMouseButtonDblClick="[_this select 0,_this select 1,_this select 2,_this select 3,3] execVM ""\xCam\xCam\data\xCam_Button_Ctrl.sqf""";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
		default=0;
	};
	cobjects[]={};
	controls[]=
	{
		"xCam_cross_1",
		"xCam_cross_2",
		"xCam_cross_3",
		"xCam_cross_4",
		"xCam_cross_5",
		"xCam_cross_6",
		"xCam_cross_7",
		"xCam_Favo_W_2",
		"xCam_Favo_W_1",
		"xCam_Favo_W_8",
		"xCam_Favo_W_3",
		"xCam_Favo_W_7",
		"xCam_Favo_W_6",
		"xCam_Favo_W_9",
		"xCam_Favo_W_10",
		"xCam_Favo_W_14",
		"xCam_Favo_W_15",
		"xCam_Favo_W_19",
		"xCam_Favo_W_21",
		"xCam_Favo_W_23",
		"xCam_Favo_W_11",
		"xCam_Favo_W_4",
		"xCam_Favo_W_5",
		"xCam_Favo_W_12",
		"xCam_Favo_W_13",
		"xCam_Favo_W_18",
		"xCam_Favo_W_20",
		"xCam_Favo_W_22",
		"xCam_Favo_W_16",
		"xCam_Favo_W_17",
		"xCam_Pref_W_2",
		"xCam_Pref_W_1",
		"xCam_Pref_W_8",
		"xCam_Pref_W_3",
		"xCam_Pref_W_7",
		"xCam_Pref_W_6",
		"xCam_Pref_W_9",
		"xCam_Pref_W_10",
		"xCam_Pref_W_14",
		"xCam_Pref_W_15",
		"xCam_Pref_W_19",
		"xCam_Pref_W_11",
		"xCam_Pref_W_4",
		"xCam_Pref_W_5",
		"xCam_Pref_W_12",
		"xCam_Pref_W_13",
		"xCam_Pref_W_18",
		"xCam_Pref_W_16",
		"xCam_Pref_W_17",
		"xCam_Spot_W_2",
		"xCam_Spot_W_1",
		"xCam_Spot_W_8",
		"xCam_Spot_W_3",
		"xCam_Spot_W_7",
		"xCam_Spot_W_6",
		"xCam_Spot_W_9",
		"xCam_Spot_W_10",
		"xCam_Spot_W_14",
		"xCam_Spot_W_22",
		"xCam_Spot_W_15",
		"xCam_Spot_W_20",
		"xCam_Spot_W_11",
		"xCam_Spot_W_4",
		"xCam_Spot_W_5",
		"xCam_Spot_W_12",
		"xCam_Spot_W_13",
		"xCam_Spot_W_21",
		"xCam_Spot_W_19",
		"xCam_Spot_W_16",
		"xCam_Spot_W_17",
		"xCam_Spot_W_18",
		"xCam_Syst_W_2",
		"xCam_Syst_W_1",
		"xCam_Syst_W_8",
		"xCam_Syst_W_3",
		"xCam_Syst_W_7",
		"xCam_Syst_W_6",
		"xCam_Syst_W_9",
		"xCam_Syst_W_10",
		"xCam_Syst_W_14",
		"xCam_Syst_W_15",
		"xCam_Syst_W_11",
		"xCam_Syst_W_4",
		"xCam_Syst_W_5",
		"xCam_Syst_W_12",
		"xCam_Syst_W_13",
		"xCam_Syst_W_16",
		"xCam_Syst_W_17",
		"xCam_Search_W_2",
		"xCam_Search_W_1",
		"xCam_Search_W_8",
		"xCam_Search_W_3",
		"xCam_Search_W_7",
		"xCam_Search_W_6",
		"xCam_Search_W_9",
		"xCam_Search_W_10",
		"xCam_Search_W_14",
		"xCam_Search_W_15",
		"xCam_Search_W_19",
		"xCam_Search_W_11",
		"xCam_Search_W_4",
		"xCam_Search_W_5",
		"xCam_Search_W_12",
		"xCam_Search_W_13",
		"xCam_Search_W_18",
		"xCam_Search_W_16",
		"xCam_Search_W_17",
		"xCam_Info_1",
		"xCam_Info_457",
		"xCam_Info_443",
		"xCam_Info_425",
		"xCam_Info_21",
		"xCam_Info_438",
		"xCam_Info_412",
		"xCam_Info_430",
		"xCam_Info_484",
		"xCam_Info_485",
		"xCam_Info_486",
		"xCam_Info_487",
		"xCam_Info_488",
		"xCam_Info_489",
		"xCam_Info_607",
		"xCam_Info_600",
		"xCam_Info_604",
		"xCam_Info_605",
		"xCam_Info_606",
		"xCam_Info_601",
		"xCam_Info_602",
		"xCam_Info_603",
		"xCam_Mapc_1",
		"xCam_Mapc_2",
		"xCam_Mapc_3",
		"xCam_btn_BG_102",
		"xCam_Mapc_4",
		"xCam_Mapc_5",
		"xCam_Mapc_6",
		"xCam_Mapc_7",
		"xCam_Mapc_8",
		"xCam_Mapc_9",
		"xCam_Mapc_10",
		"xCam_Map",
		"xCam_Head_1",
		"xCam_Head_2",
		"xCam_Head_5",
		"xCam_Head_4",
		"xCam_Head_7",
		"xCam_Head_6",
		"xCam_Head_9",
		"xCam_Head_8",
		"xCam_Head_11",
		"xCam_Head_10",
		"xCam_Head_13",
		"xCam_Head_12",
		"xCam_Head_15",
		"xCam_Head_17",
		"xCam_Head_19",
		"xCam_Head_14",
		"xCam_Head_18",
		"xCam_Head_16",
		"xCam_Head_3",
		"xCam_Info_471",
		"xCam_Info_472",
		"xCam_Info_300",
		"xCam_Info_473",
		"xCam_Info_474",
		"xCam_Info_475",
		"xCam_Info_573",
		"xCam_Info_574",
		"xCam_Info_575",
		"xCam_Info_476",
		"xCam_Info_477",
		"xCam_Info_478",
		"xCam_Info_479",
		"xCam_Info_480",
		"xCam_Info_481",
		"xCam_btn_BG_1",
		"xCam_btn_BG_2",
		"xCam_btn_BG_3",
		"xCam_btn_BG_4",
		"xCam_btn_BG_5",
		"xCam_btn_BG_6",
		"xCam_btn_BG_7",
		"xCam_btn_BG_8",
		"xCam_btn_BG_103",
		"xCam_btn_BG_104",
		"xCam_btn_BG_9",
		"xCam_btn_BG_10",
		"xCam_btn_BG_97",
		"xCam_btn_BG_11",
		"xCam_btn_BG_12",
		"xCam_btn_BG_13",
		"xCam_btn_BG_14",
		"xCam_btn_BG_15",
		"xCam_btn_BG_16",
		"xCam_btn_BG_17",
		"xCam_btn_BG_18",
		"xCam_btn_BG_19",
		"xCam_btn_BG_20",
		"xCam_btn_BG_21",
		"xCam_btn_BG_22",
		"xCam_btn_BG_23",
		"xCam_btn_BG_24",
		"xCam_btn_BG_25",
		"xCam_btn_BG_26",
		"xCam_btn_BG_27",
		"xCam_btn_BG_28",
		"xCam_btn_BG_29",
		"xCam_btn_BG_30",
		"xCam_btn_BG_31",
		"xCam_btn_BG_32",
		"xCam_btn_BG_33",
		"xCam_btn_BG_34",
		"xCam_btn_BG_35",
		"xCam_btn_BG_36",
		"xCam_btn_BG_37",
		"xCam_btn_BG_38",
		"xCam_btn_BG_39",
		"xCam_btn_BG_40",
		"xCam_btn_BG_41",
		"xCam_btn_BG_42",
		"xCam_btn_BG_43",
		"xCam_btn_BG_44",
		"xCam_btn_BG_45",
		"xCam_btn_BG_46",
		"xCam_btn_BG_98",
		"xCam_btn_BG_99",
		"xCam_btn_BG_100",
		"xCam_btn_BG_101",
		"xCam_btn_BG_47",
		"xCam_btn_BG_48",
		"xCam_btn_BG_49",
		"xCam_btn_BG_50",
		"xCam_btn_BG_51",
		"xCam_btn_BG_52",
		"xCam_btn_BG_53",
		"xCam_btn_BG_54",
		"xCam_btn_BG_55",
		"xCam_btn_BG_56",
		"xCam_btn_BG_61",
		"xCam_btn_BG_62",
		"xCam_btn_BG_63",
		"xCam_btn_BG_64",
		"xCam_btn_BG_65",
		"xCam_btn_BG_66",
		"xCam_btn_BG_67",
		"xCam_btn_BG_68",
		"xCam_btn_BG_69",
		"xCam_btn_BG_70",
		"xCam_btn_BG_71",
		"xCam_btn_BG_72",
		"xCam_btn_BG_73",
		"xCam_btn_BG_74",
		"xCam_btn_BG_75",
		"xCam_btn_BG_76",
		"xCam_btn_BG_77",
		"xCam_btn_BG_78",
		"xCam_btn_BG_79",
		"xCam_btn_BG_80",
		"xCam_btn_BG_81",
		"xCam_btn_BG_82",
		"xCam_btn_BG_83",
		"xCam_btn_BG_84",
		"xCam_btn_BG_85",
		"xCam_btn_BG_86",
		"xCam_btn_BG_87",
		"xCam_btn_BG_88",
		"xCam_btn_BG_89",
		"xCam_btn_BG_90",
		"xCam_btn_BG_91",
		"xCam_btn_BG_92",
		"xCam_btn_BG_93",
		"xCam_btn_BG_94",
		"xCam_List_1",
		"xCam_List_2",
		"xCam_List_3",
		"xCam_List_6",
		"xCam_List_10",
		"xCam_List_11",
		"xCam_List_12",
		"xCam_List_15",
		"xCam_List_16",
		"xCam_List_17",
		"xCam_Multi_1",
		"xCam_Multi_2",
		"xCam_btn_0",
		"xCam_btn_1",
		"xCam_btn_2",
		"xCam_btn_3",
		"xCam_btn_4",
		"xCam_btn_5",
		"xCam_List_13",
		"xCam_List_14",
		"xCam_Multi_3",
		"xCam_Line_1",
		"xCam_Line_2",
		"xCam_Line_3",
		"xCam_btn_6",
		"xCam_btn_7",
		"xCam_btn_8",
		"xCam_btn_9",
		"xCam_btn_10",
		"xCam_btn_11",
		"xCam_btn_12",
		"xCam_btn_13",
		"xCam_btn_14",
		"xCam_btn_15",
		"xCam_btn_16",
		"xCam_btn_17",
		"xCam_btn_18",
		"xCam_btn_19",
		"xCam_btn_20",
		"xCam_btn_23",
		"xCam_btn_24",
		"xCam_btn_25",
		"xCam_btn_26",
		"xCam_Info_17",
		"xCam_Info_18",
		"xCam_Info_22",
		"xCam_Info_411",
		"xCam_Info_413",
		"xCam_Info_414",
		"xCam_Info_415",
		"xCam_Info_416",
		"xCam_Info_417",
		"xCam_Info_418",
		"xCam_Info_419",
		"xCam_Info_420",
		"xCam_Info_482",
		"xCam_Info_421",
		"xCam_Info_422",
		"xCam_Info_423",
		"xCam_Info_424",
		"xCam_Info_426",
		"xCam_Info_427",
		"xCam_Info_428",
		"xCam_Info_429",
		"xCam_Info_400",
		"xCam_Info_401",
		"xCam_Info_402",
		"xCam_Info_403",
		"xCam_Info_404",
		"xCam_Info_405",
		"xCam_Info_406",
		"xCam_Info_407",
		"xCam_Info_408",
		"xCam_Info_409",
		"xCam_Info_410",
		"xCam_btn_29",
		"xCam_btn_30",
		"xCam_btn_31",
		"xCam_btn_32",
		"xCam_btn_33",
		"xCam_btn_34",
		"xCam_btn_35",
		"xCam_btn_36",
		"xCam_btn_37",
		"xCam_btn_38",
		"xCam_btn_39",
		"xCam_List_4",
		"xCam_List_5",
		"xCam_btn_40",
		"xCam_btn_41",
		"xCam_btn_42",
		"xCam_btn_43",
		"xCam_btn_44",
		"xCam_btn_45",
		"xCam_btn_46",
		"xCam_btn_47",
		"xCam_btn_48",
		"xCam_btn_49",
		"xCam_btn_50",
		"xCam_btn_60",
		"xCam_btn_61",
		"xCam_btn_62",
		"xCam_btn_63",
		"xCam_btn_64",
		"xCam_Info_436",
		"xCam_Info_437",
		"xCam_Info_439",
		"xCam_Info_440",
		"xCam_Info_441",
		"xCam_Info_442",
		"xCam_Info_483",
		"xCam_Lbtn_1",
		"xCam_Lbtn_2",
		"xCam_Lbtn_3",
		"xCam_Lbtn_4",
		"xCam_Lbtn_5",
		"xCam_Lbtn_6",
		"xCam_Lbtn_7",
		"xCam_Lbtn_8",
		"xCam_Lbtn_9",
		"xCam_Lbtn_10",
		"xCam_Lbtn_11",
		"xCam_Lbtn_12",
		"xCam_Lbtn_13",
		"xCam_Lbtn_14",
		"xCam_Lbtn_15",
		"xCam_Lbtn_16",
		"xCam_Lbtn_17",
		"xCam_Lbtn_18",
		"xCam_Lbtn_19",
		"xCam_Lbtn_20",
		"xCam_Lbtn_21",
		"xCam_Lbtn_22",
		"xCam_Lbtn_23",
		"xCam_Lbtn_24",
		"xCam_Lbtn_25",
		"xCam_Lbtn_26",
		"xCam_Lbtn_27",
		"xCam_Lbtn_28",
		"xCam_Lbtn_29",
		"xCam_Lbtn_30",
		"xCam_Lbtn_31",
		"xCam_Lbtn_32",
		"xCam_Lbtn_33",
		"xCam_Lbtn_34",
		"xCam_Lbtn_35",
		"xCam_Lbtn_36",
		"xCam_Lbtn_37",
		"xCam_Lbtn_38",
		"xCam_Info_445",
		"xCam_Info_446",
		"xCam_Info_447",
		"xCam_Info_448",
		"xCam_Info_450",
		"xCam_Info_452",
		"xCam_Info_454",
		"xCam_Info_455",
		"xCam_Info_456",
		"xCam_Info_453",
		"xCam_Info_501",
		"xCam_Info_451",
		"xCam_Info_449",
		"xCam_Info_2",
		"xCam_Info_3",
		"xCam_Info_9",
		"xCam_Info_10",
		"xCam_Info_11",
		"xCam_Info_4",
		"xCam_Info_13",
		"xCam_Info_500",
		"xCam_Info_458",
		"xCam_Info_459",
		"xCam_Info_460",
		"xCam_Info_461",
		"xCam_Info_462",
		"xCam_Info_463",
		"xCam_Info_464",
		"xCam_Info_465",
		"xCam_Info_466",
		"xCam_Info_467",
		"xCam_Info_468",
		"xCam_Info_469",
		"xCam_Info_470",
		"xCam_Info_492",
		"xCam_Info_12",
		"xCam_Info_14",
		"xCam_Info_15",
		"xCam_Info_16",
		"xCam_Disabled",
		"xCam_Info_493",
		"xCam_Load_1",
		"xCam_Load_2",
		"xCam_Load_3",
		"xCam_btn_BG_95",
		"xCam_Load_4",
		"xCam_Load_6",
		"xCam_Load_7",
		"xCam_Load_9",
		"xCam_Load_5",
		"xCam_Load_8",
		"xCam_Load_11",
		"xCam_Load_12",
		"xCam_Load_13",
		"xCam_btn_BG_96",
		"xCam_Load_14",
		"xCam_Load_16",
		"xCam_Load_17",
		"xCam_Load_19",
		"xCam_Load_15",
		"xCam_Load_18",
		"xCam_Init_11",
		"xCam_Init_12",
		"xCam_Init_13",
		"xCam_Init_16",
		"xCam_Init_17",
		"xCam_Init_19",
		"xCam_Init_14",
		"xCam_Init_18",
		"xCam_Init_15",
		"xCam_Input_9",
		"xCam_Input_5",
		"xCam_Info_491",
		"xCam_Input_6",
		"xCam_Info_20",
		"xCam_Input_7",
		"xCam_btn_BG_59",
		"xCam_btn_BG_60",
		"xCam_btn_27",
		"xCam_btn_28",
		"xCam_ovl_1",
		"xCam_Info_431",
		"xCam_Info_432",
		"xCam_Info_433",
		"xCam_Info_434",
		"xCam_Info_435",
		"xCam_Info_444",
		"xCam_HLight_1",
		"xCam_HLight_2",
		"xCam_HLight_3",
		"xCam_HLight_4",
		"xCam_HLight_5",
		"xCam_HLight_6",
		"xCam_HLight_7",
		"xCam_HLight_8",
		"xCam_Quick_W_1",
		"xCam_Quick_W_2",
		"xCam_Quick_W_3",
		"xCam_Quick_W_4",
		"xCam_Quick_W_11",
		"xCam_Quick_W_12",
		"xCam_Quick_W_13",
		"xCam_Quick_W_14",
		"xCam_Quick_W_15",
		"xCam_Quick_W_16",
		"xCam_Quick_W_5",
		"xCam_Quick_W_6",
		"xCam_Quick_W_7",
		"xCam_Quick_W_8",
		"xCam_Quick_W_9",
		"xCam_Quick_W_10",
		"xCam_Quick_W_22",
		"xCam_Quick_W_23",
		"xCam_Quick_W_24",
		"xCam_Quick_W_25",
		"xCam_Quick_W_26",
		"xCam_Quick_W_17",
		"xCam_Quick_W_18",
		"xCam_Quick_W_19",
		"xCam_Quick_W_20",
		"xCam_Quick_W_21",
		"xCam_Quick_W_28",
		"xCam_Quick_W_27",
		"xCam_Quick_W_30",
		"xCam_Quick_W_29",
		"xCam_Quick_W_32",
		"xCam_Quick_W_31",
		"xCam_Overlay1",
		"xCam_Overlay2",
		"xCam_SelectC_1",
		"xCam_SelectC_2",
		"xCam_SelectC_3",
		"xCam_SelectC_8",
		"xCam_SelectC_9",
		"xCam_SelectC_10",
		"xCam_SelectC_11",
		"xCam_SelectC_4",
		"xCam_SelectC_5",
		"xCam_SelectC_7",
		"xCam_SelectC_13",
		"xCam_SelectC_12",
		"xCam_SelectC_15",
		"xCam_SelectC_14",
		"xCam_SelectC_6",
		"xCam_Input_1",
		"xCam_Input_8",
		"xCam_Input_2",
		"xCam_Info_19",
		"xCam_Input_4",
		"xCam_Input_3",
		"xCam_Info_490",
		"xCam_btn_BG_57",
		"xCam_btn_BG_58",
		"xCam_btn_21",
		"xCam_btn_22",
		"xCam_ovl_2",
		"xCam_Overlay3",
		"xCam_Measure_1",
		"xCam_Active_1",
		"xCam_Active_2",
		"xCam_Active_3",
		"xCam_Active_4",
		"xCam_Active_5",
		"xCam_Active_6"
	};
	class xCam_Map: SIL_Map
	{
		idc=7000;
		moving=1;
		colorBackground[]={1,1,1,1};
		colorText[]={1,1,1,0};
		x="0.506 * safezoneW + safezoneX";
		y="0.560 * safezoneH + safezoneY";
		w="0.488 * safezoneW";
		h="0.410 * safezoneH";
		onMouseMoving="[_this select 0, _this select 1, _this select 2,1] spawn xCam_fMouseCtrl";
		onMouseZChanged="[_this select 0,_this select 1] execVM ""\xCam\xCam\data\xCam_Wheel_Map.sqf""";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
	};
	class xCam_Mapc_1: SIL_RscText
	{
		idc=7001;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.501 * SafeZoneW + SafeZoneX)";
		y="(0.502 * SafeZoneH + SafeZoneY)";
		w="(0.500 * SafeZoneW)";
		h="(0.470 * SafeZoneH)";
	};
	class xCam_Mapc_2: SIL_RscText
	{
		idc=7002;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.501 * SafeZoneW + SafeZoneX)";
		y="(0.501 * SafeZoneH + SafeZoneY)";
		w="(0.500 * SafeZoneW)";
		h="(0.471 * SafeZoneH)";
	};
	class xCam_Mapc_3: SIL_RscText
	{
		idc=7003;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text=" X-Cam Map";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.506 * SafeZoneW + SafeZoneX)";
		y="(0.508 * SafeZoneH + SafeZoneY)";
		w="(0.489 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Mapc_4: SIL_buttons6
	{
		idc=7004;
		x="(0.506 * SafeZoneW + SafeZoneX)";
		y="(0.533 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Unlocked";
		onMouseEnter="[1,1901,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1901,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[] spawn xCam_fPressMap";
	};
	class xCam_Mapc_5: SIL_RscText
	{
		idc=7005;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.506 * SafeZoneW + SafeZoneX)";
		y="(0.519 * SafeZoneH + SafeZoneY)";
		w="(0.489 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Mapc_6: SIL_RscCombo
	{
		idc=7006;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.635 * SafeZoneW + SafeZoneX)";
		y="(0.534 * SafeZoneH + SafeZoneY)";
		w="(0.142 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onLBSelChanged="[7006] spawn xCam_fSwitchCombo";
	};
	class xCam_Mapc_7: SIL_buttons2
	{
		idc=7007;
		x="(0.506 * SafeZoneW + SafeZoneX)";
		y="(0.508 * SafeZoneH + SafeZoneY)";
		w="(0.488 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,4] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,4] spawn xCam_fButtonMove";
	};
	class xCam_Mapc_8: SIL_RscText
	{
		idc=7008;
		style=2;
		sizeEx="SafeZoneH * 0.018";
		text="MapClickAction";
		colorText[]={1,1,1,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.567 * SafeZoneW + SafeZoneX)";
		y="(0.534 * SafeZoneH + SafeZoneY)";
		w="(0.068 * SafeZoneW)";
		h="(0.0205 * SafeZoneH)";
	};
	class xCam_Mapc_9: SIL_RscCombo
	{
		idc=7009;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.852 * SafeZoneW + SafeZoneX)";
		y="(0.534 * SafeZoneH + SafeZoneY)";
		w="(0.142 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onLBSelChanged="[7009] spawn xCam_fSwitchCombo";
	};
	class xCam_Mapc_10: SIL_RscText
	{
		idc=7010;
		style=2;
		sizeEx="SafeZoneH * 0.018";
		text="MapClickValue";
		colorText[]={1,1,1,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.787 * SafeZoneW + SafeZoneX)";
		y="(0.534 * SafeZoneH + SafeZoneY)";
		w="(0.065 * SafeZoneW)";
		h="(0.0205 * SafeZoneH)";
	};
	class xCam_Overlay3: SIL_RscText
	{
		idc=1049;
		sizeEx="SafeZoneH * 0.024";
		x="(-0.1 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(1.2 * SafeZoneW)";
		h="(1 * SafeZoneH)";
		text="X-CAM 2026 [Arma 3 2.22]";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,1};
	};
	class xCam_Overlay1: SIL_RscText
	{
		idc=1050;
		sizeEx="SafeZoneH * 0.024";
		x="(-0.1 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(1.2 * SafeZoneW)";
		h="(1 * SafeZoneH)";
		text="Please wait ...";
		colorText[]={1,1,1,1};
		colorBackground[]={0,0,0,1};
	};
	class xCam_Overlay2: SIL_RscText
	{
		idc=1051;
		style=2;
		sizeEx="SafeZoneH * 0.034";
		x="(-0.1 * SafeZoneW + SafeZoneX)";
		y="(0.03 * SafeZoneH + SafeZoneY)";
		w="(1.2 * SafeZoneW)";
		h="(1 * SafeZoneH)";
		text="              working ...";
		colorText[]={1,1,1,1};
		colorBackground[]={0,0,0,0};
		onKeyDown="if((_this select 1) == 57) then {xCam_File_Load = false}";
	};
	class xCam_Disabled: SIL_RscText
	{
		idc=2750;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,0};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(0.202 * SafeZoneW)";
		h="(1 * SafeZoneH)";
	};
	class xCam_Info_1: SIL_RscText
	{
		idc=1001;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(-0.002 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(0.163 * SafeZoneW)";
		h="(1 * SafeZoneH)";
	};
	class xCam_Info_2: SIL_RscText
	{
		idc=1002;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.01 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.04 * SafeZoneH)";
	};
	class xCam_Input_1: SIL_RscText
	{
		idc=1500;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.35 * SafeZoneW + SafeZoneX)";
		y="(0.37 * SafeZoneH + SafeZoneY)";
		w="(0.3 * SafeZoneW)";
		h="(0.065 * SafeZoneH)";
	};
	class xCam_Input_8: SIL_RscText
	{
		idc=1499;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.35 * SafeZoneW + SafeZoneX)";
		y="(0.37 * SafeZoneH + SafeZoneY)";
		w="(0.301 * SafeZoneW)";
		h="(0.066 * SafeZoneH)";
	};
	class xCam_Input_2: SIL_RscText
	{
		idc=1501;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.355 * SafeZoneW + SafeZoneX)";
		y="(0.377 * SafeZoneH + SafeZoneY)";
		w="(0.290 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_21: SIL_buttons6
	{
		idc=1502;
		x="(0.573 * SafeZoneW + SafeZoneX)";
		y="(0.406 * SafeZoneH + SafeZoneY)";
		w="(0.03 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Ok";
		onMouseEnter="[1,1856,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1856,1] spawn xCam_fChangeBG";
		action="xCam_Button_Action = 2";
	};
	class xCam_btn_22: SIL_buttons6
	{
		idc=1503;
		x="(0.608 * SafeZoneW + SafeZoneX)";
		y="(0.406 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Cancel";
		onMouseEnter="[1,1857,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1857,1] spawn xCam_fChangeBG";
		action="xCam_Button_Action = 1";
	};
	class xCam_Input_3: SIL_EdtText
	{
		idc=1504;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.355 * SafeZoneW + SafeZoneX)";
		y="(0.406 * SafeZoneH + SafeZoneY)";
		w="(0.212 * SafeZoneW)";
		h="(0.023 * SafeZoneH)";
		onMouseButtonDown="[]execVM ""\xCam\xCam\data\xCam_Input_Action.sqf""";
		onKeyDown="if((_this select 1) == 28) then {xCam_Button_Action = 2}";
	};
	class xCam_Info_19: SIL_RscText
	{
		idc=1505;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.355 * SafeZoneW + SafeZoneX)";
		y="(0.388 * SafeZoneH + SafeZoneY)";
		w="(0.290 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Input_4: SIL_RscText
	{
		idc=1506;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.355 * SafeZoneW + SafeZoneX)";
		y="(0.406 * SafeZoneH + SafeZoneY)";
		w="(0.212 * SafeZoneW)";
		h="(0.023 * SafeZoneH)";
	};
	class xCam_Info_490: SIL_RscText
	{
		idc=2027;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0};
		x="(0.352 * SafeZoneW + SafeZoneX)";
		y="(0.377 * SafeZoneH + SafeZoneY)";
		w="(0.290 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_ovl_2: SIL_buttons2
	{
		idc=2030;
		x="(0.355 * SafeZoneW + SafeZoneX)";
		y="(0.377 * SafeZoneH + SafeZoneY)";
		w="(0.290 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,2] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,2] spawn xCam_fButtonMove";
	};
	class xCam_Input_5: SIL_RscText
	{
		idc=1507;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.345 * SafeZoneW + SafeZoneX)";
		y="(0.27 * SafeZoneH + SafeZoneY)";
		w="(0.109 * SafeZoneW)";
		h="(0.585 * SafeZoneH)";
	};
	class xCam_Input_9: SIL_RscText
	{
		idc=1498;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.345 * SafeZoneW + SafeZoneX)";
		y="(0.27 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.586 * SafeZoneH)";
	};
	class xCam_Input_6: SIL_RscText
	{
		idc=1508;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.277 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_27: SIL_buttons6
	{
		idc=1509;
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.825 * SafeZoneH + SafeZoneY)";
		w="(0.0482 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Set";
		onMouseEnter="[1,1858,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1858,1] spawn xCam_fChangeBG";
		action="xCam_Button_Action = 2";
	};
	class xCam_btn_28: SIL_buttons6
	{
		idc=1510;
		x="(0.403 * SafeZoneW + SafeZoneX)";
		y="(0.825 * SafeZoneH + SafeZoneY)";
		w="(0.047 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Close";
		onMouseEnter="[1,1859,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1859,1] spawn xCam_fChangeBG";
		action="xCam_Button_Action = 1";
	};
	class xCam_Input_7: SIL_RscListBoxG
	{
		idc=1511;
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.515 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onMouseButtonDblClick="[] execVM ""\xCam\xCam\data\xCam_Add_Content.sqf""";
		onLBSelChanged="[1511] call xCam_fListColor;[1511] spawn xCam_fChangeLB";
	};
	class xCam_Info_20: SIL_RscText
	{
		idc=1512;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.288 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Info_491: SIL_RscText
	{
		idc=2028;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.515 * SafeZoneH)";
	};
	class xCam_ovl_1: SIL_buttons2
	{
		idc=2029;
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.277 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1] spawn xCam_fButtonMove";
	};
	class xCam_Active_1: SIL_ActiveText
	{
		idc=1530;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Export the selected project only";
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.130 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		onMouseButtonDown="[0] spawn xCam_fButtonActive";
	};
	class xCam_Active_2: SIL_ActiveText
	{
		idc=1531;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Export all loaded projects";
		x="(0.480 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.130 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		onMouseButtonDown="[1] spawn xCam_fButtonActive";
	};
	class xCam_Active_3: SIL_ActiveText
	{
		idc=1532;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Search within the whole library";
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.130 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		onMouseButtonDown="[2] spawn xCam_fButtonActive";
	};
	class xCam_Active_4: SIL_ActiveText
	{
		idc=1533;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Search within the X-Cam library";
		x="(0.480 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.130 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		onMouseButtonDown="[3] spawn xCam_fButtonActive";
	};
	class xCam_Active_5: SIL_ActiveText
	{
		idc=1534;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Save into current selected project";
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.130 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		onMouseButtonDown="[4] spawn xCam_fButtonActive";
	};
	class xCam_Active_6: SIL_ActiveText
	{
		idc=1535;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Save into original project";
		x="(0.480 * SafeZoneW + SafeZoneX)";
		y="(0.305 * SafeZoneH + SafeZoneY)";
		w="(0.130 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		onMouseButtonDown="[5] spawn xCam_fButtonActive";
	};
	class xCam_SelectC_1: SIL_RscText
	{
		idc=5100;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.345 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.310 * SafeZoneW)";
		h="(0.870 * SafeZoneH)";
	};
	class xCam_SelectC_2: SIL_RscText
	{
		idc=5101;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.345 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.311 * SafeZoneW)";
		h="(0.871 * SafeZoneH)";
	};
	class xCam_SelectC_3: SIL_RscText
	{
		idc=5102;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_SelectC_4: SIL_buttons6
	{
		idc=5103;
		x="(0.351 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.092 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Select all classes";
		onMouseEnter="[1,5109,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5109,2] spawn xCam_fChangeBG";
		action="[0] spawn xCam_fPressClass";
	};
	class xCam_SelectC_5: SIL_buttons6
	{
		idc=5104;
		x="(0.446 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.094 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Select XCam classes";
		onMouseEnter="[1,5110,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5110,2] spawn xCam_fChangeBG";
		action="[1] spawn xCam_fPressClass";
	};
	class xCam_SelectC_6: SIL_RscListBoxG
	{
		idc=5105;
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.800 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onMouseButtonDblClick="[3] spawn xCam_fPressClass";
		onLBSelChanged="[5105] call xCam_fListColor;[5105] spawn xCam_fChangeLB";
	};
	class xCam_SelectC_7: SIL_RscText
	{
		idc=5106;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_SelectC_8: SIL_RscText
	{
		idc=5107;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.800 * SafeZoneH)";
	};
	class xCam_SelectC_9: SIL_buttons2
	{
		idc=5108;
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
	};
	class xCam_SelectC_10: SIL_RscText
	{
		idc=5109;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.351 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.092 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_SelectC_11: SIL_RscText
	{
		idc=5110;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.446 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.094 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_SelectC_12: SIL_buttons6
	{
		idc=5111;
		x="(0.600 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Start";
		onMouseEnter="[1,5112,1] spawn xCam_fChangeBG";
		onMouseExit="[0,5112,1] spawn xCam_fChangeBG";
		action="[2] spawn xCam_fPressClass";
	};
	class xCam_SelectC_13: SIL_RscText
	{
		idc=5112;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.600 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_SelectC_14: SIL_buttons6
	{
		idc=5113;
		x="(0.543 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.053 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Cancel";
		onMouseEnter="[1,5114,1] spawn xCam_fChangeBG";
		onMouseExit="[0,5114,1] spawn xCam_fChangeBG";
		action="[4] spawn xCam_fPressClass";
	};
	class xCam_SelectC_15: SIL_RscText
	{
		idc=5114;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.543 * SafeZoneW + SafeZoneX)";
		y="(0.912 * SafeZoneH + SafeZoneY)";
		w="(0.053 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_Load_1: SIL_RscText
	{
		idc=3500;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.225 * SafeZoneW + SafeZoneX)";
		y="(0.05 * SafeZoneH + SafeZoneY)";
		w="(0.120 * SafeZoneW)";
		h="(0.890 * SafeZoneH)";
	};
	class xCam_Load_2: SIL_RscText
	{
		idc=3501;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.225 * SafeZoneW + SafeZoneX)";
		y="(0.05 * SafeZoneH + SafeZoneY)";
		w="(0.121 * SafeZoneW)";
		h="(0.891 * SafeZoneH)";
	};
	class xCam_Load_3: SIL_RscText
	{
		idc=3502;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Color sets";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.057 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Load_4: SIL_buttons6
	{
		idc=3503;
		x="(0.231 * SafeZoneW + SafeZoneX)";
		y="(0.910 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Close";
		onMouseEnter="[1,1894,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1894,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,0] spawn xCam_fPressLoad";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
	};
	class xCam_Load_5: SIL_RscListBoxG
	{
		idc=3505;
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.085 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.820 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[3505] call xCam_fListColor;[] spawn xCam_fLoadContent";
		onMouseButtonDblClick="[3505] execVM ""\xCam\xCam\data\xCam_List_Ctrl.sqf""";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
	};
	class xCam_Load_6: SIL_RscText
	{
		idc=3506;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.068 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Load_7: SIL_RscText
	{
		idc=3507;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.085 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.820 * SafeZoneH)";
	};
	class xCam_Load_8: SIL_buttons2
	{
		idc=3508;
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.057 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,3] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,3] spawn xCam_fButtonMove";
	};
	class xCam_Load_9: SIL_buttons2
	{
		idc=3509;
		x="(0.346 * SafeZoneW + SafeZoneX)";
		y="(0.455 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="[1,3509] spawn xCam_fChangeSize";
		onMouseExit="[0,3509] spawn xCam_fChangeSize";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1,0] spawn xCam_fButtonSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1,0] spawn xCam_fButtonSize";
	};
	class xCam_Load_11: SIL_RscText
	{
		idc=3550;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.225 * SafeZoneW + SafeZoneX)";
		y="(0.05 * SafeZoneH + SafeZoneY)";
		w="(0.122 * SafeZoneW)";
		h="(0.890 * SafeZoneH)";
	};
	class xCam_Load_12: SIL_RscText
	{
		idc=3551;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.225 * SafeZoneW + SafeZoneX)";
		y="(0.05 * SafeZoneH + SafeZoneY)";
		w="(0.122 * SafeZoneW)";
		h="(0.891 * SafeZoneH)";
	};
	class xCam_Load_13: SIL_RscText
	{
		idc=3552;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Button definitions";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.057 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Load_14: SIL_buttons6
	{
		idc=3553;
		x="(0.231 * SafeZoneW + SafeZoneX)";
		y="(0.910 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Close";
		onMouseEnter="[1,1895,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1895,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1] spawn xCam_fPressLoad";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
	};
	class xCam_Load_15: SIL_RscListBoxG
	{
		idc=3555;
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.085 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.820 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[3555] call xCam_fListColor;[] spawn xCam_fLoadContent";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
	};
	class xCam_Load_16: SIL_RscText
	{
		idc=3556;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.068 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Load_17: SIL_RscText
	{
		idc=3557;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.085 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.820 * SafeZoneH)";
	};
	class xCam_Load_18: SIL_buttons2
	{
		idc=3558;
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.057 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,4] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,4] spawn xCam_fButtonMove";
	};
	class xCam_Load_19: SIL_buttons2
	{
		idc=3559;
		x=0;
		y=0;
		w=0;
		h=0;
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
	};
	class xCam_Info_21: SIL_RscText
	{
		idc=1513;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.822 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.150 * SafeZoneH)";
	};
	class xCam_Info_481: SIL_RscText
	{
		idc=2018;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.822 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.150 * SafeZoneH)";
	};
	class xCam_List_4: SIL_RscListBoxG
	{
		idc=1514;
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.822 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.150 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_SIndex.sqf""";
	};
	class xCam_btn_38: SIL_buttons7
	{
		idc=1515;
		x="(0.435 * SafeZoneW + SafeZoneX)";
		y="(0.822 * SafeZoneH + SafeZoneY)";
		w="(0.01 * SafeZoneW)";
		h="(0.075 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="+";
		onMouseEnter="[1,1860,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1860,2] spawn xCam_fChangeBG";
		action="[1] spawn xCam_fChangeStatus";
	};
	class xCam_btn_39: SIL_buttons7
	{
		idc=1516;
		x="(0.435 * SafeZoneW + SafeZoneX)";
		y="(0.899 * SafeZoneH + SafeZoneY)";
		w="(0.01 * SafeZoneW)";
		h="(0.075 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="-";
		onMouseEnter="[1,1861,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1861,2] spawn xCam_fChangeBG";
		action="[0] spawn xCam_fChangeStatus";
	};
	class xCam_Info_22: SIL_RscText
	{
		idc=1517;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.622 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.200 * SafeZoneH)";
	};
	class xCam_List_5: SIL_RscListBoxG
	{
		idc=1518;
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.622 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.200 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorSelect[]={0,1,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_TIndex.sqf""";
	};
	class xCam_Info_482: SIL_RscText
	{
		idc=2019;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.622 * SafeZoneH + SafeZoneY)";
		w="(0.100 * SafeZoneW)";
		h="(0.200 * SafeZoneH)";
	};
	class xCam_Info_4: SIL_RscText
	{
		idc=1003;
		style=0;
		sizeEx="SafeZoneH * 0.031";
		text="X-CAM";
		colorText[]={0,0,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.008 * SafeZoneW + SafeZoneX)";
		y="(0.008 * SafeZoneH + SafeZoneY)";
		w="(0.246 * SafeZoneW)";
		h="(0.04 * SafeZoneH)";
	};
	class xCam_cross_1: SIL_RscText
	{
		idc=1200;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(0.161 * SafeZoneW + SafeZoneX)";
		y="(0.5 * SafeZoneH + SafeZoneY)";
		w="(0.839 * SafeZoneW)";
		h="(0.0005 * SafeZoneH)";
	};
	class xCam_cross_2: SIL_RscText
	{
		idc=1201;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(0.5 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(0.0005 * SafeZoneW)";
		h="(1 * SafeZoneH)";
	};
	class xCam_cross_3: SIL_RscText
	{
		idc=1202;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0 * SafeZoneW)";
		h="(0 * SafeZoneH)";
	};
	class xCam_cross_4: SIL_RscText
	{
		idc=1203;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0 * SafeZoneW)";
		h="(0 * SafeZoneH)";
	};
	class xCam_cross_5: SIL_RscText
	{
		idc=1204;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0 * SafeZoneW)";
		h="(0 * SafeZoneH)";
	};
	class xCam_cross_6: SIL_RscText
	{
		idc=1205;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0 * SafeZoneW)";
		h="(0 * SafeZoneH)";
	};
	class xCam_cross_7: SIL_RscText
	{
		idc=1206;
		style=2;
		sizeEx="SafeZoneH * 0.032";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0,0,0,0.2};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0 * SafeZoneW)";
		h="(0 * SafeZoneH)";
	};
	class xCam_Info_400: SIL_RscText
	{
		idc=11;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.008 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_401: SIL_RscText
	{
		idc=12;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.038 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_402: SIL_RscText
	{
		idc=13;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.068 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_403: SIL_RscText
	{
		idc=14;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.098 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_404: SIL_RscText
	{
		idc=15;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.128 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_405: SIL_RscText
	{
		idc=16;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.158 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_406: SIL_RscText
	{
		idc=17;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.188 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_407: SIL_RscText
	{
		idc=18;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.218 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_408: SIL_RscText
	{
		idc=19;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.248 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_409: SIL_RscText
	{
		idc=20;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.278 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_410: SIL_RscText
	{
		idc=21;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.308 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Info_411: SIL_RscText
	{
		idc=22;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0.69999999};
		x="(0.790 * SafeZoneW + SafeZoneX)";
		y="(0.008 * SafeZoneH + SafeZoneY)";
		w="(0.200 * SafeZoneW)";
		h="(0.33 * SafeZoneH)";
	};
	class xCam_Info_413: SIL_RscText
	{
		idc=24;
		sizeEx="SafeZoneH * 0.018";
		text="  MTime:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.415 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_414: SIL_buttons4
	{
		idc=25;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.455 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.043 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1886,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1886,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,6] spawn xCam_fPressStatus";
	};
	class xCam_Info_415: SIL_RscText
	{
		idc=26;
		sizeEx="SafeZoneH * 0.018";
		text="DTime:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.505 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.025 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_416: SIL_buttons4
	{
		idc=27;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.535 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1887,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1887,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,7] spawn xCam_fPressStatus";
	};
	class xCam_Info_417: SIL_RscText
	{
		idc=28;
		sizeEx="SafeZoneH * 0.018";
		text="PosX:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.575 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.030 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_418: SIL_buttons4
	{
		idc=29;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.607 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.045 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1888,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1888,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2] spawn xCam_fPressStatus";
	};
	class xCam_Info_419: SIL_RscText
	{
		idc=30;
		sizeEx="SafeZoneH * 0.018";
		text="PosY:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.657 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.030 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_420: SIL_buttons4
	{
		idc=31;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.687 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.045 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1889,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1889,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3] spawn xCam_fPressStatus";
	};
	class xCam_Info_421: SIL_RscText
	{
		idc=32;
		sizeEx="SafeZoneH * 0.018";
		text="ASL:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.730 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.030 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_422: SIL_buttons4
	{
		idc=33;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.760 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1890,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1890,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,4] spawn xCam_fPressStatus";
	};
	class xCam_Info_423: SIL_RscText
	{
		idc=34;
		sizeEx="SafeZoneH * 0.018";
		text="DAC:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.815 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.030 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_424: SIL_buttons4
	{
		idc=35;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.845 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.155 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1891,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1891,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,5] spawn xCam_fPressStatus";
	};
	class xCam_Info_425: SIL_RscText
	{
		idc=36;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.972 * SafeZoneH + SafeZoneY)";
		w="(0.842 * SafeZoneW)";
		h="(0.028 * SafeZoneH)";
	};
	class xCam_Info_493: SIL_RscText
	{
		idc=106;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.161 * SafeZoneW + SafeZoneX)";
		y="(1.944 * SafeZoneH + SafeZoneY)";
		w="(0.842 * SafeZoneW)";
		h="(0.028 * SafeZoneH)";
	};
	class xCam_Info_480: SIL_RscText
	{
		idc=2017;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,0};
		colorBackground[]={0,0,0,0.80000001};
		x="(0.161 * SafeZoneW + SafeZoneX)";
		y="(0.971 * SafeZoneH + SafeZoneY)";
		w="(0.842 * SafeZoneW)";
		h="(0.002 * SafeZoneH)";
	};
	class xCam_Info_426: SIL_RscText
	{
		idc=37;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Distance to player:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.165 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.080 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_427: SIL_buttons4
	{
		idc=38;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.245 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.040 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1892,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1892,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,0] spawn xCam_fPressStatus";
	};
	class xCam_Info_428: SIL_RscText
	{
		idc=39;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Knownsabout player:";
		colorText[]={1,1,1,1};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0};
		x="(0.290 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.080 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_429: SIL_buttons4
	{
		idc=40;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.375 * SafeZoneW + SafeZoneX)";
		y="(0.974 * SafeZoneH + SafeZoneY)";
		w="(0.040 * SafeZoneW)";
		h="(0.021 * SafeZoneH)";
		onMouseEnter="[1,1893,3] spawn xCam_fChangeBG";
		onMouseExit="[0,1893,3] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1] spawn xCam_fPressStatus";
	};
	class xCam_Info_430: SIL_RscText
	{
		idc=41;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.9745 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(0.0275 * SafeZoneW)";
		h="(0.500 * SafeZoneH)";
	};
	class xCam_Info_431: SIL_buttons6
	{
		idc=42;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="GR";
		colorText[]={0,0,0,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.010 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1850,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1850,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,0] spawn xCam_fPressVisuals";
	};
	class xCam_Info_484: SIL_RscText
	{
		idc=2021;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.026 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.072 * SafeZoneH)";
	};
	class xCam_Lbtn_1: SIL_buttons7
	{
		idc=43;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.026 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1862,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1862,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,43,0] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_2: SIL_buttons7
	{
		idc=44;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.040 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1863,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1863,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,44,0] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_3: SIL_buttons7
	{
		idc=45;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.054 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1864,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1864,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,45,0] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_4: SIL_buttons7
	{
		idc=46;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.068 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1865,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1865,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,46,0] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_5: SIL_buttons7
	{
		idc=47;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.082 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1866,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1866,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,47,0] spawn xCam_fPressVisuals";
	};
	class xCam_Info_432: SIL_buttons6
	{
		idc=48;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="WP";
		colorText[]={0,0,0,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.104 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1851,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1851,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1] spawn xCam_fPressVisuals";
	};
	class xCam_Info_485: SIL_RscText
	{
		idc=2022;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.120 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0576 * SafeZoneH)";
	};
	class xCam_Lbtn_6: SIL_buttons7
	{
		idc=49;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.120 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1867,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1867,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,49,1] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_7: SIL_buttons7
	{
		idc=50;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.134 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1868,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1868,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,50,1] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_8: SIL_buttons7
	{
		idc=51;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.148 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1869,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1869,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,51,1] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_9: SIL_buttons7
	{
		idc=52;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.162 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1870,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1870,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,52,1] spawn xCam_fPressVisuals";
	};
	class xCam_Info_433: SIL_buttons6
	{
		idc=53;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="TG";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.182 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1852,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1852,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2] spawn xCam_fPressVisuals";
	};
	class xCam_Info_486: SIL_RscText
	{
		idc=2023;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.198 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0576 * SafeZoneH)";
	};
	class xCam_Lbtn_10: SIL_buttons7
	{
		idc=54;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.198 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1871,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1871,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,54,2] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_11: SIL_buttons7
	{
		idc=55;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.212 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1872,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1872,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,55,2] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_12: SIL_buttons7
	{
		idc=56;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.226 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1873,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1873,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,56,2] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_13: SIL_buttons7
	{
		idc=57;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.240 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1874,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1874,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,57,2] spawn xCam_fPressVisuals";
	};
	class xCam_Info_434: SIL_buttons6
	{
		idc=58;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="OG";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.260 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1853,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1853,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3] spawn xCam_fPressVisuals";
	};
	class xCam_Info_487: SIL_RscText
	{
		idc=2024;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.276 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0576 * SafeZoneH)";
	};
	class xCam_Lbtn_14: SIL_buttons7
	{
		idc=59;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.276 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1875,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1875,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,59,3] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_15: SIL_buttons7
	{
		idc=60;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.290 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1876,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1876,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,60,3] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_16: SIL_buttons7
	{
		idc=61;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.304 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1877,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1877,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,61,3] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_17: SIL_buttons7
	{
		idc=62;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.318 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1878,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1878,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,62,3] spawn xCam_fPressVisuals";
	};
	class xCam_Info_435: SIL_buttons6
	{
		idc=63;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="OB";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.337 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1854,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1854,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,4] spawn xCam_fPressVisuals";
	};
	class xCam_Info_488: SIL_RscText
	{
		idc=2025;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.354 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0576 * SafeZoneH)";
	};
	class xCam_Lbtn_18: SIL_buttons7
	{
		idc=64;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.354 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1879,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1879,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,64,4] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_19: SIL_buttons7
	{
		idc=65;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.368 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1880,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1880,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,65,4] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_20: SIL_buttons7
	{
		idc=66;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.382 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1881,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1881,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,66,4] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_21: SIL_buttons7
	{
		idc=67;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.394 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		onMouseEnter="[1,1882,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1882,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,67,4] spawn xCam_fPressVisuals";
	};
	class xCam_Info_444: SIL_buttons6
	{
		idc=88;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="CD";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.415 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1855,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1855,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,5] spawn xCam_fPressVisuals";
	};
	class xCam_Info_489: SIL_RscText
	{
		idc=2026;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.432 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0432 * SafeZoneH)";
	};
	class xCam_Lbtn_34: SIL_buttons7
	{
		idc=89;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.432 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		tooltip="Enable / Disable automatic search for user-defined data";
		onMouseEnter="[1,1883,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1883,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,89,5] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_35: SIL_buttons7
	{
		idc=90;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.446 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		tooltip="Enable / Disable the measuring line";
		onMouseEnter="[1,1884,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1884,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,90,5] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_36: SIL_buttons7
	{
		idc=91;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.460 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0144 * SafeZoneH)";
		tooltip="Enable / Disable terrain visualisation";
		onMouseEnter="[1,1885,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1885,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,91,5] spawn xCam_fPressVisuals";
	};
	class xCam_Lbtn_37: SIL_buttons6
	{
		idc=92;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="H";
		colorText[]={0,0,0,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.482 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1811,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1811,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,92,6] spawn xCam_fPressVisuals";
	};
	class xCam_Info_436: SIL_RscText
	{
		idc=68;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,0};
		colorBackground[]={0,0,0,0.80000001};
		x="(0.9745 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(0.0006 * SafeZoneW)";
		h="(0.500 * SafeZoneH)";
	};
	class xCam_Info_600: SIL_vSlider
	{
		idc=600;
		text="";
		x="(0.982 * SafeZoneW + SafeZoneX)";
		y="(0.505 * SafeZoneH + SafeZoneY)";
		w="(0.015 * SafeZoneW)";
		h="(0.375 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),600] spawn xCam_fChangeSlider";
		onMouseZChanged="[(_this select 1),600,0] spawn xCam_fChangeSlider";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3] spawn xCam_fPressHeight";
	};
	class xCam_Info_601: SIL_buttons6
	{
		idc=601;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="AT";
		colorText[]={0,0,0,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.890 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1904,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1904,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,0] spawn xCam_fPressHeight";
	};
	class xCam_Info_602: SIL_buttons6
	{
		idc=602;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="10";
		colorText[]={0,0,0,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.910 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1905,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1905,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1] spawn xCam_fPressHeight";
	};
	class xCam_Info_603: SIL_buttons6
	{
		idc=603;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="OB";
		colorText[]={0,0,0,1};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.930 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
		onMouseEnter="[1,1906,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1906,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2] spawn xCam_fPressHeight";
	};
	class xCam_Info_604: SIL_RscText
	{
		idc=1904;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.890 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_Info_605: SIL_RscText
	{
		idc=1905;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.910 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_Info_606: SIL_RscText
	{
		idc=1906;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.930 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_Info_607: SIL_RscText
	{
		idc=1907;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.505 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.375 * SafeZoneH)";
	};
	class xCam_Info_437: SIL_RscText
	{
		idc=69;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,0};
		colorBackground[]={0,0,0,0.80000001};
		x="(0.9735 * SafeZoneW + SafeZoneX)";
		y="(0.500 * SafeZoneH + SafeZoneY)";
		w="(0.0265 * SafeZoneW)";
		h="(0.001 * SafeZoneH)";
	};
	class xCam_Info_438: SIL_RscText
	{
		idc=70;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.667 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.028 * SafeZoneH)";
	};
	class xCam_Info_412: SIL_StructuredText
	{
		idc=23;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={1,1,1,0.60000002};
		colorBackground[]={0.30000001,0.30000001,0.30000001,0.30000001};
		x="(0.667 * SafeZoneW + SafeZoneX)";
		y="(0.021 * SafeZoneH + SafeZoneY)";
		w="(0 * SafeZoneW)";
		h="(0 * SafeZoneH)";
	};
	class xCam_Info_439: SIL_RscText
	{
		idc=71;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="Detail";
		colorText[]={1,1,1,1};
		colorBackground[]={0.47,0.69999999,0.44999999,0};
		x="(0.668 * SafeZoneW + SafeZoneX)";
		y="(0.008 * SafeZoneH + SafeZoneY)";
		w="(0.136 * SafeZoneW)";
		h="(0.024 * SafeZoneH)";
	};
	class xCam_Lbtn_22: SIL_buttons5
	{
		idc=72;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="1";
		x="(0.698 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.008 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseButtonDown="[1] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_23: SIL_buttons5
	{
		idc=73;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="2";
		x="(0.705 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.008 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseButtonDown="[2] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_24: SIL_buttons5
	{
		idc=74;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="3";
		x="(0.712 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.008 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseButtonDown="[3] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_25: SIL_buttons5
	{
		idc=75;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="4";
		x="(0.719 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.008 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseButtonDown="[4] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_30: SIL_buttons5
	{
		idc=84;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="5";
		x="(0.726 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.008 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseButtonDown="[5] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_31: SIL_buttons5
	{
		idc=85;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="6";
		x="(0.733 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.008 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseButtonDown="[6] spawn xCam_fPressDetails";
	};
	class xCam_Info_483: SIL_RscText
	{
		idc=2020;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.698 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.043 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Lbtn_32: SIL_buttons6
	{
		idc=86;
		x="(0.883 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.0185 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.015";
		style=2;
		text="Color";
		onMouseEnter="[1,1812,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1812,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[12] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_33: SIL_buttons6
	{
		idc=87;
		x="(0.923 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.0185 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.015";
		style=2;
		text="Reset";
		onMouseEnter="[1,1813,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1813,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[11] spawn xCam_fPressDetails";
	};
	class xCam_Info_440: SIL_RscText
	{
		idc=76;
		sizeEx="SafeZoneH * 0.015";
		text="Scale XY";
		colorText[]={1,1,1,1};
		colorBackground[]={0.47,0.69999999,0.44999999,0};
		x="(0.746 * SafeZoneW + SafeZoneX)";
		y="(0.008 * SafeZoneH + SafeZoneY)";
		w="(0.045 * SafeZoneW)";
		h="(0.024 * SafeZoneH)";
	};
	class xCam_Lbtn_26: SIL_buttons7
	{
		idc=77;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="<";
		x="(0.792 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseEnter="[1,1846,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1846,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[7] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_27: SIL_buttons7
	{
		idc=78;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text=">";
		x="(0.803 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseEnter="[1,1847,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1847,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[8] spawn xCam_fPressDetails";
	};
	class xCam_Info_441: SIL_RscText
	{
		idc=79;
		sizeEx="SafeZoneH * 0.015";
		text="Scale Z";
		colorText[]={1,1,1,1};
		colorBackground[]={0.47,0.69999999,0.44999999,0};
		x="(0.812 * SafeZoneW + SafeZoneX)";
		y="(0.008 * SafeZoneH + SafeZoneY)";
		w="(0.045 * SafeZoneW)";
		h="(0.024 * SafeZoneH)";
	};
	class xCam_Lbtn_28: SIL_buttons7
	{
		idc=80;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text="<";
		x="(0.856 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseEnter="[1,1848,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1848,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[9] spawn xCam_fPressDetails";
	};
	class xCam_Lbtn_29: SIL_buttons7
	{
		idc=81;
		style=2;
		sizeEx="SafeZoneH * 0.015";
		text=">";
		x="(0.867 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		onMouseEnter="[1,1849,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1849,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[10] spawn xCam_fPressDetails";
	};
	class xCam_Info_442: SIL_RscText
	{
		idc=82;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,0};
		colorBackground[]={0,0,0,0.80000001};
		x="(0.967 * SafeZoneW + SafeZoneX)";
		y="(0.021 * SafeZoneH + SafeZoneY)";
		w="(0.0088 * SafeZoneW)";
		h="(0.001 * SafeZoneH)";
	};
	class xCam_Info_443: SIL_RscText
	{
		idc=83;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.80000001};
		x="(0.667 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.3005 * SafeZoneW)";
		h="(0.029 * SafeZoneH)";
	};
	class xCam_Info_445: SIL_RscText
	{
		idc=93;
		style=1;
		sizeEx="SafeZoneH * 0.016";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.646 * SafeZoneW + SafeZoneX)";
		y="(0.010 * SafeZoneH + SafeZoneY)";
		w="(0.021 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_446: SIL_RscText
	{
		idc=94;
		style=1;
		sizeEx="SafeZoneH * 0.016";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.646 * SafeZoneW + SafeZoneX)";
		y="(0.010 * SafeZoneH + SafeZoneY)";
		w="(0.021 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Lbtn_38: SIL_buttons6
	{
		idc=150;
		x="(0.813 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.066 * SafeZoneW)";
		h="(0.0185 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.015";
		style=2;
		text="Save";
		onMouseEnter="[1,1903,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1903,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[13] spawn xCam_fPressDetails";
	};
	class xCam_Info_447: SIL_RscText
	{
		idc=95;
		style=1;
		sizeEx="SafeZoneH * 0.016";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.814 * SafeZoneW + SafeZoneX)";
		y="(0.036 * SafeZoneH + SafeZoneY)";
		w="(0.118 * SafeZoneW)";
		h="(0.120 * SafeZoneH)";
	};
	class xCam_Info_448: SIL_RscText
	{
		idc=96;
		style=2;
		sizeEx="SafeZoneH * 0.016";
		text="Red";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={1,0,0,0};
		x="(0.818 * SafeZoneW + SafeZoneX)";
		y="(0.040 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_449: SIL_Slider
	{
		idc=97;
		text="";
		x="(0.852 * SafeZoneW + SafeZoneX)";
		y="(0.042 * SafeZoneH + SafeZoneY)";
		w="(0.076 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),97] spawn xCam_fChangeSlider";
		onMouseZChanged="[(_this select 1),97,0] spawn xCam_fChangeSlider";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
	};
	class xCam_Info_450: SIL_RscText
	{
		idc=98;
		style=2;
		sizeEx="SafeZoneH * 0.016";
		text="Green";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,1,0,0};
		x="(0.818 * SafeZoneW + SafeZoneX)";
		y="(0.070 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_451: SIL_Slider
	{
		idc=99;
		text="";
		x="(0.852 * SafeZoneW + SafeZoneX)";
		y="(0.072 * SafeZoneH + SafeZoneY)";
		w="(0.076 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),99] spawn xCam_fChangeSlider";
		onMouseZChanged="[(_this select 1),99,0] spawn xCam_fChangeSlider";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
	};
	class xCam_Info_452: SIL_RscText
	{
		idc=100;
		style=2;
		sizeEx="SafeZoneH * 0.016";
		text="Blue";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,1,0};
		x="(0.818 * SafeZoneW + SafeZoneX)";
		y="(0.100 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_453: SIL_Slider
	{
		idc=101;
		text="";
		font="RobotoCondensed";
		x="(0.852 * SafeZoneW + SafeZoneX)";
		y="(0.102 * SafeZoneH + SafeZoneY)";
		w="(0.076 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),101] spawn xCam_fChangeSlider";
		onMouseZChanged="[(_this select 1),101,0] spawn xCam_fChangeSlider";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
	};
	class xCam_Info_454: SIL_RscText
	{
		idc=102;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={1,1,1,1};
		x="(0.818 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.030 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_455: SIL_RscText
	{
		idc=103;
		style=2;
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.016";
		text="[0,0,0,1]";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.2};
		x="(0.852 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.076 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_456: SIL_RscText
	{
		idc=104;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0};
		x="(0.814 * SafeZoneW + SafeZoneX)";
		y="(0.036 * SafeZoneH + SafeZoneY)";
		w="(0.118 * SafeZoneW)";
		h="(0.120 * SafeZoneH)";
	};
	class xCam_Info_457: SIL_RscText
	{
		idc=105;
		style=2;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(0.814 * SafeZoneW + SafeZoneX)";
		y="(0.036 * SafeZoneH + SafeZoneY)";
		w="(0.118 * SafeZoneW)";
		h="(0.120 * SafeZoneH)";
	};
	class xCam_Info_500: SIL_RscText
	{
		idc=107;
		style=2;
		sizeEx="SafeZoneH * 0.016";
		text="x-rota";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,1,0};
		x="(0.818 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
		onMouseButtonDown="[14] spawn xCam_fPressDetails";
	};
	class xCam_Info_501: SIL_Slider
	{
		idc=108;
		text="";
		font="RobotoCondensed";
		x="(0.852 * SafeZoneW + SafeZoneX)";
		y="(0.132 * SafeZoneH + SafeZoneY)";
		w="(0.076 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),108] spawn xCam_fChangeSlider";
		onMouseZChanged="[(_this select 1),108,0] spawn xCam_fChangeSlider";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
	};
	class xCam_Info_3: SIL_RscText
	{
		idc=1004;
		style=0;
		sizeEx="SafeZoneH * 0.02";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.089 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_9: SIL_RscText
	{
		idc=1005;
		style=0;
		sizeEx="SafeZoneH * 0.02";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.374 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_10: SIL_RscText
	{
		idc=1006;
		style=0;
		sizeEx="SafeZoneH * 0.02";
		text="";
		colorText[]={1,1,1,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.659 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_468: SIL_RscText
	{
		idc=1015;
		style=0;
		sizeEx="SafeZoneH * 0.02";
		text=" Groups:";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,0};
		x="(0.005 * SafeZoneW + SafeZoneX)";
		y="(0.089 * SafeZoneH + SafeZoneY)";
		w="(0.1464 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_469: SIL_RscText
	{
		idc=1016;
		style=0;
		sizeEx="SafeZoneH * 0.02";
		text=" Units:";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,0};
		x="(0.005 * SafeZoneW + SafeZoneX)";
		y="(0.374 * SafeZoneH + SafeZoneY)";
		w="(0.1464 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_470: SIL_RscText
	{
		idc=1017;
		style=0;
		sizeEx="SafeZoneH * 0.02";
		text=" Data:";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,0};
		x="(0.005 * SafeZoneW + SafeZoneX)";
		y="(0.659 * SafeZoneH + SafeZoneY)";
		w="(0.1464 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Info_11: SIL_RscText
	{
		idc=1007;
		style=0;
		sizeEx="SafeZoneH * 0.031";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.60000002};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.049 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.002 * SafeZoneH)";
	};
	class xCam_Info_12: SIL_RscText
	{
		idc=1008;
		style=0;
		sizeEx="SafeZoneH * 0.031";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.031 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Info_13: SIL_RscText
	{
		idc=1009;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0.5,0};
		colorBackground[]={0,0,0,0.80000001};
		x="(0.161 * SafeZoneW + SafeZoneX)";
		y="(0 * SafeZoneH + SafeZoneY)";
		w="(0.001 * SafeZoneW)";
		h="(0.972 * SafeZoneH)";
	};
	class xCam_Info_14: SIL_RscText
	{
		idc=1010;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.100 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Info_15: SIL_RscText
	{
		idc=1011;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.385 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Info_16: SIL_RscText
	{
		idc=1012;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.670 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Info_17: SIL_RscText
	{
		idc=1013;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.011 * SafeZoneW + SafeZoneX)";
		y="(0.060 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_Info_18: SIL_RscText
	{
		idc=1014;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,0.5,0,1};
		x="(0.164 * SafeZoneW + SafeZoneX)";
		y="(0.120 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_List_1: SIL_RscListBoxG
	{
		idc=2000;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_Group.sqf""";
		onMouseMoving="[_this select 0, _this select 1, _this select 2,1] execVM ""\xCam\xCam\data\xCam_Mouse_Ctrl.sqf""";
	};
	class xCam_List_2: SIL_RscListBoxG
	{
		idc=2001;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_Unit.sqf""";
		onMouseMoving="[_this select 0, _this select 1, _this select 2,1] execVM ""\xCam\xCam\data\xCam_Mouse_Ctrl.sqf""";
	};
	class xCam_Info_471: SIL_RscText
	{
		idc=2008;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Info_472: SIL_RscText
	{
		idc=2009;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_List_3: SIL_RscListBoxG
	{
		idc=2002;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.542 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onMouseMoving="[_this select 0, _this select 1, _this select 2,1] execVM ""\xCam\xCam\data\xCam_Mouse_Ctrl.sqf""";
	};
	class xCam_List_6: SIL_RscListBoxG
	{
		idc=2040;
		x="(0.008 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.140 * SafeZoneW)";
		h="(0.260 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[2040] call xCam_fListColor";
	};
	class xCam_Info_300: SIL_RscText
	{
		idc=2041;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.008 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.145 * SafeZoneW)";
		h="(0.260 * SafeZoneH)";
	};
	class xCam_Multi_1: SIL_StructuredText
	{
		idc=2003;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.0338 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.119 * SafeZoneW)";
		h="(0.260 * SafeZoneH)";
	};
	class xCam_Multi_2: SIL_StructuredText
	{
		idc=2004;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,1,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.008 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.0258 * SafeZoneW)";
		h="(0.260 * SafeZoneH)";
	};
	class xCam_Info_478: SIL_RscText
	{
		idc=2015;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.0075 * SafeZoneW + SafeZoneX)";
		y="(0.682 * SafeZoneH + SafeZoneY)";
		w="(0.146 * SafeZoneW)";
		h="(0.263 * SafeZoneH)";
	};
	class xCam_List_10: SIL_RscListBoxG
	{
		idc=2005;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[1,2005,2006,2007] spawn xCam_fLoadObjects;[2005] call xCam_fListColor";
	};
	class xCam_List_11: SIL_RscListBoxG
	{
		idc=2006;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_Unit.sqf"";[2006] call xCam_fListColor";
	};
	class xCam_List_12: SIL_RscListBoxG
	{
		idc=2007;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.280 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_UserVeh.sqf"";[2007] call xCam_fListColor";
	};
	class xCam_Info_473: SIL_RscText
	{
		idc=2010;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Info_474: SIL_RscText
	{
		idc=2011;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Info_475: SIL_RscText
	{
		idc=2012;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.280 * SafeZoneH)";
	};
	class xCam_btn_40: SIL_buttons7
	{
		idc=3050;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1838,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1838,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,3050] spawn xCam_fPressVeh";
	};
	class xCam_btn_41: SIL_buttons7
	{
		idc=3051;
		x="(0.044 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1839,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1839,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2,3051] spawn xCam_fPressVeh";
	};
	class xCam_btn_42: SIL_buttons7
	{
		idc=3052;
		x="(0.081 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1840,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1840,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3,3052] spawn xCam_fPressVeh";
	};
	class xCam_btn_43: SIL_buttons7
	{
		idc=3053;
		x="(0.118 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1841,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1841,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,4,3053] spawn xCam_fPressVeh";
	};
	class xCam_btn_44: SIL_buttons6
	{
		idc=3054;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Load";
		onMouseEnter="[1,1809,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1809,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3054] spawn xCam_fPressLoad";
	};
	class xCam_List_15: SIL_RscListBoxG
	{
		idc=2105;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[0,2105,2106,2107] spawn xCam_fLoadObjects;[2105] call xCam_fListColor";
	};
	class xCam_List_16: SIL_RscListBoxG
	{
		idc=2106;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_Unit.sqf"";[2106] call xCam_fListColor;[2106] spawn xCam_fChangeLB";
	};
	class xCam_List_17: SIL_RscListBoxG
	{
		idc=2107;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.280 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_UserObj.sqf"";[2107] call xCam_fListColor";
	};
	class xCam_Info_573: SIL_RscText
	{
		idc=2110;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Info_574: SIL_RscText
	{
		idc=2111;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Info_575: SIL_RscText
	{
		idc=2112;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.280 * SafeZoneH)";
	};
	class xCam_btn_60: SIL_buttons7
	{
		idc=3150;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1897,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1897,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,3150] spawn xCam_fPressObj";
	};
	class xCam_btn_61: SIL_buttons7
	{
		idc=3151;
		x="(0.044 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1898,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1898,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2,3151] spawn xCam_fPressObj";
	};
	class xCam_btn_62: SIL_buttons7
	{
		idc=3152;
		x="(0.081 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1899,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1899,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3,3152] spawn xCam_fPressObj";
	};
	class xCam_btn_63: SIL_buttons7
	{
		idc=3153;
		x="(0.118 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1900,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1900,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,4,3153] spawn xCam_fPressObj";
	};
	class xCam_btn_64: SIL_buttons6
	{
		idc=3154;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Load";
		onMouseEnter="[1,1896,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1896,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3154] spawn xCam_fPressLoad";
	};
	class xCam_List_13: SIL_RscListBoxG
	{
		idc=2050;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[0] spawn xCam_fLoadSysSet;[2050] call xCam_fListColor";
	};
	class xCam_List_14: SIL_RscListBoxG
	{
		idc=2051;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[] spawn xCam_fLoadSysVal;[2051] call xCam_fListColor";
		onKeyDown="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,1] spawn xCam_fKeyControl";
		onKeyUp="[_this select 0, _this select 1, _this select 2, _this select 3, _this select 4,2] spawn xCam_fKeyControl";
	};
	class xCam_Info_476: SIL_RscText
	{
		idc=2013;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.113 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Info_477: SIL_RscText
	{
		idc=2014;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.398 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.242 * SafeZoneH)";
	};
	class xCam_Multi_3: SIL_StructuredText
	{
		idc=2052;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.683 * SafeZoneH + SafeZoneY)";
		w="(0.188 * SafeZoneW)";
		h="(0.280 * SafeZoneH)";
	};
	class xCam_Info_479: SIL_RscText
	{
		idc=2016;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.0065 * SafeZoneW + SafeZoneX)";
		y="(0.682 * SafeZoneH + SafeZoneY)";
		w="(0.1895 * SafeZoneW)";
		h="(0.282 * SafeZoneH)";
	};
	class xCam_Info_458: SIL_RscText
	{
		idc=2053;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,0,0};
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.688 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_459: SIL_Slider
	{
		idc=2054;
		text="";
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.713 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),2054] spawn xCam_fChangeSetting";
		onMouseZChanged="[(_this select 1),2054,0] spawn xCam_fChangeSetting";
	};
	class xCam_Info_460: SIL_RscText
	{
		idc=2055;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,0,0};
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.738 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_461: SIL_Slider
	{
		idc=2056;
		text="";
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.763 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),2056] spawn xCam_fChangeSetting";
		onMouseZChanged="[(_this select 1),2056,0] spawn xCam_fChangeSetting";
	};
	class xCam_Info_462: SIL_RscText
	{
		idc=2057;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,0,0};
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.788 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_463: SIL_Slider
	{
		idc=2058;
		text="";
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.813 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),2058] spawn xCam_fChangeSetting";
		onMouseZChanged="[(_this select 1),2058,0] spawn xCam_fChangeSetting";
	};
	class xCam_Info_464: SIL_RscText
	{
		idc=2059;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,0,0};
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.838 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_465: SIL_Slider
	{
		idc=2060;
		text="";
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.863 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),2060] spawn xCam_fChangeSetting";
		onMouseZChanged="[(_this select 1),2060,0] spawn xCam_fChangeSetting";
	};
	class xCam_Info_466: SIL_RscText
	{
		idc=2061;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,0.80000001};
		colorBackground[]={0,0,0,0};
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.888 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_Info_467: SIL_Slider
	{
		idc=2062;
		text="";
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.913 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
		color[]={0,0,0,1};
		coloractive[]={1,1,1,1};
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0};
		onSliderPosChanged="[(_this select 1),2062] spawn xCam_fChangeSetting";
		onMouseZChanged="[(_this select 1),2062,0] spawn xCam_fChangeSetting";
	};
	class xCam_Info_492: SIL_RscText
	{
		idc=2063;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,0};
		colorBackground[]={0,0,0,0.2};
		x="(0.010 * SafeZoneW + SafeZoneX)";
		y="(0.938 * SafeZoneH + SafeZoneY)";
		w="(0.180 * SafeZoneW)";
		h="(0.018 * SafeZoneH)";
	};
	class xCam_btn_45: SIL_buttons7
	{
		idc=3055;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1842,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1842,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3055] spawn xCam_fPressSet";
	};
	class xCam_btn_46: SIL_buttons7
	{
		idc=3056;
		x="(0.044 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1843,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1843,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3056] spawn xCam_fPressSet";
	};
	class xCam_btn_47: SIL_buttons7
	{
		idc=3057;
		x="(0.081 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1844,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1844,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3057] spawn xCam_fPressSet";
	};
	class xCam_btn_48: SIL_buttons7
	{
		idc=3058;
		x="(0.118 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1845,2] spawn xCam_fChangeBG";
		onMouseExit="[0,1845,2] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3058] spawn xCam_fPressSet";
	};
	class xCam_btn_49: SIL_buttons6
	{
		idc=3059;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Load";
		onMouseEnter="[1,1810,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1810,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3059] spawn xCam_fPressLoad";
	};
	class xCam_btn_1: SIL_buttons6
	{
		idc=3000;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.046 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.0215";
		style=2;
		text="UNI";
		onMouseEnter="[1,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1800,1] call xCam_fChangeBG";
		onMouseExit="[1,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1800,1] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,3000] spawn xCam_fPressBtn";
	};
	class xCam_btn_2: SIL_buttons6
	{
		idc=3001;
		x="(0.057 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.046 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.0215";
		style=2;
		text="VEH";
		onMouseEnter="[2,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1801,1] call xCam_fChangeBG";
		onMouseExit="[2,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1801,1] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2,3001] spawn xCam_fPressBtn";
	};
	class xCam_btn_3: SIL_buttons6
	{
		idc=3002;
		x="(0.107 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.046 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.0215";
		style=2;
		text="OBJ";
		onMouseEnter="[3,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1802,1] call xCam_fChangeBG";
		onMouseExit="[3,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1802,1] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3,3002] spawn xCam_fPressBtn";
	};
	class xCam_btn_4: SIL_buttons6
	{
		idc=3003;
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.955 * SafeZoneH + SafeZoneY)";
		w="(0.071 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0205";
		style=2;
		text="Select";
		onMouseEnter="[1,1807,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1807,1] spawn xCam_fChangeBG";
		action="[1004] execVM ""\xCam\xCam\data\xCam_Press_Select.sqf""";
	};
	class xCam_btn_0: SIL_buttons6
	{
		idc=2999;
		x="(0.084 * SafeZoneW + SafeZoneX)";
		y="(0.955 * SafeZoneH + SafeZoneY)";
		w="(0.069 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0205";
		style=2;
		text="Map";
		onMouseEnter="[1,1902,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1902,1] spawn xCam_fChangeBG";
		action="[0,50,0,0,0,1] spawn xCam_fKeyControl";
	};
	class xCam_btn_50: SIL_buttons6
	{
		idc=3033;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.955 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
		font="PuristaBold";
		sizeEx="SafeZoneH * 0.0190";
		style=2;
		text="CAM";
		onMouseEnter="[1,1808,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1808,1] spawn xCam_fChangeBG";
		action="[] execVM ""\xCam\xCam\data\xCam_Press_Cam.sqf""";
	};
	class xCam_btn_5: SIL_buttons6
	{
		idc=3004;
		x="(0.157 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.0375 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		font="RobotoCondensed";
		sizeEx="SafeZoneH * 0.0215";
		style=2;
		text="SET";
		onMouseEnter="[4,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1803,1] call xCam_fChangeBG";
		onMouseExit="[4,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1803,1] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,4,3004] spawn xCam_fPressBtn";
	};
	class xCam_btn_6: SIL_buttons7
	{
		idc=3005;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.115 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="All";
		onMouseEnter="[5,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1814,2] call xCam_fChangeBG";
		onMouseExit="[5,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1814,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,5,3005] spawn xCam_fPressBtn";
	};
	class xCam_btn_7: SIL_buttons7
	{
		idc=3006;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.140 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="W";
		onMouseEnter="[6,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1815,2] call xCam_fChangeBG";
		onMouseExit="[6,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1815,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,6,3006] spawn xCam_fPressBtn";
	};
	class xCam_btn_8: SIL_buttons7
	{
		idc=3007;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.165 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="E";
		onMouseEnter="[7,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1816,2] call xCam_fChangeBG";
		onMouseExit="[7,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1816,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,7,3007] spawn xCam_fPressBtn";
	};
	class xCam_btn_9: SIL_buttons7
	{
		idc=3008;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.190 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="R";
		onMouseEnter="[8,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1817,2] call xCam_fChangeBG";
		onMouseExit="[8,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1817,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,8,3008] spawn xCam_fPressBtn";
	};
	class xCam_btn_10: SIL_buttons7
	{
		idc=3009;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.215 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="C";
		onMouseEnter="[9,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1818,2] call xCam_fChangeBG";
		onMouseExit="[9,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1818,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,9,3009] spawn xCam_fPressBtn";
	};
	class xCam_btn_11: SIL_buttons7
	{
		idc=3010;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.240 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="V";
		onMouseEnter="[10,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1819,2] call xCam_fChangeBG";
		onMouseExit="[10,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1819,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,10,3010] spawn xCam_fPressBtn";
	};
	class xCam_btn_12: SIL_buttons7
	{
		idc=3011;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.265 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="L";
		onMouseEnter="[11,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1820,2] call xCam_fChangeBG";
		onMouseExit="[11,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1820,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,11,3011] spawn xCam_fPressBtn";
	};
	class xCam_btn_23: SIL_buttons7
	{
		idc=3020;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.290 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseEnter="[12,1] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[1,1821,2] call xCam_fChangeBG";
		onMouseExit="[12,0] execVM ""\xCam\xCam\data\xCam_Change_Led.sqf"";[0,1821,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,12,3020] spawn xCam_fPressBtn";
	};
	class xCam_btn_24: SIL_buttons6
	{
		idc=3021;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.333 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Load";
		onMouseEnter="[1,1804,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1804,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3021] spawn xCam_fPressLoad";
	};
	class xCam_btn_13: SIL_buttons7
	{
		idc=3012;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.400 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1822,2] call xCam_fChangeBG";
		onMouseExit="[0,1822,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,14,3012] spawn xCam_fPressBtn";
	};
	class xCam_btn_14: SIL_buttons7
	{
		idc=3013;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.425 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1823,2] call xCam_fChangeBG";
		onMouseExit="[0,1823,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,15,3013] spawn xCam_fPressBtn";
	};
	class xCam_btn_15: SIL_buttons7
	{
		idc=3014;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.450 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1824,2] call xCam_fChangeBG";
		onMouseExit="[0,1824,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,16,3014] spawn xCam_fPressBtn";
	};
	class xCam_btn_16: SIL_buttons7
	{
		idc=3015;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.475 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1825,2] call xCam_fChangeBG";
		onMouseExit="[0,1825,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,17,3015] spawn xCam_fPressBtn";
	};
	class xCam_btn_17: SIL_buttons7
	{
		idc=3016;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.500 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1826,2] call xCam_fChangeBG";
		onMouseExit="[0,1826,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,18,3016] spawn xCam_fPressBtn";
	};
	class xCam_btn_18: SIL_buttons7
	{
		idc=3017;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.525 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1827,2] call xCam_fChangeBG";
		onMouseExit="[0,1827,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,19,3017] spawn xCam_fPressBtn";
	};
	class xCam_btn_19: SIL_buttons7
	{
		idc=3018;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.550 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1828,2] call xCam_fChangeBG";
		onMouseExit="[0,1828,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,20,3018] spawn xCam_fPressBtn";
	};
	class xCam_btn_25: SIL_buttons7
	{
		idc=3022;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.575 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1829,2] call xCam_fChangeBG";
		onMouseExit="[0,1829,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,21,3022] spawn xCam_fPressBtn";
	};
	class xCam_btn_26: SIL_buttons6
	{
		idc=3023;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.618 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Load";
		onMouseEnter="[1,1805,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1805,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3023] spawn xCam_fPressLoad";
	};
	class xCam_btn_29: SIL_buttons7
	{
		idc=3024;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.685 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1830,2] call xCam_fChangeBG";
		onMouseExit="[0,1830,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,22,3024] spawn xCam_fPressBtn";
	};
	class xCam_btn_30: SIL_buttons7
	{
		idc=3025;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.710 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1831,2] call xCam_fChangeBG";
		onMouseExit="[0,1831,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,23,3025] spawn xCam_fPressBtn";
	};
	class xCam_btn_31: SIL_buttons7
	{
		idc=3026;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.735 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1832,2] call xCam_fChangeBG";
		onMouseExit="[0,1832,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,24,3026] spawn xCam_fPressBtn";
	};
	class xCam_btn_32: SIL_buttons7
	{
		idc=3027;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.760 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1833,2] call xCam_fChangeBG";
		onMouseExit="[0,1833,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,25,3027] spawn xCam_fPressBtn";
	};
	class xCam_btn_33: SIL_buttons7
	{
		idc=3028;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.785 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1834,2] call xCam_fChangeBG";
		onMouseExit="[0,1834,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,26,3028] spawn xCam_fPressBtn";
	};
	class xCam_btn_34: SIL_buttons7
	{
		idc=3029;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.810 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1835,2] call xCam_fChangeBG";
		onMouseExit="[0,1835,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,27,3029] spawn xCam_fPressBtn";
	};
	class xCam_btn_35: SIL_buttons7
	{
		idc=3030;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.835 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1836,2] call xCam_fChangeBG";
		onMouseExit="[0,1836,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,28,3030] spawn xCam_fPressBtn";
	};
	class xCam_btn_36: SIL_buttons7
	{
		idc=3031;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.860 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="...";
		onMouseEnter="[1,1837,2] call xCam_fChangeBG";
		onMouseExit="[0,1837,2] call xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,29,3031] spawn xCam_fPressBtn";
	};
	class xCam_btn_37: SIL_buttons6
	{
		idc=3032;
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.920 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Load";
		onMouseEnter="[1,1806,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1806,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3032] spawn xCam_fPressLoad";
	};
	class xCam_btn_20: SIL_buttons3
	{
		idc=3019;
		x="(0.170 * SafeZoneW + SafeZoneX)";
		y="(0.092 * SafeZoneH + SafeZoneY)";
		w="(0.013 * SafeZoneW)";
		h="(0.015 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="+";
	};
	class xCam_Line_1: SIL_RscText
	{
		idc=5016;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0.0005 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_Line_2: SIL_RscText
	{
		idc=5017;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0.058 * SafeZoneW)";
		h="(0.001 * SafeZoneH)";
	};
	class xCam_Line_3: SIL_RscText
	{
		idc=5018;
		style=0;
		sizeEx="SafeZoneH * 0.015";
		text="";
		colorText[]={1,1,1,0.80000001};
		colorBackground[]={0.25,0.30000001,0.28,0.91000003};
		x="(-1 * SafeZoneW + SafeZoneX)";
		y="(-1 * SafeZoneH + SafeZoneY)";
		w="(0.05 * SafeZoneW)";
		h="(0.014 * SafeZoneH)";
	};
	class xCam_btn_BG_1: SIL_RscText
	{
		idc=1800;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.046 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_2: SIL_RscText
	{
		idc=1801;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.057 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.046 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_3: SIL_RscText
	{
		idc=1802;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.107 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.046 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_4: SIL_RscText
	{
		idc=1803;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.156 * SafeZoneW + SafeZoneX)";
		y="(0.055 * SafeZoneH + SafeZoneY)";
		w="(0.0375 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_5: SIL_RscText
	{
		idc=1804;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.333 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_6: SIL_RscText
	{
		idc=1805;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.618 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_7: SIL_RscText
	{
		idc=1806;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.920 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_8: SIL_RscText
	{
		idc=1807;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.955 * SafeZoneH + SafeZoneY)";
		w="(0.071 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_btn_BG_9: SIL_RscText
	{
		idc=1808;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.955 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_btn_BG_10: SIL_RscText
	{
		idc=1809;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_11: SIL_RscText
	{
		idc=1810;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_12: SIL_RscText
	{
		idc=1811;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.482 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_13: SIL_RscText
	{
		idc=1812;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.883 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.0185 * SafeZoneH)";
	};
	class xCam_btn_BG_14: SIL_RscText
	{
		idc=1813;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.923 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.0185 * SafeZoneH)";
	};
	class xCam_btn_BG_15: SIL_RscText
	{
		idc=1814;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.115 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_16: SIL_RscText
	{
		idc=1815;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.140 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_17: SIL_RscText
	{
		idc=1816;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.165 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_18: SIL_RscText
	{
		idc=1817;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.190 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_19: SIL_RscText
	{
		idc=1818;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.215 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_20: SIL_RscText
	{
		idc=1819;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.240 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_21: SIL_RscText
	{
		idc=1820;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.265 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_22: SIL_RscText
	{
		idc=1821;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.290 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_23: SIL_RscText
	{
		idc=1822;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.400 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_24: SIL_RscText
	{
		idc=1823;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.425 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_25: SIL_RscText
	{
		idc=1824;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.450 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_26: SIL_RscText
	{
		idc=1825;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.475 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_27: SIL_RscText
	{
		idc=1826;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.500 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_28: SIL_RscText
	{
		idc=1827;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.525 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_29: SIL_RscText
	{
		idc=1828;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.550 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_30: SIL_RscText
	{
		idc=1829;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.575 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_31: SIL_RscText
	{
		idc=1830;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.685 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_32: SIL_RscText
	{
		idc=1831;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.710 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_33: SIL_RscText
	{
		idc=1832;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.735 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_34: SIL_RscText
	{
		idc=1833;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.760 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_35: SIL_RscText
	{
		idc=1834;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.785 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_36: SIL_RscText
	{
		idc=1835;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.810 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_37: SIL_RscText
	{
		idc=1836;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.835 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_38: SIL_RscText
	{
		idc=1837;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.860 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_39: SIL_RscText
	{
		idc=1838;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_40: SIL_RscText
	{
		idc=1839;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.044 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_41: SIL_RscText
	{
		idc=1840;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.081 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_42: SIL_RscText
	{
		idc=1841;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.118 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_43: SIL_RscText
	{
		idc=1842;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_44: SIL_RscText
	{
		idc=1843;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.044 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_45: SIL_RscText
	{
		idc=1844;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.081 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_46: SIL_RscText
	{
		idc=1845;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.118 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_47: SIL_RscText
	{
		idc=1846;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.792 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_48: SIL_RscText
	{
		idc=1847;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.803 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_49: SIL_RscText
	{
		idc=1848;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.856 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_50: SIL_RscText
	{
		idc=1849;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.867 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.010 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_51: SIL_RscText
	{
		idc=1850;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.010 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_52: SIL_RscText
	{
		idc=1851;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.104 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_53: SIL_RscText
	{
		idc=1852;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.1825 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_54: SIL_RscText
	{
		idc=1853;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.260 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_55: SIL_RscText
	{
		idc=1854;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.338 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_56: SIL_RscText
	{
		idc=1855;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.4165 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.016 * SafeZoneH)";
	};
	class xCam_btn_BG_57: SIL_RscText
	{
		idc=1856;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.573 * SafeZoneW + SafeZoneX)";
		y="(0.406 * SafeZoneH + SafeZoneY)";
		w="(0.03 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_58: SIL_RscText
	{
		idc=1857;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.608 * SafeZoneW + SafeZoneX)";
		y="(0.406 * SafeZoneH + SafeZoneY)";
		w="(0.036 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_59: SIL_RscText
	{
		idc=1858;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(0.825 * SafeZoneH + SafeZoneY)";
		w="(0.0482 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_60: SIL_RscText
	{
		idc=1859;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.403 * SafeZoneW + SafeZoneX)";
		y="(0.825 * SafeZoneH + SafeZoneY)";
		w="(0.047 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_61: SIL_RscText
	{
		idc=1860;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.435 * SafeZoneW + SafeZoneX)";
		y="(0.822 * SafeZoneH + SafeZoneY)";
		w="(0.0105 * SafeZoneW)";
		h="(0.075 * SafeZoneH)";
	};
	class xCam_btn_BG_62: SIL_RscText
	{
		idc=1861;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.435 * SafeZoneW + SafeZoneX)";
		y="(0.899 * SafeZoneH + SafeZoneY)";
		w="(0.0105 * SafeZoneW)";
		h="(0.0745 * SafeZoneH)";
	};
	class xCam_btn_BG_63: SIL_RscText
	{
		idc=1862;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.026 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_64: SIL_RscText
	{
		idc=1863;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.040 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_65: SIL_RscText
	{
		idc=1864;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.054 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_66: SIL_RscText
	{
		idc=1865;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.068 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_67: SIL_RscText
	{
		idc=1866;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.082 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_68: SIL_RscText
	{
		idc=1867;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.120 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_69: SIL_RscText
	{
		idc=1868;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.134 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_70: SIL_RscText
	{
		idc=1869;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.148 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_71: SIL_RscText
	{
		idc=1870;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.162 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_72: SIL_RscText
	{
		idc=1871;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.198 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_73: SIL_RscText
	{
		idc=1872;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.212 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_74: SIL_RscText
	{
		idc=1873;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.226 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_75: SIL_RscText
	{
		idc=1874;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.240 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_76: SIL_RscText
	{
		idc=1875;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.276 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_77: SIL_RscText
	{
		idc=1876;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.290 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_78: SIL_RscText
	{
		idc=1877;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.304 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_79: SIL_RscText
	{
		idc=1878;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.318 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_80: SIL_RscText
	{
		idc=1879;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.354 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_81: SIL_RscText
	{
		idc=1880;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.368 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_82: SIL_RscText
	{
		idc=1881;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.3815 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_83: SIL_RscText
	{
		idc=1882;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.395 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_84: SIL_RscText
	{
		idc=1883;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.432 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_85: SIL_RscText
	{
		idc=1884;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.446 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_86: SIL_RscText
	{
		idc=1885;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.979 * SafeZoneW + SafeZoneX)";
		y="(0.460 * SafeZoneH + SafeZoneY)";
		w="(0.016 * SafeZoneW)";
		h="(0.0143 * SafeZoneH)";
	};
	class xCam_btn_BG_87: SIL_RscText
	{
		idc=1886;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.455 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.043 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_88: SIL_RscText
	{
		idc=1887;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.535 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_89: SIL_RscText
	{
		idc=1888;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.607 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.045 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_90: SIL_RscText
	{
		idc=1889;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.687 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.045 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_91: SIL_RscText
	{
		idc=1890;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.760 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_92: SIL_RscText
	{
		idc=1891;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.845 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.155 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_93: SIL_RscText
	{
		idc=1892;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.245 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.040 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_94: SIL_RscText
	{
		idc=1893;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,0};
		x="(0.375 * SafeZoneW + SafeZoneX)";
		y="(0.975 * SafeZoneH + SafeZoneY)";
		w="(0.040 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_btn_BG_95: SIL_RscText
	{
		idc=1894;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.910 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_96: SIL_RscText
	{
		idc=1895;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.230 * SafeZoneW + SafeZoneX)";
		y="(0.910 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_97: SIL_RscText
	{
		idc=1896;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.160 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_98: SIL_RscText
	{
		idc=1897;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.007 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_99: SIL_RscText
	{
		idc=1898;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.044 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_100: SIL_RscText
	{
		idc=1899;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.081 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.034 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_101: SIL_RscText
	{
		idc=1900;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.118 * SafeZoneW + SafeZoneX)";
		y="(0.970 * SafeZoneH + SafeZoneY)";
		w="(0.035 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_btn_BG_102: SIL_RscText
	{
		idc=1901;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.506 * SafeZoneW + SafeZoneX)";
		y="(0.533 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
	class xCam_btn_BG_103: SIL_RscText
	{
		idc=1902;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.084 * SafeZoneW + SafeZoneX)";
		y="(0.955 * SafeZoneH + SafeZoneY)";
		w="(0.069 * SafeZoneW)";
		h="(0.03 * SafeZoneH)";
	};
	class xCam_btn_BG_104: SIL_RscText
	{
		idc=1903;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.813 * SafeZoneW + SafeZoneX)";
		y="(0.0105 * SafeZoneH + SafeZoneY)";
		w="(0.066 * SafeZoneW)";
		h="(0.0185 * SafeZoneH)";
	};
	class xCam_Head_1: SIL_RscText
	{
		idc=1701;
		sizeEx="SafeZoneH * 0.020";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(-0.002 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.037 * SafeZoneH)";
	};
	class xCam_Head_2: SIL_RscText
	{
		idc=1702;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.350 * SafeZoneW + SafeZoneX)";
		y="(-0.002 * SafeZoneH + SafeZoneY)";
		w="(0.300 * SafeZoneW)";
		h="(0.037 * SafeZoneH)";
	};
	class xCam_Head_3: SIL_RscText
	{
		idc=1703;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.3505 * SafeZoneW + SafeZoneX)";
		y="(0.035 * SafeZoneH + SafeZoneY)";
		w="(0.2990 * SafeZoneW)";
		h="(0.0275 * SafeZoneH)";
	};
	class xCam_Head_4: SIL_buttons7
	{
		idc=1704;
		x="(0.3565 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Fav";
		tooltip="Show / Hide list of favorites";
		onMouseEnter="[1,1705,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1705,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,0,0] spawn xCam_fPressList";
	};
	class xCam_Head_5: SIL_RscText
	{
		idc=1705;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.3565 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_6: SIL_buttons7
	{
		idc=1706;
		x="(0.3925 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Pre";
		tooltip="Show / Hide list of prefabs";
		onMouseEnter="[1,1707,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1707,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,0] spawn xCam_fPressList";
	};
	class xCam_Head_7: SIL_RscText
	{
		idc=1707;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.3925 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_8: SIL_buttons7
	{
		idc=1708;
		x="(0.4285 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Pos";
		tooltip="Show / Hide list of hotspots";
		onMouseEnter="[1,1709,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1709,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,2,0] spawn xCam_fPressList";
	};
	class xCam_Head_9: SIL_RscText
	{
		idc=1709;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.4285 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_10: SIL_buttons7
	{
		idc=1710;
		x="(0.4645 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Sys";
		tooltip="Show / Hide system options";
		onMouseEnter="[1,1711,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1711,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3,0] spawn xCam_fPressList";
	};
	class xCam_Head_11: SIL_RscText
	{
		idc=1711;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.4645 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_12: SIL_buttons7
	{
		idc=1712;
		x="(0.5035 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Sea";
		tooltip="Show / Hide search options";
		onMouseEnter="[1,1713,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1713,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,4,0] spawn xCam_fPressList";
	};
	class xCam_Head_13: SIL_RscText
	{
		idc=1713;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.5035 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_14: SIL_buttons7
	{
		idc=1714;
		x="(0.5395 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Asl";
		tooltip="Enables / disables ASL mode";
		onMouseEnter="[1,1715,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1715,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,5,5] spawn xCam_fPressList";
	};
	class xCam_Head_15: SIL_RscText
	{
		idc=1715;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.5395 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_16: SIL_buttons7
	{
		idc=1716;
		x="(0.5755 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Slo";
		tooltip="Enables / disables slope behaviour";
		onMouseEnter="[1,1717,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1717,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,6,6] spawn xCam_fPressList";
	};
	class xCam_Head_17: SIL_RscText
	{
		idc=1717;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.5755 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Head_18: SIL_buttons7
	{
		idc=1727;
		x="(0.6115 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text=" Sim";
		tooltip="Enables / disables object simulation";
		onMouseEnter="[1,1728,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1728,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,7,7] spawn xCam_fPressList";
	};
	class xCam_Head_19: SIL_RscText
	{
		idc=1728;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.2,0.2,0.2,1};
		x="(0.6115 * SafeZoneW + SafeZoneX)";
		y="(0.007 * SafeZoneH + SafeZoneY)";
		w="(0.032 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_HLight_1: SIL_RscText
	{
		idc=1720;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.3600 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_2: SIL_RscText
	{
		idc=1721;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.3960 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_3: SIL_RscText
	{
		idc=1722;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.4320 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_4: SIL_RscText
	{
		idc=1723;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.4680 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_5: SIL_RscText
	{
		idc=1724;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.5072 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_6: SIL_RscText
	{
		idc=1725;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.5432 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_7: SIL_RscText
	{
		idc=1726;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.5792 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_HLight_8: SIL_RscText
	{
		idc=1729;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,1};
		x="(0.6152 * SafeZoneW + SafeZoneX)";
		y="(0.016 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
	};
	class xCam_Favo_W_1: SIL_RscText
	{
		idc=4000;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.451 * SafeZoneH)";
	};
	class xCam_Favo_W_2: SIL_RscText
	{
		idc=4001;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.450 * SafeZoneH)";
	};
	class xCam_Favo_W_3: SIL_RscText
	{
		idc=4002;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Favorites";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Favo_W_4: SIL_buttons6
	{
		idc=4003;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="N";
		tooltip="Creates a new favorite list";
		onMouseEnter="[1,4008,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4008,2] spawn xCam_fChangeBG";
		action="[0] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_5: SIL_buttons6
	{
		idc=4004;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="A";
		tooltip="Adds the current selected object to the current selected favorit list";
		onMouseEnter="[1,4009,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4009,2] spawn xCam_fChangeBG";
		action="[1] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_6: SIL_RscListBoxG
	{
		idc=4005;
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_Favorite.sqf"";[4005] call xCam_fListColor;[4005] spawn xCam_fChangeLB";
		onMouseButtonDblClick="[4005] execVM ""\xCam\xCam\data\xCam_List_Ctrl.sqf""";
		onMouseButtonDown="[_this select 1,4005] execVM ""\xCam\xCam\data\xCam_List_MouseBtn.sqf""";
	};
	class xCam_Favo_W_7: SIL_RscText
	{
		idc=4006;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Favo_W_8: SIL_RscText
	{
		idc=4007;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
	};
	class xCam_Favo_W_9: SIL_RscText
	{
		idc=4008;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Favo_W_10: SIL_RscText
	{
		idc=4009;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Favo_W_11: SIL_buttons2
	{
		idc=4010;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,5] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,5] spawn xCam_fButtonMove";
	};
	class xCam_Favo_W_12: SIL_buttons6
	{
		idc=4011;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="D";
		tooltip="Deletes the selected favorite list // Deletes the selected object from favorit list";
		onMouseEnter="[1,4013,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4013,2] spawn xCam_fChangeBG";
		action="[2] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_13: SIL_buttons6
	{
		idc=4012;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="S";
		tooltip="Deselect all / Select all objects for brush use.";
		onMouseEnter="[1,4014,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4014,2] spawn xCam_fChangeBG";
		action="[3] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_14: SIL_RscText
	{
		idc=4013;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Favo_W_15: SIL_RscText
	{
		idc=4014;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Favo_W_16: SIL_buttons2
	{
		idc=4015;
		x="(0.555 * SafeZoneW + SafeZoneX)";
		y="(0.079 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4015] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4015] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1,0] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1,0] spawn xCam_fListSize";
	};
	class xCam_Favo_W_17: SIL_buttons2
	{
		idc=4016;
		x="(0.450 * SafeZoneW + SafeZoneX)";
		y="(0.520 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4016] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4016] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,2,0] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,2,0] spawn xCam_fListSize";
	};
	class xCam_Favo_W_18: SIL_buttons6
	{
		idc=4017;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="R";
		tooltip="Replace objects from selection.";
		onMouseEnter="[1,4018,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4018,2] spawn xCam_fChangeBG";
		action="[4] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_19: SIL_RscText
	{
		idc=4018;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Favo_W_20: SIL_buttons6
	{
		idc=4019;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.230 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="+";
		tooltip="Adds object type to dynamic brush.";
		onMouseEnter="[1,4020,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4020,2] spawn xCam_fChangeBG";
		action="[5] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_21: SIL_RscText
	{
		idc=4020;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.230 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Favo_W_22: SIL_buttons6
	{
		idc=4021;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.255 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="-";
		tooltip="Deletes object type from dynamic brush.";
		onMouseEnter="[1,4022,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4022,2] spawn xCam_fChangeBG";
		action="[6] execVM ""\xCam\xCam\data\xCam_Press_Favorit.sqf""";
	};
	class xCam_Favo_W_23: SIL_RscText
	{
		idc=4022;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.255 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Pref_W_1: SIL_RscText
	{
		idc=4100;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.451 * SafeZoneH)";
	};
	class xCam_Pref_W_2: SIL_RscText
	{
		idc=4101;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.450 * SafeZoneH)";
	};
	class xCam_Pref_W_3: SIL_RscText
	{
		idc=4102;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Prefabs";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Pref_W_4: SIL_buttons6
	{
		idc=4103;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="N";
		tooltip="Creates a new prefab from current selection";
		onMouseEnter="[1,4108,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4108,2] spawn xCam_fChangeBG";
		action="[0] execVM ""\xCam\xCam\data\xCam_Press_Prefab.sqf""";
	};
	class xCam_Pref_W_5: SIL_buttons6
	{
		idc=4104;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="E";
		tooltip="Edit / Save current selected prefab";
		onMouseEnter="[1,4109,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4109,2] spawn xCam_fChangeBG";
		action="[1] execVM ""\xCam\xCam\data\xCam_Press_Prefab.sqf""";
	};
	class xCam_Pref_W_6: SIL_RscListBoxG
	{
		idc=4105;
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		tooltip="Double left click to insert prefab";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[4105] call xCam_fListColor;[4105] spawn xCam_fChangeLB";
		onMouseButtonDblClick="[4105] execVM ""\xCam\xCam\data\xCam_List_Ctrl.sqf""";
		onMouseZChanged="[_this select 0,_this select 1,4105] execVM ""\xCam\xCam\data\xCam_Wheel_Control.sqf""";
		onMouseButtonDown="[_this select 1,4105] execVM ""\xCam\xCam\data\xCam_List_MouseBtn.sqf""";
	};
	class xCam_Pref_W_7: SIL_RscText
	{
		idc=4106;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Pref_W_8: SIL_RscText
	{
		idc=4107;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
	};
	class xCam_Pref_W_9: SIL_RscText
	{
		idc=4108;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Pref_W_10: SIL_RscText
	{
		idc=4109;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Pref_W_11: SIL_buttons2
	{
		idc=4110;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,6] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,6] spawn xCam_fButtonMove";
	};
	class xCam_Pref_W_12: SIL_buttons6
	{
		idc=4111;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="D";
		tooltip="Deletes the selected prefab (file and list entry)";
		onMouseEnter="[1,4113,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4113,2] spawn xCam_fChangeBG";
		action="[2] execVM ""\xCam\xCam\data\xCam_Press_Prefab.sqf""";
	};
	class xCam_Pref_W_13: SIL_buttons6
	{
		idc=4112;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="F";
		tooltip="Shows different filter types for object selections";
		onMouseEnter="[1,4114,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4114,2] spawn xCam_fChangeBG";
		action="[3] execVM ""\xCam\xCam\data\xCam_Press_Prefab.sqf""";
	};
	class xCam_Pref_W_14: SIL_RscText
	{
		idc=4113;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Pref_W_15: SIL_RscText
	{
		idc=4114;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Pref_W_16: SIL_buttons2
	{
		idc=4115;
		x="(0.555 * SafeZoneW + SafeZoneX)";
		y="(0.079 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4115] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4115] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1,1] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1,1] spawn xCam_fListSize";
	};
	class xCam_Pref_W_17: SIL_buttons2
	{
		idc=4116;
		x="(0.450 * SafeZoneW + SafeZoneX)";
		y="(0.520 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4116] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4116] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,2,1] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,2,1] spawn xCam_fListSize";
	};
	class xCam_Pref_W_18: SIL_buttons6
	{
		idc=4117;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="G";
		tooltip="Shows all saved object groups";
		onMouseEnter="[1,4118,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4118,2] spawn xCam_fChangeBG";
		action="[4] execVM ""\xCam\xCam\data\xCam_Press_Prefab.sqf""";
	};
	class xCam_Pref_W_19: SIL_RscText
	{
		idc=4118;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Spot_W_1: SIL_RscText
	{
		idc=4200;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.451 * SafeZoneH)";
	};
	class xCam_Spot_W_2: SIL_RscText
	{
		idc=4201;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.450 * SafeZoneH)";
	};
	class xCam_Spot_W_3: SIL_RscText
	{
		idc=4202;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Positions";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Spot_W_4: SIL_buttons6
	{
		idc=4203;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="N";
		tooltip="Creates a new camera position";
		onMouseEnter="[1,4208,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4208,2] spawn xCam_fChangeBG";
		action="[0] execVM ""\xCam\xCam\data\xCam_Press_Hotspot.sqf""";
	};
	class xCam_Spot_W_5: SIL_buttons6
	{
		idc=4204;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="S";
		tooltip="Saves the changes to the selected camera position";
		onMouseEnter="[1,4209,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4209,2] spawn xCam_fChangeBG";
		action="[1] execVM ""\xCam\xCam\data\xCam_Press_Hotspot.sqf""";
	};
	class xCam_Spot_W_6: SIL_RscListBoxG
	{
		idc=4205;
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_Position.sqf"";[4205] call xCam_fListColor";
	};
	class xCam_Spot_W_7: SIL_RscText
	{
		idc=4206;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Spot_W_8: SIL_RscText
	{
		idc=4207;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
	};
	class xCam_Spot_W_9: SIL_RscText
	{
		idc=4208;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Spot_W_10: SIL_RscText
	{
		idc=4209;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Spot_W_11: SIL_buttons2
	{
		idc=4210;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,7] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,7] spawn xCam_fButtonMove";
	};
	class xCam_Spot_W_12: SIL_buttons6
	{
		idc=4211;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="D";
		tooltip="Deletes the selected camera position";
		onMouseEnter="[1,4213,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4213,2] spawn xCam_fChangeBG";
		action="[2] execVM ""\xCam\xCam\data\xCam_Press_Hotspot.sqf""";
	};
	class xCam_Spot_W_13: SIL_buttons6
	{
		idc=4212;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="U";
		tooltip="Unlock / Lock some object data";
		onMouseEnter="[1,4214,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4214,2] spawn xCam_fChangeBG";
		action="[3] execVM ""\xCam\xCam\data\xCam_Press_Hotspot.sqf""";
	};
	class xCam_Spot_W_14: SIL_RscText
	{
		idc=4213;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Spot_W_21: SIL_buttons6
	{
		idc=4220;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.230 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="I";
		tooltip="Init line code";
		onMouseEnter="[1,4221,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4221,2] spawn xCam_fChangeBG";
		action="[5] execVM ""\xCam\xCam\data\xCam_Press_Hotspot.sqf""";
	};
	class xCam_Spot_W_22: SIL_RscText
	{
		idc=4221;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.230 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Spot_W_15: SIL_RscText
	{
		idc=4214;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Spot_W_16: SIL_buttons2
	{
		idc=4215;
		x="(0.555 * SafeZoneW + SafeZoneX)";
		y="(0.079 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4215] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4215] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1,2] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1,2] spawn xCam_fListSize";
	};
	class xCam_Spot_W_17: SIL_buttons2
	{
		idc=4216;
		x="(0.450 * SafeZoneW + SafeZoneX)";
		y="(0.520 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4216] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4216] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,2,2] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,2,2] spawn xCam_fListSize";
	};
	class xCam_Spot_W_18: SIL_RscListBoxG
	{
		idc=4217;
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[4217] call xCam_fListInfo";
		onMouseButtonDblClick="[] execVM ""\xCam\xCam\data\xCam_Change_Values.sqf""";
	};
	class xCam_Spot_W_19: SIL_buttons6
	{
		idc=4218;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="P";
		tooltip="Switchs between position list and object info";
		onMouseEnter="[1,4219,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4219,2] spawn xCam_fChangeBG";
		action="[4] execVM ""\xCam\xCam\data\xCam_Press_Hotspot.sqf""";
	};
	class xCam_Spot_W_20: SIL_RscText
	{
		idc=4219;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Syst_W_1: SIL_RscText
	{
		idc=4300;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.451 * SafeZoneH)";
	};
	class xCam_Syst_W_2: SIL_RscText
	{
		idc=4301;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.450 * SafeZoneH)";
	};
	class xCam_Syst_W_3: SIL_RscText
	{
		idc=4302;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="System Data";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Syst_W_4: SIL_buttons6
	{
		idc=4303;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="D";
		tooltip="Shows data of the selected object, of the object selection or of the whole project";
		onMouseEnter="[1,4308,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4308,2] spawn xCam_fChangeBG";
		action="[0] execVM ""\xCam\xCam\data\xCam_Press_System.sqf""";
	};
	class xCam_Syst_W_5: SIL_buttons6
	{
		idc=4304;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="I";
		tooltip="Shows a list of all available icons";
		onMouseEnter="[1,4309,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4309,2] spawn xCam_fChangeBG";
		action="[1] execVM ""\xCam\xCam\data\xCam_Press_System.sqf""";
	};
	class xCam_Syst_W_6: SIL_RscListBoxG
	{
		idc=4305;
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[4305] call xCam_fListColor;[4305] spawn xCam_fChangeLB";
	};
	class xCam_Syst_W_7: SIL_RscText
	{
		idc=4306;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Syst_W_8: SIL_RscText
	{
		idc=4307;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
	};
	class xCam_Syst_W_9: SIL_RscText
	{
		idc=4308;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Syst_W_10: SIL_RscText
	{
		idc=4309;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Syst_W_11: SIL_buttons2
	{
		idc=4310;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,8] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,8] spawn xCam_fButtonMove";
	};
	class xCam_Syst_W_12: SIL_buttons6
	{
		idc=4311;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="M";
		tooltip="Shows a list of the last system messages";
		onMouseEnter="[1,4313,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4313,2] spawn xCam_fChangeBG";
		action="[2] execVM ""\xCam\xCam\data\xCam_Press_System.sqf""";
	};
	class xCam_Syst_W_13: SIL_buttons6
	{
		idc=4312;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="K";
		tooltip="Shows the keyboard assignment";
		onMouseEnter="[1,4314,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4314,2] spawn xCam_fChangeBG";
		action="[5] execVM ""\xCam\xCam\data\xCam_Press_System.sqf""";
	};
	class xCam_Syst_W_14: SIL_RscText
	{
		idc=4313;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Syst_W_15: SIL_RscText
	{
		idc=4314;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Syst_W_16: SIL_buttons2
	{
		idc=4315;
		x="(0.555 * SafeZoneW + SafeZoneX)";
		y="(0.079 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4315] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4315] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1,3] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1,3] spawn xCam_fListSize";
	};
	class xCam_Syst_W_17: SIL_buttons2
	{
		idc=4316;
		x="(0.450 * SafeZoneW + SafeZoneX)";
		y="(0.520 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4316] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4316] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,2,3] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,2,3] spawn xCam_fListSize";
	};
	class xCam_Search_W_1: SIL_RscText
	{
		idc=4400;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.111 * SafeZoneW)";
		h="(0.451 * SafeZoneH)";
	};
	class xCam_Search_W_2: SIL_RscText
	{
		idc=4401;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.110 * SafeZoneW)";
		h="(0.450 * SafeZoneH)";
	};
	class xCam_Search_W_3: SIL_RscText
	{
		idc=4402;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Search result";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Search_W_4: SIL_buttons6
	{
		idc=4403;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="D";
		tooltip="Searches the object library by display names";
		onMouseEnter="[1,4408,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4408,2] spawn xCam_fChangeBG";
		action="[0] execVM ""\xCam\xCam\data\xCam_Press_Search.sqf""";
	};
	class xCam_Search_W_5: SIL_buttons6
	{
		idc=4404;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="C";
		tooltip="Searches the object library by class names";
		onMouseEnter="[1,4409,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4409,2] spawn xCam_fChangeBG";
		action="[1] execVM ""\xCam\xCam\data\xCam_Press_Search.sqf""";
	};
	class xCam_Search_W_6: SIL_RscListBoxG
	{
		idc=4405;
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_SearchObj.sqf"";[4405] call xCam_fListColor";
		onMouseButtonDblClick="[] execVM ""\xCam\xCam\data\xCam_Change_Filter.sqf""";
	};
	class xCam_Search_W_7: SIL_RscText
	{
		idc=4406;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Search_W_8: SIL_RscText
	{
		idc=4407;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.465 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.085 * SafeZoneW)";
		h="(0.408 * SafeZoneH)";
	};
	class xCam_Search_W_9: SIL_RscText
	{
		idc=4408;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Search_W_10: SIL_RscText
	{
		idc=4409;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Search_W_11: SIL_buttons2
	{
		idc=4410;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.101 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,9] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,9] spawn xCam_fButtonMove";
	};
	class xCam_Search_W_12: SIL_buttons6
	{
		idc=4411;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="M";
		tooltip="Searches the object library by model names";
		onMouseEnter="[1,4413,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4413,2] spawn xCam_fChangeBG";
		action="[2] execVM ""\xCam\xCam\data\xCam_Press_Search.sqf""";
	};
	class xCam_Search_W_13: SIL_buttons6
	{
		idc=4412;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="F";
		tooltip="Without function";
		onMouseEnter="[1,4414,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4414,2] spawn xCam_fChangeBG";
	};
	class xCam_Search_W_14: SIL_RscText
	{
		idc=4413;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Search_W_15: SIL_RscText
	{
		idc=4414;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Search_W_16: SIL_buttons2
	{
		idc=4415;
		x="(0.555 * SafeZoneW + SafeZoneX)";
		y="(0.079 * SafeZoneH + SafeZoneY)";
		w="(0.003 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4415] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4415] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,1,4] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,1,4] spawn xCam_fListSize";
	};
	class xCam_Search_W_17: SIL_buttons2
	{
		idc=4416;
		x="(0.450 * SafeZoneW + SafeZoneX)";
		y="(0.520 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.005 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		colorBackground[]={0,0,0,0.60000002};
		colorBackgroundActive[]={1,1,1,0.30000001};
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseEnter="xCam_Ctrl_Action = true;[1,4416] spawn xCam_fScaleButton";
		onMouseExit="xCam_Ctrl_Action = false;[0,4416] spawn xCam_fScaleButton";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,2,4] spawn xCam_fListSize";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,2,4] spawn xCam_fListSize";
	};
	class xCam_Search_W_18: SIL_buttons6
	{
		idc=4417;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="S";
		tooltip="Without function";
		onMouseEnter="[1,4418,2] spawn xCam_fChangeBG";
		onMouseExit="[0,4418,2] spawn xCam_fChangeBG";
	};
	class xCam_Search_W_19: SIL_RscText
	{
		idc=4418;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.012 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_1: SIL_RscText
	{
		idc=5000;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.099 * SafeZoneW)";
		h="(0.191 * SafeZoneH)";
	};
	class xCam_Quick_W_2: SIL_RscText
	{
		idc=5001;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.445 * SafeZoneW + SafeZoneX)";
		y="(0.07 * SafeZoneH + SafeZoneY)";
		w="(0.098 * SafeZoneW)";
		h="(0.190 * SafeZoneH)";
	};
	class xCam_Quick_W_3: SIL_RscText
	{
		idc=5002;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Randomize";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.077 * SafeZoneH + SafeZoneY)";
		w="(0.090 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Quick_W_4: SIL_RscText
	{
		idc=5003;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.088 * SafeZoneH + SafeZoneY)";
		w="(0.090 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Quick_W_5: SIL_buttons7
	{
		idc=5004;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="Orientation";
		tooltip="Randomize the orientation of all selected objects (use mousewheel to change value)";
		onMouseEnter="[1,5010,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5010,2] spawn xCam_fChangeBG";
		onMouseZChanged="if((ctrlText 5002) == 'Randomize') then {if(xCam_Brush_Typ in [3,5]) then {[_this select 1,0] spawn xCam_fChangeBrush} else {[_this select 1,0] spawn xCam_fChangeRandom}} else {[_this select 1,0] spawn xCam_fChangeAutomatic}";
		action="if((ctrlText 5002) == 'Randomize') then {[0] execVM ""\xCam\xCam\data\xCam_Press_Win.sqf""} else {if(!((ctrlText 5002) == 'Terrain visualisation')) then {[0] execVM ""\xCam\xCam\data\xCam_Press_Auto.sqf""}}";
	};
	class xCam_Quick_W_6: SIL_buttons7
	{
		idc=5005;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="Position X";
		tooltip="Randomize the x position of all selected objects (use mousewheel to change value)";
		onMouseEnter="[1,5011,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5011,2] spawn xCam_fChangeBG";
		onMouseZChanged="if((ctrlText 5002) == 'Randomize') then {if(xCam_Brush_Typ in [3,5]) then {[_this select 1,1] spawn xCam_fChangeBrush} else {[_this select 1,1] spawn xCam_fChangeRandom}} else {[_this select 1,1] spawn xCam_fChangeAutomatic}";
		action="if((ctrlText 5002) == 'Randomize') then {[1] execVM ""\xCam\xCam\data\xCam_Press_Win.sqf""} else {if(!((ctrlText 5002) == 'Terrain visualisation')) then {[1] execVM ""\xCam\xCam\data\xCam_Press_Auto.sqf""}}";
	};
	class xCam_Quick_W_7: SIL_buttons7
	{
		idc=5006;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="Position Y";
		tooltip="Randomize the y position of all selected objects (use mousewheel to change value)";
		onMouseEnter="[1,5012,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5012,2] spawn xCam_fChangeBG";
		onMouseZChanged="if((ctrlText 5002) == 'Randomize') then {if(xCam_Brush_Typ in [3,5]) then {[_this select 1,2] spawn xCam_fChangeBrush} else {[_this select 1,2] spawn xCam_fChangeRandom}} else {[_this select 1,2] spawn xCam_fChangeAutomatic}";
		action="if((ctrlText 5002) == 'Randomize') then {[2] execVM ""\xCam\xCam\data\xCam_Press_Win.sqf""} else {if(!((ctrlText 5002) == 'Terrain visualisation')) then {[2] execVM ""\xCam\xCam\data\xCam_Press_Auto.sqf""}}";
	};
	class xCam_Quick_W_8: SIL_buttons7
	{
		idc=5007;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="Position Z";
		tooltip="Randomize the z position of all selected objects (use mousewheel to change value)";
		onMouseEnter="[1,5013,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5013,2] spawn xCam_fChangeBG";
		onMouseZChanged="if((ctrlText 5002) == 'Randomize') then {if(xCam_Brush_Typ in [3,5]) then {[_this select 1,3] spawn xCam_fChangeBrush} else {[_this select 1,3] spawn xCam_fChangeRandom}} else {[_this select 1,3] spawn xCam_fChangeAutomatic}";
		action="if((ctrlText 5002) == 'Randomize') then {[3] execVM ""\xCam\xCam\data\xCam_Press_Win.sqf""} else {if(!((ctrlText 5002) == 'Terrain visualisation')) then {[3] execVM ""\xCam\xCam\data\xCam_Press_Auto.sqf""}}";
	};
	class xCam_Quick_W_9: SIL_buttons7
	{
		idc=5008;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="Position A";
		tooltip="All objects swap their positions to each other.";
		onMouseEnter="[1,5014,2] spawn xCam_fChangeBG";
		onMouseExit="[0,5014,2] spawn xCam_fChangeBG";
		onMouseZChanged="if((ctrlText 5002) == 'Randomize') then {if(xCam_Brush_Typ in [3,5]) then {[_this select 1,4] spawn xCam_fChangeBrush} else {[_this select 1,4] spawn xCam_fChangeRandom}} else {[_this select 1,4] spawn xCam_fChangeAutomatic}";
		action="if((ctrlText 5002) == 'Randomize') then {[4] execVM ""\xCam\xCam\data\xCam_Press_Win.sqf""} else {if(!((ctrlText 5002) == 'Terrain visualisation')) then {[4] execVM ""\xCam\xCam\data\xCam_Press_Auto.sqf""}}";
	};
	class xCam_Quick_W_10: SIL_buttons6
	{
		idc=5009;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.232 * SafeZoneH + SafeZoneY)";
		w="(0.090 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.016";
		style=2;
		text="Reset all";
		tooltip="Resets all changes to the last saved value";
		onMouseEnter="[1,5015,1] spawn xCam_fChangeBG";
		onMouseExit="[0,5015,1] spawn xCam_fChangeBG";
		action="if((ctrlText 5002) == 'Randomize') then {[5] execVM ""\xCam\xCam\data\xCam_Press_Win.sqf""} else {if(!((ctrlText 5002) == 'Terrain visualisation')) then {if((ctrlText 5002) == 'Automatic') then {[5] execVM ""\xCam\xCam\data\xCam_Press_Auto.sqf""}} else {xCam_Terrain_Grid = [5,5,0.1,1,0,[],[[0,0,0,1],[1,1,1,1],[0,1,0,1],[1,0,0,1],[0,0,1,1],[1,1,0,1],[0,1,1,1],[1,0,1,1]]];{ctrlSetText[(_x select 0), format[""%1"",(xCam_Terrain_Grid select (_x select 1))]]} foreach [[5026,0],[5027,1],[5028,2],[5019,3],[5020,4]]}}";
	};
	class xCam_Quick_W_11: SIL_RscText
	{
		idc=5010;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_12: SIL_RscText
	{
		idc=5011;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.130 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_13: SIL_RscText
	{
		idc=5012;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.155 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_14: SIL_RscText
	{
		idc=5013;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.180 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_15: SIL_RscText
	{
		idc=5014;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.205 * SafeZoneH + SafeZoneY)";
		w="(0.060 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_16: SIL_RscText
	{
		idc=5015;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.232 * SafeZoneH + SafeZoneY)";
		w="(0.090 * SafeZoneW)";
		h="(0.020 * SafeZoneH)";
	};
	class xCam_Quick_W_17: SIL_EdtText
	{
		idc=5026;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="360";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.106 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		tooltip="Range of the random orientation";
	};
	class xCam_Quick_W_18: SIL_EdtText
	{
		idc=5027;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="0";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.131 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		tooltip="Maximum value for the random x deviance";
	};
	class xCam_Quick_W_19: SIL_EdtText
	{
		idc=5028;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="0";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.156 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		tooltip="Maximum value for the random y deviance";
	};
	class xCam_Quick_W_20: SIL_EdtText
	{
		idc=5019;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="0";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.181 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		tooltip="Maximum value for the random z deviance";
	};
	class xCam_Quick_W_21: SIL_EdtText
	{
		idc=5020;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="0";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.206 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
		tooltip="Percentage, how many objects are affected by the change.";
	};
	class xCam_Quick_W_22: SIL_RscText
	{
		idc=5021;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.106 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Quick_W_23: SIL_RscText
	{
		idc=5022;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.131 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Quick_W_24: SIL_RscText
	{
		idc=5023;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.156 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Quick_W_25: SIL_RscText
	{
		idc=5024;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.181 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Quick_W_26: SIL_RscText
	{
		idc=5025;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.515 * SafeZoneW + SafeZoneX)";
		y="(0.206 * SafeZoneH + SafeZoneY)";
		w="(0.024 * SafeZoneW)";
		h="(0.019 * SafeZoneH)";
	};
	class xCam_Quick_W_27: SIL_RscListBoxG
	{
		idc=5029;
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.090 * SafeZoneW)";
		h="(0.120 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[]execVM ""\xCam\xCam\data\xCam_Load_PlayerCam.sqf"";[5029] call xCam_fListColor";
	};
	class xCam_Quick_W_28: SIL_RscText
	{
		idc=5030;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.449 * SafeZoneW + SafeZoneX)";
		y="(0.105 * SafeZoneH + SafeZoneY)";
		w="(0.090 * SafeZoneW)";
		h="(0.120 * SafeZoneH)";
	};
	class xCam_Quick_W_29: SIL_RscListBoxG
	{
		idc=5031;
		x="(0.545 * SafeZoneW + SafeZoneX)";
		y="(0.076 * SafeZoneH + SafeZoneY)";
		w="(0.094 * SafeZoneW)";
		h="(0.150 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[5031] call xCam_fListColor";
		onMouseButtonDblClick="[5031] execVM ""\xCam\xCam\data\xCam_List_Ctrl.sqf""";
		onMouseButtonDown="[_this select 1,5031] execVM ""\xCam\xCam\data\xCam_List_MouseBtn.sqf""";
		onMouseZChanged="[_this select 0,_this select 1] spawn xCam_fScatterObjects";
	};
	class xCam_Quick_W_30: SIL_RscText
	{
		idc=5032;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.545 * SafeZoneW + SafeZoneX)";
		y="(0.076 * SafeZoneH + SafeZoneY)";
		w="(0.094 * SafeZoneW)";
		h="(0.150 * SafeZoneH)";
	};
	class xCam_Quick_W_31: SIL_EdtText
	{
		idc=5033;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="0";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		autocomplete="";
		x="(0.545 * SafeZoneW + SafeZoneX)";
		y="(0.233 * SafeZoneH + SafeZoneY)";
		w="(0.094 * SafeZoneW)";
		h="(0.0193 * SafeZoneH)";
		tooltip="Move mouse wheel to change value.";
		onMouseZChanged="[_this select 0,_this select 1,5033] execVM ""\xCam\xCam\data\xCam_Wheel_Control.sqf""";
	};
	class xCam_Quick_W_32: SIL_RscText
	{
		idc=5034;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.545 * SafeZoneW + SafeZoneX)";
		y="(0.233 * SafeZoneH + SafeZoneY)";
		w="(0.094 * SafeZoneW)";
		h="(0.0192 * SafeZoneH)";
	};
	class xCam_Measure_1: SIL_RscText
	{
		idc=5035;
		style=0;
		sizeEx="SafeZoneH * 0.020";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0};
		x="(0.545 * SafeZoneW + SafeZoneX)";
		y="(0.233 * SafeZoneH + SafeZoneY)";
		w="(0.050 * SafeZoneW)";
		h="(0.0192 * SafeZoneH)";
	};
	class xCam_Init_11: SIL_RscText
	{
		idc=3650;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0.25,0.30000001,0.28,0.89999998};
		x="(0.30 * SafeZoneW + SafeZoneX)";
		y="(0.55 * SafeZoneH + SafeZoneY)";
		w="(0.421 * SafeZoneW)";
		h="(0.400 * SafeZoneH)";
	};
	class xCam_Init_12: SIL_RscText
	{
		idc=3651;
		style=64;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,1,0,0};
		x="(0.30 * SafeZoneW + SafeZoneX)";
		y="(0.55 * SafeZoneH + SafeZoneY)";
		w="(0.421 * SafeZoneW)";
		h="(0.401 * SafeZoneH)";
	};
	class xCam_Init_13: SIL_RscText
	{
		idc=3652;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="Init code list";
		colorText[]={0,0,0,1};
		colorBackground[]={0.47,0.69999999,0.44999999,1};
		x="(0.305 * SafeZoneW + SafeZoneX)";
		y="(0.557 * SafeZoneH + SafeZoneY)";
		w="(0.411 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
	};
	class xCam_Init_14: SIL_buttons6
	{
		idc=3653;
		x="(0.306 * SafeZoneW + SafeZoneX)";
		y="(0.920 * SafeZoneH + SafeZoneY)";
		w="(0.410 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="Delete every init code within the project";
		onMouseEnter="[1,1908,1] spawn xCam_fChangeBG";
		onMouseExit="[0,1908,1] spawn xCam_fChangeBG";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,3653] spawn xCam_fPressLoad";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
	};
	class xCam_Init_15: SIL_RscListBoxG
	{
		idc=3655;
		x="(0.305 * SafeZoneW + SafeZoneX)";
		y="(0.585 * SafeZoneH + SafeZoneY)";
		w="(0.411 * SafeZoneW)";
		h="(0.330 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.0168";
		rowHeight="SafeZoneH * 0.0168";
		colorText[]={0,0,0,1};
		colorDisabled[]={0.89999998,0.89999998,0.89999998,0.2};
		colorSelection[]={0.5,0.5,0.5,0.2};
		maxHistoryDelay=0;
		autoScrollSpeed=-1;
		autoScrollDelay=0;
		autoScrollRewind=0;
		onLBSelChanged="[3655] call xCam_fListColor;if((lbCurSel 3655) > 0) then {ctrlSetText[1504, (lbText[3655, lbCurSel 3655])]} else {ctrlSetText[1504, """"]}";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
	};
	class xCam_Init_16: SIL_RscText
	{
		idc=3656;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={0,0,0,0.1};
		x="(0.305 * SafeZoneW + SafeZoneX)";
		y="(0.568 * SafeZoneH + SafeZoneY)";
		w="(0.411 * SafeZoneW)";
		h="(0.009 * SafeZoneH)";
	};
	class xCam_Init_17: SIL_RscText
	{
		idc=3657;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.30000001};
		x="(0.305 * SafeZoneW + SafeZoneX)";
		y="(0.585 * SafeZoneH + SafeZoneY)";
		w="(0.411 * SafeZoneW)";
		h="(0.330 * SafeZoneH)";
	};
	class xCam_Init_18: SIL_buttons2
	{
		idc=3658;
		x="(0.305 * SafeZoneW + SafeZoneX)";
		y="(0.557 * SafeZoneH + SafeZoneY)";
		w="(0.411 * SafeZoneW)";
		h="(0.02 * SafeZoneH)";
		sizeEx="SafeZoneH * 0.018";
		style=2;
		text="";
		onMouseMoving="xCam_Cam_Para set [3,_this select 1];xCam_Cam_Para set [4,_this select 2]";
		onMouseButtonDown="[_this select 0,_this select 1,_this select 2,_this select 3,1,10] spawn xCam_fButtonMove";
		onMouseButtonUp="[_this select 0,_this select 1,_this select 2,_this select 3,2,10] spawn xCam_fButtonMove";
	};
	class xCam_Init_19: SIL_RscText
	{
		idc=1908;
		style=0;
		sizeEx="SafeZoneH * 0.018";
		text="";
		colorText[]={0,0,0,1};
		colorBackground[]={1,1,1,0.5};
		x="(0.305 * SafeZoneW + SafeZoneX)";
		y="(0.920 * SafeZoneH + SafeZoneY)";
		w="(0.411 * SafeZoneW)";
		h="(0.022 * SafeZoneH)";
	};
};
class CfgPatches
{
	class xCam_Source
	{
		units[]={"xCam_Source_Intern"};
		weapons[]={};
		requiredAddons[]={"A3_Data_F","A3_UI_F"};
		requiredVersion=2.22;
		name="xCam.pbo";
		mail="silola@freenet.de";
		versionStr="2.0.2026";
		versionAr[]={2,0,2026};
		author="Silola (2026 Arma 3 2.22 Overhaul)";
		magazines[]={};
		ammo[]={};
	};
};
class CfgFunctions
{
	class xCam
	{
		class Core
		{
			file="\xCam\xCam\data";
			class postInit
			{
				postInit=1;
			};
		};
	};
};
class CfgMods
{
	class Mod_Base;
	class xCam: Mod_Base
	{
		name="X-Cam 2026 (Arma 3 2.22)";
		logo="\xCam\xCam\xcamlogo.paa";
		logoOver="\xCam\xCam\xcamlogo.paa";
		picture="\xCam\xCam\xcamlogo.paa";
		tooltip="X-Cam 2026, the 3D object placement tool";
		tooltipOwned="X-Cam 2026 (Arma 3 2.22 Overhaul)";
		action="https://github.com/Ni1kko";
		overview="Modernized 2026 Arma 3 2.22 overhaul of Silola's X-Cam 3D object placement tool with zero external DLL dependencies, native HashMap/profileNamespace storage, Eden v54 and SQF 2.22 exporters, and live 3D scaling.";
		overviewPicture="\xCam\xCam\xcamlogo.paa";
		hideName=0;
		hidePicture=0;
		author="Silola (2026 Overhaul by Ni1kko)";
	};
};
class CfgVehicleClasses
{
	class xCam_Source
	{
		displayName="xCam 2026";
	};
};
class CfgVehicles
{
	class Logic;
	class xCam_Source_Intern: Logic
	{
		displayName="xCam_Init (Legacy Optional)";
		vehicleClass="xCam_Source";
		class EventHandlers
		{
			Init="_this execVM ""\xCam\xCam\data\xCam_Init_Process.sqf"" ";
		};
	};
};
