//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	[
			"_mode","_array","_DefinitionName",
			"_ButtonId1","_ToolTipText1","_ButtonText1","_lButtonVariable1","_lButtonFunction1","_rButtonVariable1","_rButtonFunction1","_MouseButtonAction1","_DirectInputValue1","_ListSelectionValue1",
			"_ButtonId2","_ToolTipText2","_ButtonText2","_lButtonVariable2","_lButtonFunction2","_rButtonVariable2","_rButtonFunction2","_MouseButtonAction2","_DirectInputValue2","_ListSelectionValue2",
			"_ButtonId3","_ToolTipText3","_ButtonText3","_lButtonVariable3","_lButtonFunction3","_rButtonVariable3","_rButtonFunction3","_MouseButtonAction3","_DirectInputValue3","_ListSelectionValue3",
			"_ButtonId4","_ToolTipText4","_ButtonText4","_lButtonVariable4","_lButtonFunction4","_rButtonVariable4","_rButtonFunction4","_MouseButtonAction4","_DirectInputValue4","_ListSelectionValue4",
			"_ButtonId5","_ToolTipText5","_ButtonText5","_lButtonVariable5","_lButtonFunction5","_rButtonVariable5","_rButtonFunction5","_MouseButtonAction5","_DirectInputValue5","_ListSelectionValue5",
			"_ButtonId6","_ToolTipText6","_ButtonText6","_lButtonVariable6","_lButtonFunction6","_rButtonVariable6","_rButtonFunction6","_MouseButtonAction6","_DirectInputValue6","_ListSelectionValue6",
			"_ButtonId7","_ToolTipText7","_ButtonText7","_lButtonVariable7","_lButtonFunction7","_rButtonVariable7","_rButtonFunction7","_MouseButtonAction7","_DirectInputValue7","_ListSelectionValue7",
			"_ButtonId8","_ToolTipText8","_ButtonText8","_lButtonVariable8","_lButtonFunction8","_rButtonVariable8","_rButtonFunction8","_MouseButtonAction8","_DirectInputValue8","_ListSelectionValue8"
		];

_mode = _this select 0;_array = [];

