#define SIL_CT_STATIC		  0
#define SIL_CT_BUTTON		  1
#define SIL_CT_EDIT			  2
#define SIL_CT_SLIDER		  3
#define SIL_CT_COMBO		  4
#define SIL_CT_LISTBOX		  5
#define SIL_CT_TOOLBOX		  6
#define SIL_CT_CHECKBOXES		  7
#define SIL_CT_PROGRESS		  8
#define SIL_CT_HTML			  9
#define SIL_CT_STATIC_SKEW		 10
#define SIL_CT_ACTIVETEXT		 11
#define SIL_CT_TREE			 12
#define SIL_CT_STRUCTURED_TEXT	 13
#define SIL_CT_CONTEXT_MENU		 14
#define SIL_CT_CONTROLS_GROUP	 15
#define SIL_CT_SHORTCUT_BUTTON	 16
#define SIL_CT_XKEYDESC		 40
#define SIL_CT_XBUTTON		 41
#define SIL_CT_XLISTBOX		 42
#define SIL_CT_XSLIDER		 43
#define SIL_CT_XCOMBO		 44
#define SIL_CT_ANIMATED_TEXTURE	 45
#define SIL_CT_OBJECT		 80
#define SIL_CT_OBJECT_ZOOM		 81
#define SIL_CT_OBJECT_CONTAINER	 82
#define SIL_CT_OBJECT_CONT_ANIM	 83
#define SIL_CT_LINEBREAK		 98
#define SIL_CT_USER			 99
#define SIL_CT_MAP			100
#define SIL_CT_MAP_MAIN		101
#define SIL_CT_LIST_N_BOX		102

#define SIL_ST_POS			0x0F
#define SIL_ST_HPOS			0x03
#define SIL_ST_VPOS			0x0C
#define SIL_ST_LEFT			0x00
#define SIL_ST_RIGHT		0x01
#define SIL_ST_CENTER		0x02
#define SIL_ST_DOWN			0x04
#define SIL_ST_UP			0x08
#define SIL_ST_VCENTER		0x0C
#define SIL_ST_TYPE			0xF0
#define SIL_ST_SINGLE		  0
#define SIL_ST_MULTI		 16
#define SIL_ST_TITLE_BAR		 32
#define SIL_ST_PICTURE		 48
#define SIL_ST_FRAME		 64
#define SIL_ST_BACKGROUND		 80
#define SIL_ST_GROUP_BOX		 96
#define SIL_ST_GROUP_BOX2		112
#define SIL_ST_HUD_BACKGROUND	128
#define SIL_ST_TILE_PICTURE		144
#define SIL_ST_WITH_RECT		160
#define SIL_ST_LINE			176
#define SIL_ST_SHADOW		0x100
#define SIL_ST_NO_RECT		0x200
#define SIL_ST_KEEP_ASPECT_RATIO	0x800
#define SIL_ST_TITLE		ST_TITLE_BAR + ST_CENTER

#define SIL_SL_DIR			0x400
#define SIL_SL_VERT			0
#define SIL_SL_HORZ			0x400
#define SIL_SL_TEXTURES		0x10 

#define SIL_LB_TEXTURES		0x10
#define SIL_LB_MULTI		0x20 

