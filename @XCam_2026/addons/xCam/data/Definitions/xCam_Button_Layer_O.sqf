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
			"_ButtonId4","_ToolTipText4","_ButtonText4","_lButtonVariable4","_lButtonFunction4","_rButtonVariable4","_rButtonFunction4","_MouseButtonAction4","_DirectInputValue4","_ListSelectionValue4"
		];

_mode = _this select 0;_array = [];

switch (_mode) do
{
//-------------------------------------------------------------------------------------------------------------------------
	case 0:
	{
		_DefinitionName		=	"Definition Projects";
		
		_ButtonId1				=	3150;
		_ToolTipText1			=	"Create new project";
		_ButtonText1			=	["nPro"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_New_Project.sqf"}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	["STRING",["[_value,0] call xCam_fAllowedName"],"Please enter a valid project name","xCam_All_Projects"];
		_ListSelectionValue1	=	[];
		
		_ButtonId2				=	3151;
		_ToolTipText2			=	"Load saved project";
		_ButtonText2			=	["lPro"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Load_Project.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		//_ListSelectionValue2	=	["STRING",["xCam_All_Projects"] call xCam_fSwitchArray,0];
		_ListSelectionValue2	=	["STRING","xCam_All_Projects",0];
		
		_ButtonId3				=	3152;
		_ToolTipText3			=	"Save current project";
		_ButtonText3			=	["sPro"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Save_Project.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	["STRING","xCam_Active_Projects",{xCam_Cur_Pro_Name}];
		
		_ButtonId4				=	3153;
		_ToolTipText4			=	"Unload active project";
		_ButtonText4			=	["uPro"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Unload_Project.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	["STRING","xCam_Active_Projects",{xCam_Cur_Pro_Name}];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 1:
	{
		_DefinitionName		=	"Definition Miscellaneous";
		
		_ButtonId1				=	3150;
		_ToolTipText1			=	"Delete saved project";
		_ButtonText1			=	["DSP"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Delete_Project.sqf"}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	["STRING","xCam_All_Projects",0];
		
		_ButtonId2				=	3151;
		_ToolTipText2			=	"Delete all objects";
		_ButtonText2			=	["DAO"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Delete_Objects.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	["STRING",["Delete all objects","Delete type objects"],0];
		
		_ButtonId3				=	3152;
		_ToolTipText3			=	"Replace all objects";
		_ButtonText3			=	["RAO"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{[_value,0] execVM "\xCam\xCam\data\Scripts\xCam_Replace_Objects.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	["STRING",["Replace all objects","Replace type objects"],0];
		
		_ButtonId4				=	3153;
		_ToolTipText4			=	"Not defined";
		_ButtonText4			=	[""];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 2:
	{
		_DefinitionName		=	"Definition Marker";
		
		_ButtonId1				=	3150;
		_ToolTipText1			=	"Create object markers";
		_ButtonText1			=	["cMark"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{[_value,0] execVM "\xCam\xCam\data\Scripts\xCam_Create_Marker.sqf"}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	["STRING",["ColorBlack","ColorRed","ColorGreen","ColorBlue","ColorYellow","ColorOrange","ColorWhite","ColorPink","ColorBrown","ColorKhaki"],0];
		
		_ButtonId2				=	3151;
		_ToolTipText2			=	"Delete object markers";
		_ButtonText2			=	["dMark"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{[0] execVM "\xCam\xCam\data\Scripts\xCam_Delete_Marker.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	[];
		
		_ButtonId3				=	3152;
		_ToolTipText3			=	"Not defined";
		_ButtonText3			=	[""];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	[];
		
		_ButtonId4				=	3153;
		_ToolTipText4			=	"Not defined";
		_ButtonText4			=	[""];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 3:
	{
		_DefinitionName		=	"Definition File";
		
		_ButtonId1				=	3150;
		_ToolTipText1			=	"Create mission file from current project";
		_ButtonText1			=	["CMF"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{[] execVM "\xCam\xCam\data\Scripts\xCam_Create_mission.sqf"}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	[];
		
		_ButtonId2				=	3151;
		_ToolTipText2			=	"Create script file from current project";
		_ButtonText2			=	["CSF"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{[] execVM "\xCam\xCam\data\Scripts\xCam_Create_Script.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	[];
		
		_ButtonId3				=	3152;
		_ToolTipText3			=	"Create TerrainBuilder file from current project";
		_ButtonText3			=	["CBF"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{[] execVM "\xCam\xCam\data\Scripts\xCam_Create_Visitor.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	[];
		
		_ButtonId4				=	3153;
		_ToolTipText4			=	"Create typeof files from current project";
		_ButtonText4			=	["CTF"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{[] execVM "\xCam\xCam\data\Scripts\xCam_Create_Typeof.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 4:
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
					[[_ToolTipText4,_ButtonId4],_ButtonText4,_lButtonVariable4,_lButtonFunction4,_rButtonVariable4,_rButtonFunction4,_MouseButtonAction4,_DirectInputValue4,_ListSelectionValue4]
				];
};
_array