switch (_mode) do
{
//-------------------------------------------------------------------------------------------------------------------------
	case 0:
	{
		_DefinitionName			=	"Default Definition";
		
		_ButtonId1				=	3005;
		_ToolTipText1			=	"LMB = Load All units / load only DAC units / load only Editor units | RMB = Refresh list";
		_ButtonText1			=	["All","DAC","ED"];
		_lButtonVariable1		=	[{xCam_Unit_Mode = 0;xCam_Unit_Side = 0},{xCam_Unit_Mode = 1;xCam_Unit_Side = 0},{xCam_Unit_Mode = 2;xCam_Unit_Side = 0}];
		_lButtonFunction1		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable1		=	[{xCam_Unit_Side = 0}];
		_rButtonFunction1		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	[];
		
		_ButtonId2				=	3006;
		_ToolTipText2			=	"Load West units only";
		_ButtonText2			=	["W"];
		_lButtonVariable2		=	[{xCam_Unit_Side = 1}];
		_lButtonFunction2		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	[];
		
		_ButtonId3				=	3007;
		_ToolTipText3			=	"Load East units only";
		_ButtonText3			=	["E"];
		_lButtonVariable3		=	[{xCam_Unit_Side = 2}];
		_lButtonFunction3		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	[];
		
		_ButtonId4				=	3008;
		_ToolTipText4			=	"Load Resistance units only";
		_ButtonText4			=	["R"];
		_lButtonVariable4		=	[{xCam_Unit_Side = 3}];
		_lButtonFunction4		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
		
		_ButtonId5				=	3009;
		_ToolTipText5			=	"Load Civilian units only";
		_ButtonText5			=	["C"];
		_lButtonVariable5		=	[{xCam_Unit_Side = 4}];
		_lButtonFunction5		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable5		=	[];
		_rButtonFunction5		=	[];
		_MouseButtonAction5		=	[false,0];
		_DirectInputValue5		=	[];
		_ListSelectionValue5	=	[];
		
		_ButtonId6				=	3010;
		_ToolTipText6			=	"Load empty vehicles only";
		_ButtonText6			=	["V"];
		_lButtonVariable6		=	[{xCam_Unit_Side = 5}];
		_lButtonFunction6		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable6		=	[];
		_rButtonFunction6		=	[];
		_MouseButtonAction6		=	[false,0];
		_DirectInputValue6		=	[];
		_ListSelectionValue6	=	[];
		
		_ButtonId7				=	3011;
		_ToolTipText7			=	"Load Logic units only";
		_ButtonText7			=	["L"];
		_lButtonVariable7		=	[{xCam_Unit_Side = 6}];
		_lButtonFunction7		=	[{[xCam_Unit_Side] execVM "\xCam\xCam\data\Scripts\xCam_Load_Units.sqf"}];
		_rButtonVariable7		=	[];
		_rButtonFunction7		=	[];
		_MouseButtonAction7		=	[false,0];
		_DirectInputValue7		=	[];
		_ListSelectionValue7	=	[];
		
		_ButtonId8				=	3020;
		_ToolTipText8			=	"Not defined";
		_ButtonText8			=	[" "];
		_lButtonVariable8		=	[];
		_lButtonFunction8		=	[];
		_rButtonVariable8		=	[];
		_rButtonFunction8		=	[];
		_MouseButtonAction8		=	[false,0];
		_DirectInputValue8		=	[];
		_ListSelectionValue8	=	[];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 1:
	{
		_array = [0];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 2:
	{
		_array = [0];
	};
//-------------------------------------------------------------------------------------------------------------------------
	Default {_array = [0]};
};
if(count _array == 1) then
{
	_array = [];
}
else
{
	_array	=	[
					_DefinitionName,
					[[_ToolTipText1,_ButtonId1],_ButtonText1,_lButtonVariable1,_lButtonFunction1,_rButtonVariable1,_rButtonFunction1,_MouseButtonAction1,_DirectInputValue1,_ListSelectionValue1],
					[[_ToolTipText2,_ButtonId2],_ButtonText2,_lButtonVariable2,_lButtonFunction2,_rButtonVariable2,_rButtonFunction2,_MouseButtonAction2,_DirectInputValue2,_ListSelectionValue2],
					[[_ToolTipText3,_ButtonId3],_ButtonText3,_lButtonVariable3,_lButtonFunction3,_rButtonVariable3,_rButtonFunction3,_MouseButtonAction3,_DirectInputValue3,_ListSelectionValue3],
					[[_ToolTipText4,_ButtonId4],_ButtonText4,_lButtonVariable4,_lButtonFunction4,_rButtonVariable4,_rButtonFunction4,_MouseButtonAction4,_DirectInputValue4,_ListSelectionValue4],
					[[_ToolTipText5,_ButtonId5],_ButtonText5,_lButtonVariable5,_lButtonFunction5,_rButtonVariable5,_rButtonFunction5,_MouseButtonAction5,_DirectInputValue5,_ListSelectionValue5],
					[[_ToolTipText6,_ButtonId6],_ButtonText6,_lButtonVariable6,_lButtonFunction6,_rButtonVariable6,_rButtonFunction6,_MouseButtonAction6,_DirectInputValue6,_ListSelectionValue6],
					[[_ToolTipText7,_ButtonId7],_ButtonText7,_lButtonVariable7,_lButtonFunction7,_rButtonVariable7,_rButtonFunction7,_MouseButtonAction7,_DirectInputValue7,_ListSelectionValue7],
					[[_ToolTipText8,_ButtonId8],_ButtonText8,_lButtonVariable8,_lButtonFunction8,_rButtonVariable8,_rButtonFunction8,_MouseButtonAction8,_DirectInputValue8,_ListSelectionValue8]
				];
};
_array