class SIL_RscText
{
	type = SIL_CT_STATIC;
	idc = -1;
	style = SIL_ST_CENTER;
	colorText[] = {0.75,0.75,0.75,1};
	colorBackground[] = {0,0,0,0};
	font = "PuristaMedium";
	sizeEx = 0.025;
};
class SIL_ActiveText 
{ 
	idc = -1;
	type = SIL_CT_ACTIVETEXT;
	font = "PuristaMedium";
	sizeEx = 0.024;
	color[] = { 0, 0, 0, 0 };
	colorActive[] = { 1, 1, 1, 1 };
	soundEnter[] = { "", 0, 1 };
	soundPush[] = { "", 0, 1 };
	soundClick[] = { "", 0, 1 };
	soundEscape[] = { "", 0, 1 };
};
class SIL_EdtText
{
	type = SIL_CT_EDIT;
	idc = -1;
	style = SIL_ST_LEFT;
	colorText[] = {0.75,0.75,0.75,1};
	colorBackground[] = {0,0,0,0};
	colorDisabled[] =  {1,1,1,0.4};
	colorSelection[] = {1,1,1,0.6};
	font = "PuristaMedium";
	sizeEx = 0.025;
};
class SIL_RscLine
{
	type = SIL_CT_ACTIVETEXT;
	idc = -1;
	style = ST_LINE;
	colorText[] = {0.75,0.75,0.75,1};
	colorBackground[] = {0,0,0,0};
	font = "PuristaMedium";
	sizeEx = 0.001;
};
class SIL_Slider
{
    type = SIL_CT_SLIDER; 
    idc = -1; 
    style = SIL_SL_HORZ; 
    color[] = { 1, 1, 1, 1 }; 
    coloractive[] = { 1, 0, 0, 0.5 };
	colorText[] = {0,0,0,1};
	colorBackground[] = {0,0,0,0};
	font = "RobotoCondensed";
	sizeEx = 0.020;
};
class SIL_vSlider
{
    type = SIL_CT_SLIDER; 
    idc = -1; 
    style = SIL_SL_VERT; 
    color[] = { 1, 1, 1, 1 }; 
    coloractive[] = { 1, 0, 0, 0.5 };
	colorText[] = {0,0,0,1};
	colorBackground[] = {0,0,0,0};
	font = "RobotoCondensed";
	sizeEx = 0.020;
};
class SIL_RscActiveText
{
	type = SIL_CT_ACTIVETEXT;
	idc = -1;
	style = SIL_ST_CENTER;
	color[] = {0.75,0.75,0.75,1};
	colorActive[] = {1,1,1,1};
	font = "PuristaMedium";
	sizeEx = 0.025;
	soundClick[] = {};
	soundEnter[] = {};
	soundEscape[] = {};
	soundPush[] = {, 0.2, 1};
	default = false;
};
class SIL_StructuredText
{
	type = SIL_CT_STATIC;
	idc = -1;
	style = SIL_ST_LEFT + SIL_ST_MULTI;
	colorText[] = {0.75,0.75,0.75,1};
	colorBackground[] = {0,0,0,0};
	font = "PuristaMedium";
	lineSpacing = 1;
	sizeEx = 0.038;
};
class SIL_StructuredTextCenter
{
	type = SIL_CT_STATIC;
	idc = -1;
	style = SIL_ST_CENTER + SIL_ST_MULTI;
	colorText[] = {0.75,0.75,0.75,1};
	colorBackground[] = {0,0,0,0};
	font = "PuristaMedium";
	lineSpacing = 1;
	sizeEx = 0.038;
};
class SIL_RscListBox
{
	type = SIL_CT_LISTBOX;
	style = ST_LEFT;
	idc = -1;
	colorSelect[] = {0.1,0.1,0.1, 1 };
	colorSelectBackground[] = {1,1,1,0.3}; 
	colorSelect2[] = {1, 1, 1, 1};
	colorSelectBackground2[] = {1,1,1,0.8};	
	colorScrollbar[] = {0.2, 0.2, 0.2, 1};
	arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";	
	colorText[] = { 0.1,0.1,0.1, 1 };
	colorBackground[] = { 1, 1, 1, 0 };
	colorBorder[] = {0, 0, 0, 1};
	colorShadow[] = {0, 0, 0, 1};
	colorDisabled[] =  {0.9,0.9,0.9, 1};
	colorSelection[] = {0.5, 0.5, 0.5, 1};		
	soundSelect[] = { "", 0, 1 };
	soundExpand[] = { "", 0, 1 };
	soundCollapse[] = { "", 0, 1 };		
	font = "PuristaMedium";
	sizeEx = 0.04; 
	rowHeight = 0.042;
	offsetX = 0.003;
	offsetY = 0.003;
	offsetPressedX = 0.002;
	offsetPressedY = 0.002;
	colorFocused[] = {1,0,0,0};
	borderSize = 0;	
	autoScrollSpeed = 0;
	autoScrollDelay = 0;
	autoScrollRewind = 0;		
	maxHistoryDelay = 0;
	class ListScrollBar 
	{
		color[] = {1, 1, 1, 1};
		colorActive[] = {1, 1, 1, 1};
		colorDisabled[] = {1, 1, 1, 0.3};
		thumb =		"\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowEmpty =	"\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		arrowFull =	"\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		border =	"\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
		shadow = 0;
	};
};
class SIL_RscListBoxD
{
	type = SIL_CT_LISTBOX;
	style = ST_LEFT;
	idc = -1;
	colorSelect[] = {0.1,0.1,0.1, 1 };
	colorSelectBackground[] = {0,0,0,0.3}; 
	colorSelect2[] = {1, 1, 1, 1};
	colorSelectBackground2[] = {1,1,1,0.8};	
	colorScrollbar[] = {0.2, 0.2, 0.2, 1};
	arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";	
	colorText[] = { 0.1,0.1,0.1, 1 };
	colorBackground[] = { 1, 1, 1, 0 };
	colorBorder[] = {0, 0, 0, 1};
	colorShadow[] = {0, 0, 0, 1};
	colorDisabled[] =  {0.9,0.9,0.9, 1};
	colorSelection[] = {0.5, 0.5, 0.5, 1};		
	soundSelect[] = { "", 0, 1 };
	soundExpand[] = { "", 0, 1 };
	soundCollapse[] = { "", 0, 1 };		
	font = "PuristaMedium";
	sizeEx = 0.04; 
	rowHeight = 0.042;
	offsetX = 0.003;
	offsetY = 0.003;
	offsetPressedX = 0.002;
	offsetPressedY = 0.002;
	colorFocused[] = {1,0,0,0};
	borderSize = 0;	
	autoScrollSpeed = 0;
	autoScrollDelay = 0;
	autoScrollRewind = 0;		
	maxHistoryDelay = 0;
	class ListScrollBar 
	{
		color[] = {1, 1, 1, 1};
		colorActive[] = {1, 1, 1, 1};
		colorDisabled[] = {1, 1, 1, 0.3};
		thumb =		"\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowEmpty =	"\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		arrowFull =	"\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		border =	"\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
		shadow = 0;
	};		
};
class SIL_RscListBoxG
{
	type = SIL_CT_LISTBOX;
	style = 16;
	idc = -1;
	//type = 5;
	w = 0.275;
	h = 0.04;
	font = "PuristaMedium";
	colorSelect[] = {1, 1, 1, 1};
	colorText[] = {1, 1, 1, 1};
	colorBackground[] = {0.28,0.28,0.28,0};
	colorSelect2[] = {1, 1, 1, 1};
	colorSelectBackground[] = {0.35, 0.35, 0.35, 0.7};
	colorSelectBackground2[] = {1, 1, 1, 0};
	colorScrollbar[] = {0.2, 0.2, 0.2, 0};
	arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
	wholeHeight = 0.45;
	rowHeight = 0.04;
	color[] = {0.7, 0.7, 0.7, 0};
	colorActive[] = {0,0,0,0};
	colorDisabled[] = {1,0,0,0};
	sizeEx = 0.023;
	soundSelect[] = {"",0.1,1};
	soundExpand[] = {"",0.1,1};
	soundCollapse[] = {"",0.1,1};
	maxHistoryDelay = 1;
	autoScrollSpeed = 0;
	autoScrollDelay = 0;
	autoScrollRewind = 1;
	
