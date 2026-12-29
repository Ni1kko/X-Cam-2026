//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	[
			"_mode","_array","_DefinitionName",
			"_ButtonId1","_ToolTipText1","_ButtonText1","_lButtonVariable1","_lButtonFunction1","_rButtonVariable1","_rButtonFunction1","_MouseButtonAction1","_DirectInputValue1","_ListCaption1",
			"_ButtonId2","_ToolTipText2","_ButtonText2","_lButtonVariable2","_lButtonFunction2","_rButtonVariable2","_rButtonFunction2","_MouseButtonAction2","_DirectInputValue2","_ListCaption2",
			"_ButtonId3","_ToolTipText3","_ButtonText3","_lButtonVariable3","_lButtonFunction3","_rButtonVariable3","_rButtonFunction3","_MouseButtonAction3","_DirectInputValue3","_ListCaption3",
			"_ButtonId4","_ToolTipText4","_ButtonText4","_lButtonVariable4","_lButtonFunction4","_rButtonVariable4","_rButtonFunction4","_MouseButtonAction4","_DirectInputValue4","_ListCaption4",
			"_ButtonId5","_ToolTipText5","_ButtonText5","_lButtonVariable5","_lButtonFunction5","_rButtonVariable5","_rButtonFunction5","_MouseButtonAction5","_DirectInputValue5","_ListCaption5",
			"_ButtonId6","_ToolTipText6","_ButtonText6","_lButtonVariable6","_lButtonFunction6","_rButtonVariable6","_rButtonFunction6","_MouseButtonAction6","_DirectInputValue6","_ListCaption6",
			"_ButtonId7","_ToolTipText7","_ButtonText7","_lButtonVariable7","_lButtonFunction7","_rButtonVariable7","_rButtonFunction7","_MouseButtonAction7","_DirectInputValue7","_ListCaption7",
			"_ButtonId8","_ToolTipText8","_ButtonText8","_lButtonVariable8","_lButtonFunction8","_rButtonVariable8","_rButtonFunction8","_MouseButtonAction8","_DirectInputValue8","_ListCaption8"
		];

_mode = _this select 0;_array = [];