	class ListScrollBar {
		color[] = {1, 1, 1, 0.4};
		colorActive[] = {1, 1, 1, 1};
		colorDisabled[] = {1, 1, 1, 0.3};
		thumb = "\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		border = "\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
	};
};
class SIL_RscCombo
{
	style = 16;
	type = 4;
	shadow = 0;
	colorSelect[] = {0.1,0.1,0.1, 1 };
	soundExpand[] = {"",0.1,1};
	colorText[] = {1, 1, 1, 1};
	soundCollapse[] = {"",0.1,1};
	maxHistoryDelay = 1;
	colorBackground[] = {1,1,1,0.8};
	colorSelectBackground[] = {0.85, 0.85, 0.85, 0.7};
	color_Rscrollbar[] = {1, 0, 0, 1};
	soundSelect[] = {"", 0.000000, 1};
	arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
	arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
	wholeHeight = 0.45;
	color[] = {1, 1, 1, 1};
	colorActive[] = {1, 0, 0, 1};
	colorDisabled[] = {1, 1, 1, 0.25};
	font = "PuristaMedium";
	sizeEx = 0.023;
	class ComboScrollBar {
		color[] = {1,1,1,0.4};
		colorActive[] = {1,1,1,1};
		colorDisabled[] = {1,1,1,0.3};
		thumb = "\A3\ui_f\data\gui\cfg\scrollbar\thumb_ca.paa";
		arrowEmpty = "\A3\ui_f\data\gui\cfg\scrollbar\arrowEmpty_ca.paa";
		arrowFull = "\A3\ui_f\data\gui\cfg\scrollbar\arrowFull_ca.paa";
		border = "\A3\ui_f\data\gui\cfg\scrollbar\border_ca.paa";
		shadow = 0;
		scrollSpeed = 0.06;
		width = 0;
		height = 0;
		autoScrollEnabled = 1;
		autoScrollSpeed = -1;
		autoScrollDelay = 5;
		autoScrollRewind = 0;
	};
};
class SIL_buttons2
{ 
	idc = -1; 
	type = SIL_CT_BUTTON ; 
	style = SIL_ST_CENTER; 
	font="PuristaMedium";
	sizeEx = 0.02; 
	colorText[] = { 0.21,0.26,0.24,0 }; 
	colorFocused[] = { 0, 0, 0, 0 }; // border color for focused state 
	colorDisabled[] = { 1, 0, 0, 0 }; // text color for disabled state 
	colorBackground[] = { 0.21,0.26,0.24,0.1 }; 
	colorBackgroundDisabled[] = { 0, 0, 0, 0 }; // background color for disabled state 
	colorBackgroundActive[] = { 1,1,1,0.05 }; // background color for active state 
	offsetX = 0; 
	offsetY = 0; 
	offsetPressedX = 0; 
	offsetPressedY = 0; 
	colorShadow[] = { 0, 0, 0, 0 };
	colorBorder[] = { 1, 1, 1, 0 }; 
	borderSize = 0; 
	soundEnter[] = { "", 0, 1 }; // no sound 
	soundPush[] = { "", 0.1, 1 }; 
	soundClick[] = { "", 0, 1 }; // no sound 
	soundEscape[] = { "", 0, 1 }; // no sound 
};
class SIL_buttons3
{ 
	idc = -1; 
	type = SIL_CT_BUTTON ; 
	style = SIL_ST_CENTER; 
	font="PuristaMedium";
	sizeEx = 0.02; 
	colorText[] = { 0.21,0.26,0.24,1 }; 
	colorFocused[] = { 0, 0, 0, 1 }; // border color for focused state 
	colorDisabled[] = { 1, 0, 0, 0 }; // text color for disabled state 
	colorBackground[] = { 0.21,0.26,0.24,0 }; 
	colorBackgroundDisabled[] = { 0, 0, 0, 0 }; // background color for disabled state 
	colorBackgroundActive[] = { 0,1,0,1 }; // background color for active state 
	offsetX = 0; 
	offsetY = 0; 
	offsetPressedX = 0; 
	offsetPressedY = 0; 
	colorShadow[] = { 0, 0, 0, 0 };
	colorBorder[] = { 1, 1, 1, 0 }; 
	borderSize = 0; 
	soundEnter[] = { "", 0, 1 }; // no sound 
	soundPush[] = { "", 0.1, 1 }; 
	soundClick[] = { "", 0, 1 }; // no sound 
	soundEscape[] = { "", 0, 1 }; // no sound 
};
class SIL_buttons4
{ 
	idc = -1; 
	type = SIL_CT_BUTTON ; 
	style = SIL_ST_CENTER; 
	font="PuristaMedium";
	sizeEx = 0.02; 
	colorText[] = { 0.9,0.9,0.9, 1 }; 
	colorFocused[] = { 0, 0, 0, 0 }; // border color for focused state 
	colorDisabled[] = { 1, 0, 0, 0 }; // text color for disabled state 
	colorBackground[] = { 0.3,0.3,0.3,0 }; 
	colorBackgroundDisabled[] = { 0, 0, 0, 1 }; // background color for disabled state 
	colorBackgroundActive[] = { 0.200,0.200,0.200,0 }; // background color for active state 
	offsetX = 0; 
	offsetY = 0; 
	offsetPressedX = 0; 
	offsetPressedY = 0; 
	colorShadow[] = { 0, 0, 0, 0 };
	colorBorder[] = { 1, 1, 1, 0 }; 
	borderSize = 0; 
	soundEnter[] = { "", 0, 1 }; // no sound 
	soundPush[] = { "", 0.1, 1 }; 
	soundClick[] = { "", 0, 1 }; // no sound 
	soundEscape[] = { "", 0, 1 }; // no sound 
};
class SIL_buttons5
{ 
	idc = -1; 
	type = SIL_CT_BUTTON ; 
	style = SIL_ST_CENTER; 
	font="PuristaMedium";
	sizeEx = 0.02; 
	colorText[] = { 0,0,0, 1 }; 
	colorFocused[] = { 0, 0, 0, 0 }; // border color for focused state 
	colorDisabled[] = { 1, 0, 0, 0 }; // text color for disabled state 
	colorBackground[] = { 0.5,0.5,0.5,0 }; 
	colorBackgroundDisabled[] = { 0, 0, 0, 0 }; // background color for disabled state 
	colorBackgroundActive[] = { 0.6,0.6,0.6,1 }; // background color for active state 
	//colorBackgroundActive[] = { 0.55,0.55,0.55,1 }; // background color for active state 
	offsetX = 0; 
	offsetY = 0; 
	offsetPressedX = 0; 
	offsetPressedY = 0; 
	colorShadow[] = { 0, 0, 0, 0 };
	colorBorder[] = { 1, 1, 1, 0 }; 
	borderSize = 0; 
	soundEnter[] = { "", 0, 1 }; // no sound 
	soundPush[] = { "", 0.1, 1 }; 
	soundClick[] = { "", 0, 1 }; // no sound 
	soundEscape[] = { "", 0, 1 }; // no sound 
};
class SIL_buttons6 
{ 
	idc = -1; 
	type = SIL_CT_BUTTON ; 
	style = SIL_ST_CENTER; 
	font="PuristaMedium";
	sizeEx = 0.02; 
	colorText[] = { 0.1,0.1,0.1, 1 }; 
	colorFocused[] = { 0, 0, 0, 1 }; // border color for focused state 
	colorDisabled[] = { 0.1,0.1,0.1, 0.2 }; // text color for disabled state 
	colorBackground[] = { 0.7, 0.7, 0.7, 0 }; 
	colorBackgroundDisabled[] = { 0.7, 0.7, 0.7, 0 }; // background color for disabled state 
	//colorBackgroundActive[] = { 0.1, 1, 0.05, 1 }; // background color for active state 
	colorBackgroundActive[] = { 0.1, 1, 0.05, 0 }; // background color for active state 
	offsetX = 0.003; 
	offsetY = 0.003; 
	offsetPressedX = 0.002; 
	offsetPressedY = 0.002; 
	colorShadow[] = { 0, 0, 0, 0 };
	colorBorder[] = { 1, 1, 1, 0 }; 
	borderSize = 0; 
	soundEnter[] = { "", 0, 1 }; // no sound 
	soundPush[] = { "", 0.1, 1 }; 
	soundClick[] = { "", 0, 1 }; // no sound 
	soundEscape[] = { "", 0, 1 }; // no sound 
};
class SIL_buttons7
{ 
	idc = -1; 
	type = SIL_CT_BUTTON ; 
	style = SIL_ST_CENTER; 
	font="PuristaMedium";
	sizeEx = 0.02; 
	colorText[] = { 0.9,0.9,0.9, 1 }; 
	colorFocused[] = { 0, 0, 0, 1 }; // border color for focused state 
	colorDisabled[] = { 0.9,0.9,0.9, 0.1 }; // text color for disabled state 
	//colorBackground[] = { 0.21,0.26,0.24,1 }; 
	colorBackground[] = { 0.20,0.20,0.20,0 }; 
	colorBackgroundDisabled[] = { 0.20,0.20,0.20,0 }; // background color for disabled state 
	colorBackgroundActive[] = { 0.9, 0.5, 0.05, 0 }; // background color for active state 
	offsetX = 0; 
	offsetY = 0; 
	offsetPressedX = 0; 
	offsetPressedY = 0; 
	colorShadow[] = { 0, 0, 0, 0 };
	colorBorder[] = { 1, 1, 1, 0 }; 
	borderSize = 0; 
	soundEnter[] = { "", 0, 1 }; // no sound 
	soundPush[] = { "", 0.1, 1 }; 
	soundClick[] = { "", 0, 1 }; // no sound 
	soundEscape[] = { "", 0, 1 }; // no sound 
};
class SIL_combo
{	
	idc = -1;
	type = CT_COMBO;
	style = ST_LEFT; 
	colorSelect[] = {0.9,0.9,0.9, 1 };
	colorSelectBackground[] = {0.9,0.9,0.9,0.1}; 
	colorText[] = { 0.9,0.9,0.9, 1 };
	colorScrollbar[] = {0, 0, 0, 1};
	colorBackground[] = { 0, 0, 0, 0.7 };
	colorBorder[] = {0, 0, 0, 1};
	colorShadow[] = {0, 0, 0, 1};
	soundSelect[] = { "", 0, 1 };
	soundExpand[] = { "", 0, 1 };
	soundCollapse[] = { "", 0, 1 };
	colorDisabled[] =  {0.9,0.9,0.9, 1};
	colorSelection[] = {0.5, 0.5, 0.5, 1};	
	borderSize = 0;
	font = "PuristaMedium";
	sizeEx = 0.02; 
	rowHeight = 0.025;
	wholeHeight = 10 * 0.025; // 3 lines to display + 1 line of the unelapsed control 
	text = "";
	maxHistoryDelay = 0;
	default = true;
	
	x = 0; y = 0;
	w = 0; h = 0;
	
		thumb = "#(argb,8,8,3)color(1,1,1,1)";
		arrowEmpty = "#(argb,8,8,3)color(1,1,1,1)";
		arrowFull = "#(argb,8,8,3)color(1,1,1,1)";
		border = "#(argb,8,8,3)color(1,1,1,1)";
	
	autoScrollSpeed = -1;
	autoScrollDelay = 5;
	autoScrollRewind = 0;

	class ScrollBar 
	{
		color[] = {1, 1, 1, 0.6};
		colorActive[] = {1, 1, 1, 1};
		colorDisabled[] = {1, 1, 1, 0.3};
		thumb = "#(argb,8,8,3)color(1,1,1,1)";
		arrowEmpty = "#(argb,8,8,3)color(1,1,1,1)";
		arrowFull = "#(argb,8,8,3)color(1,1,1,1)";
		border = "#(argb,8,8,3)color(1,1,1,1)";
	};
};
class SIL_Map 
{
	access = 0;
	alphaFadeEndScale = 0.4;
	alphaFadeStartScale = 0.35;
	colorBackground[] = {0.969,0.957,0.949,1};
	colorCountlines[] = {0.572,0.354,0.188,0.25};
	colorCountlinesWater[] = {0.491,0.577,0.702,0.3};
	colorForest[] = {0.624,0.78,0.388,0.5};
	colorForestBorder[] = {0,0,0,0};
	colorGrid[] = {0.1,0.1,0.1,0.6};
	colorGridMap[] = {0.1,0.1,0.1,0.6};
	colorInactive[] = {1,1,1,0.5};
	colorLevels[] = {0.286,0.177,0.094,0.5};
	colorMainCountlines[] = {0.572,0.354,0.188,0.5};
	colorMainCountlinesWater[] = {0.491,0.577,0.702,0.6};
	colorMainRoads[] = {0.9,0.5,0.3,1};
	colorMainRoadsFill[] = {1,0.6,0.4,1};
	colorNames[] = {0.1,0.1,0.1,0.9};
	colorOutside[] = {0,0,0,1};
	colorPowerLines[] = {0.1,0.1,0.1,1};
	colorRailWay[] = {0.8,0.2,0,1};
	colorRoads[] = {0.7,0.7,0.7,1};
	colorRoadsFill[] = {1,1,1,1};
	colorRocks[] = {0,0,0,0.3};
	colorRocksBorder[] = {0,0,0,0};
	colorSea[] = {0.467,0.631,0.851,0.5};
	colorText[] = {0,0,0,1};
	colorTracks[] = {0.84,0.76,0.65,0.15};
	colorTracksFill[] = {0.84,0.76,0.65,1};
	font = "TahomaB";
	fontGrid = "TahomaB";
	fontInfo = "PuristaMedium";
	fontLabel = "PuristaMedium";
	fontLevel = "TahomaB";
	fontNames = "PuristaMedium";
	fontUnits = "TahomaB";
	h = "SafeZoneH - 1.5 * 					(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
	maxSatelliteAlpha = 0.85;
	moveOnEdges = 1;
	ptsPerSquareCLn = 10;
	ptsPerSquareCost = 10;
	ptsPerSquareExp = 10;
	ptsPerSquareFor = 9;
	ptsPerSquareForEdge = 9;
	ptsPerSquareObj = 9;
	ptsPerSquareRoad = 6;
	ptsPerSquareSea = 5;
	ptsPerSquareTxt = 3;
	scaleDefault = 0.16;
	scaleMax = 1;
	scaleMin = 0.001;
	shadow = 0;
	showCountourInterval = 0;
	sizeEx = 0.04;
	sizeExGrid = 0.02;
	sizeExInfo = "(			(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
	sizeExLabel = "(			(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
	sizeExLevel = 0.02;
	sizeExNames = "(			(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8) * 2";
	sizeExUnits = "(			(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
	stickX[] = {0.2,["Gamma",1,1.5]};
	stickY[] = {0.2,["Gamma",1,1.5]};
	style = 48;
	text = "#(argb,8,8,3)color(1,1,1,1)";
	type = 101;
	w = "SafeZoneWAbs";
	x = "SafeZoneXAbs";
	y = "SafeZoneY + 1.5 * 					(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
	class ActiveMarker
	{
		color[] = {0.3,0.1,0.9,1};
		size = 50;
	};
	class Bunker
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\bunker_ca.paa";
		importance = "1.5 * 14 * 0.05";
		size = 14;
	};
	class Bush
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0.45,0.64,0.33,0.4};
		icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
		importance = "0.2 * 14 * 0.05 * 0.05";
		size = "14/2";
	};
	class BusStop
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\busstop_CA.paa";
		importance = 1;
		size = 24;
	};
	class Chapel
	{
		coefMax = 4;
		coefMin = 0.85;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\Chapel_CA.paa";
		importance = 1;
		size = 24;
	};
	class Church
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\church_CA.paa";
		importance = 1;
		size = 24;
	};
	class Command
	{
		coefMax = 1;
		coefMin = 1;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\waypoint_ca.paa";
		importance =1;
		size = 18;
	};
	class Cross
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\Cross_CA.paa";
		importance = 1;
		size = 24;
	};
	class CustomMark
	{
		coefMax = 1;
		coefMin = 1;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\custommark_ca.paa";
		importance = 1;
		size = 24;
	};
	class Fortress
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\bunker_ca.paa";
		importance = "2 * 16 * 0.05";
		size = 16;
	};
	class Fountain
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\fountain_ca.paa";
		importance = "1 * 12 * 0.05";
		size = 11;
	};
	class Fuelstation
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\fuelstation_CA.paa";
		importance = 1;
		size = 24;
	};
	class Hospital
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\hospital_CA.paa";
		importance = 1;
		size = 24;
	};
	class Legend
	{
		color[] = {0,0,0,1};
		colorBackground[] = {1,1,1,0.5};
		font = "PuristaMedium";
		h = "3.5 * 					(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
		sizeEx = "(			(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25) * 0.8)";
		w = "10 * 					(			((safezoneW / safezoneH) min 1.2) / 40)";
		x = "SafeZoneX + 					(			((safezoneW / safezoneH) min 1.2) / 40)";
		y = "SafeZoneY + safezoneH - 4.5 * 					(			(			((safezoneW / safezoneH) min 1.2) / 1.2) / 25)";
	};
	class Lighthouse
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\lighthouse_CA.paa";
		importance = 1;
		size = 24;
	};
	class power
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\power_CA.paa";
		importance = 1;
		size = 24;
	};
	class powersolar
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\powersolar_CA.paa";
		importance = 1;
		size = 24;
	};
	class powerwind
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\powerwind_CA.paa";
		importance = 1;
		size = 24;
	};
	class powerwave
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\powerwave_CA.paa";
		importance = 1;
		size = 24;
	};
	class Quay
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\quay_CA.paa";
		importance = 1;
		size = 24;
	};
	class Rock
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0.1,0.1,0.1,0.8};
		icon = "\A3\ui_f\data\map\mapcontrol\rock_ca.paa";
		importance = "0.5 * 12 * 0.05";
		size = 12;
	};
	class Ruin
	{
		coefMax = 4;
		coefMin = 1;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\ruin_ca.paa";
		importance = "1.2 * 16 * 0.05";
		size = 16;
	};
	class shipwreck
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\shipwreck_CA.paa";
		importance = 1;
		size = 24;
	};
	class SmallTree
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0.45,0.64,0.33,0.4};
		icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
		importance = "0.6 * 12 * 0.05";
		size = 12;
	};
	class Stack
	{
		coefMax = 4;
		coefMin = 0.9;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\stack_ca.paa";
		importance = "2 * 16 * 0.05";
		size = 20;
	};
	class Task
	{
		coefMax = 1;
		coefMin = 1;
		color[] = {"(profilenamespace getvariable ['IGUI_TEXT_RGB_R',0])","(profilenamespace getvariable ['IGUI_TEXT_RGB_G',1])","(profilenamespace getvariable ['IGUI_TEXT_RGB_B',1])","(profilenamespace getvariable ['IGUI_TEXT_RGB_A',0.8])"};
		colorCanceled[] = {0.7,0.7,0.7,1};
		colorCreated[] = {1,1,1,1};
		colorDone[] = {0.7,1,0.3,1};
		colorFailed[] = {1,0.3,0.2,1};
		icon = "\A3\ui_f\data\map\mapcontrol\taskIcon_CA.paa";
		iconCanceled = "\A3\ui_f\data\map\mapcontrol\taskIconCanceled_CA.paa";
		iconCreated = "\A3\ui_f\data\map\mapcontrol\taskIconCreated_CA.paa";
		iconDone = "\A3\ui_f\data\map\mapcontrol\taskIconDone_CA.paa";
		iconFailed = "\A3\ui_f\data\map\mapcontrol\taskIconFailed_CA.paa";
		importance = 1;
		size = 27;
	};
	class Tourism
	{
		coefMax = 4;
		coefMin = 0.7;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\tourism_ca.paa";
		importance = "1 * 16 * 0.05";
		size = 16;
	};
	class Transmitter
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\transmitter_CA.paa";
		importance = 1;
		size = 24;
	};
	class Tree
	{
		coefMax = 4;
		coefMin = 0.25;
		color[] = {0.45,0.64,0.33,0.4};
		icon = "\A3\ui_f\data\map\mapcontrol\bush_ca.paa";
		importance = "0.9 * 16 * 0.05";
		size = 12;
	};
	class ViewTower
	{
		coefMax = 4;
		coefMin = 0.5;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\viewtower_ca.paa";
		importance = "2.5 * 16 * 0.05";
		size = 16;
	};
	class Watertower
	{
		coefMax = 1;
		coefMin = 0.85;
		color[] = {1,1,1,1};
		icon = "\A3\ui_f\data\map\mapcontrol\watertower_CA.paa";
		importance = 1;
		size = 24;
	};
	class Waypoint
	{
		coefMax = 1;
		coefMin = 1;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\waypoint_ca.paa";
		importance = 1;
		size = 24;
	};
	class WaypointCompleted
	{
		coefMax = 1;
		coefMin = 1;
		color[] = {0,0,0,1};
		icon = "\A3\ui_f\data\map\mapcontrol\waypointCompleted_ca.paa";
		importance = 1;
		size = 24;
	};
};