switch (_mode) do
{
//-------------------------------------------------------------------------------------------------------------------------
	case 0:
	{
		_DefinitionName		=	"Default Definition";
		
		_ButtonId1				=	3024;
		_ToolTipText1			=	"Shows different data of the selected unit";
		_ButtonText1			=	["Dat"];
		_lButtonVariable1		=	[{xCam_Data_Type = 0}];
		_lButtonFunction1		=	[];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListCaption1			=	" Data:";
		
		_ButtonId2				=	3025;
		_ToolTipText2			=	"Shows all weapons of the selected unit";
		_ButtonText2			=	["Wea"];
		_lButtonVariable2		=	[{xCam_Data_Type = 1}];
		_lButtonFunction2		=	[{[0] execVM "\xCam\xCam\data\Scripts\xCam_Show_Content.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListCaption2			=	" Weapons:";
		
		_ButtonId3				=	3026;
		_ToolTipText3			=	"Shows all magazines of the selected unit";
		_ButtonText3			=	["Mag"];
		_lButtonVariable3		=	[{xCam_Data_Type = 2}];
		_lButtonFunction3		=	[{[1] execVM "\xCam\xCam\data\Scripts\xCam_Show_Content.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListCaption3			=	" Magazines:";
		
		_ButtonId4				=	3027;
		_ToolTipText4			=	"Shows all weapon items of the selected unit";
		_ButtonText4			=	["Ite"];
		_lButtonVariable4		=	[{xCam_Data_Type = 3}];
		_lButtonFunction4		=	[{[2] execVM "\xCam\xCam\data\Scripts\xCam_Show_Content.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListCaption4			=	" Weapon items:";
		
		_ButtonId5				=	3028;
		_ToolTipText5			=	"Shows all waypoints of the selected group";
		_ButtonText5			=	["Way"];
		_lButtonVariable5		=	[{xCam_Data_Type = 4}];
		_lButtonFunction5		=	[{[3] execVM "\xCam\xCam\data\Scripts\xCam_Show_Content.sqf"}];
		_rButtonVariable5		=	[];
		_rButtonFunction5		=	[];
		_MouseButtonAction5		=	[false,0];
		_DirectInputValue5		=	[];
		_ListCaption5			=	" Waypoints:";
		
		_ButtonId6				=	3029;
		_ToolTipText6			=	"Not defined";
		_ButtonText6			=	[""];
		_lButtonVariable6		=	[{xCam_Data_Type = 5}];
		_lButtonFunction6		=	[];
		_rButtonVariable6		=	[];
		_rButtonFunction6		=	[];
		_MouseButtonAction6		=	[false,0];
		_DirectInputValue6		=	[];
		_ListCaption6			=	" ";
		
		_ButtonId7				=	3030;
		_ToolTipText7			=	"Not defined";
		_ButtonText7			=	[""];
		_lButtonVariable7		=	[{xCam_Data_Type = 6}];
		_lButtonFunction7		=	[];
		_rButtonVariable7		=	[];
		_rButtonFunction7		=	[];
		_MouseButtonAction7		=	[false,0];
		_DirectInputValue7		=	[];
		_ListCaption7			=	" ";
		
		_ButtonId8				=	3031;
		_ToolTipText8			=	"Not defined";
		_ButtonText8			=	[""];
		_lButtonVariable8		=	[{xCam_Data_Type = 7}];
		_lButtonFunction8		=	[];
		_rButtonVariable8		=	[];
		_rButtonFunction8		=	[];
		_MouseButtonAction8		=	[false,0];
		_DirectInputValue8		=	[];
		_ListCaption8			=	" ";
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 1:
	{
		_DefinitionName		=	"Add Item Definition";
		
		_ButtonId1				=	3024;
		_ToolTipText1			=	"Shows different data of the selected unit";
		_ButtonText1			=	["Dat"];
		_lButtonVariable1		=	[{xCam_Data_Type = 0}];
		_lButtonFunction1		=	[];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListCaption1			=	" Data:";
		
		_ButtonId2				=	3025;
		_ToolTipText2			=	"Adds a primary weapon to the selected unit";
		_ButtonText2			=	["aWea"];
		_lButtonVariable2		=	[{xCam_Data_Type = 0}];
		_lButtonFunction2		=	[{[_value] execVM "\xCam\xCam\data\User\Sil_Add_Weapon.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListCaption2			=	["STRING","[0] call Sil_fListWeapons",{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {primaryWeapon xCam_Unit_Temp} else {primaryWeapon xCam_Unit_Selected}}];
		
		_ButtonId3				=	3026;
		_ToolTipText3			=	"Adds magazines to the selected unit";
		_ButtonText3			=	["aMag"];
		_lButtonVariable3		=	[{xCam_Data_Type = 0}];
		_lButtonFunction3		=	[];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListCaption3			=	"";
		
		_ButtonId4				=	3027;
		_ToolTipText4			=	"Not defined";
		_ButtonText4			=	[""];
		_lButtonVariable4		=	[{xCam_Data_Type = 0}];
		_lButtonFunction4		=	[];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListCaption4			=	"";
		
		_ButtonId5				=	3028;
		_ToolTipText5			=	"Not defined";
		_ButtonText5			=	[""];
		_lButtonVariable5		=	[{xCam_Data_Type = 0}];
		_lButtonFunction5		=	[];
		_rButtonVariable5		=	[];
		_rButtonFunction5		=	[];
		_MouseButtonAction5		=	[false,0];
		_DirectInputValue5		=	[];
		_ListCaption5			=	"";
		
		_ButtonId6				=	3029;
		_ToolTipText6			=	"Not defined";
		_ButtonText6			=	[""];
		_lButtonVariable6		=	[{xCam_Data_Type = 0}];
		_lButtonFunction6		=	[];
		_rButtonVariable6		=	[];
		_rButtonFunction6		=	[];
		_MouseButtonAction6		=	[false,0];
		_DirectInputValue6		=	[];
		_ListCaption6			=	"";
		
		_ButtonId7				=	3030;
		_ToolTipText7			=	"Not defined";
		_ButtonText7			=	[""];
		_lButtonVariable7		=	[{xCam_Data_Type = 0}];
		_lButtonFunction7		=	[];
		_rButtonVariable7		=	[];
		_rButtonFunction7		=	[];
		_MouseButtonAction7		=	[false,0];
		_DirectInputValue7		=	[];
		_ListCaption7			=	"";
		
		_ButtonId8				=	3031;
		_ToolTipText8			=	"Not defined";
		_ButtonText8			=	[""];
		_lButtonVariable8		=	[{xCam_Data_Type = 0}];
		_lButtonFunction8		=	[];
		_rButtonVariable8		=	[];
		_rButtonFunction8		=	[];
		_MouseButtonAction8		=	[false,0];
		_DirectInputValue8		=	[];
		_ListCaption8			=	"";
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
					[[_ToolTipText1,_ButtonId1],_ButtonText1,_lButtonVariable1,_lButtonFunction1,_rButtonVariable1,_rButtonFunction1,_MouseButtonAction1,_DirectInputValue1,_ListCaption1],
					[[_ToolTipText2,_ButtonId2],_ButtonText2,_lButtonVariable2,_lButtonFunction2,_rButtonVariable2,_rButtonFunction2,_MouseButtonAction2,_DirectInputValue2,_ListCaption2],
					[[_ToolTipText3,_ButtonId3],_ButtonText3,_lButtonVariable3,_lButtonFunction3,_rButtonVariable3,_rButtonFunction3,_MouseButtonAction3,_DirectInputValue3,_ListCaption3],
					[[_ToolTipText4,_ButtonId4],_ButtonText4,_lButtonVariable4,_lButtonFunction4,_rButtonVariable4,_rButtonFunction4,_MouseButtonAction4,_DirectInputValue4,_ListCaption4],
					[[_ToolTipText5,_ButtonId5],_ButtonText5,_lButtonVariable5,_lButtonFunction5,_rButtonVariable5,_rButtonFunction5,_MouseButtonAction5,_DirectInputValue5,_ListCaption5],
					[[_ToolTipText6,_ButtonId6],_ButtonText6,_lButtonVariable6,_lButtonFunction6,_rButtonVariable6,_rButtonFunction6,_MouseButtonAction6,_DirectInputValue6,_ListCaption6],
					[[_ToolTipText7,_ButtonId7],_ButtonText7,_lButtonVariable7,_lButtonFunction7,_rButtonVariable7,_rButtonFunction7,_MouseButtonAction7,_DirectInputValue7,_ListCaption7],
					[[_ToolTipText8,_ButtonId8],_ButtonText8,_lButtonVariable8,_lButtonFunction8,_rButtonVariable8,_rButtonFunction8,_MouseButtonAction8,_DirectInputValue8,_ListCaption8]
				];
};
_array