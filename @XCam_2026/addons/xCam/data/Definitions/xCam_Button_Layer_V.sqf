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
		_DefinitionName		=	"Definition Simulation";
		
		_ButtonId1				=	3050;
		_ToolTipText1			=	"Enable simulation this";
		_ButtonText1			=	["EST"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{[0] execVM "\xCam\xCam\data\Scripts\xCam_Set_Simulation.sqf"}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	[];
		
		_ButtonId2				=	3051;
		_ToolTipText2			=	"Disable simulation this";
		_ButtonText2			=	["DST"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{[1] execVM "\xCam\xCam\data\Scripts\xCam_Set_Simulation.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	[];
		
		_ButtonId3				=	3052;
		_ToolTipText3			=	"Enable simulation all";
		_ButtonText3			=	["ESA"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{[2] execVM "\xCam\xCam\data\Scripts\xCam_Set_Simulation.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	[];
		
		_ButtonId4				=	3053;
		_ToolTipText4			=	"Disable simulation all";
		_ButtonText4			=	["DSA"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{[3] execVM "\xCam\xCam\data\Scripts\xCam_Set_Simulation.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 1:
	{
		_DefinitionName		=	"Definition Vehicles";
		
		_ButtonId1				=	3050;
		_ToolTipText1			=	"Delete vehicles";
		_ButtonText1			=	["dVeh"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Delete_Vehicles.sqf"}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	["STRING",["Delete single vehicle","Delete all vehicles","Delete type vehicles"],0];
		
		_ButtonId2				=	3051;
		_ToolTipText2			=	"Copy vehicles";
		_ButtonText2			=	["cVeh"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{[_value] execVM "\xCam\xCam\data\Scripts\xCam_Copy_Vehicles.sqf"}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	["STRING",["Copy single vehicle","Copy all vehicles","Copy type vehicles"],0];
		
		_ButtonId3				=	3052;
		_ToolTipText3			=	"Create vehicle markers";
		_ButtonText3			=	["cMark"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{[_value,1] execVM "\xCam\xCam\data\Scripts\xCam_Create_Marker.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	["STRING",["ColorBlack","ColorRed","ColorGreen","ColorBlue","ColorYellow","ColorOrange","ColorWhite","ColorPink","ColorBrown","ColorKhaki"],0];
		
		_ButtonId4				=	3053;
		_ToolTipText4			=	"Delete vehicle markers";
		_ButtonText4			=	["dMark"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{[1] execVM "\xCam\xCam\data\Scripts\xCam_Delete_Marker.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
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
					[[_ToolTipText4,_ButtonId4],_ButtonText4,_lButtonVariable4,_lButtonFunction4,_rButtonVariable4,_rButtonFunction4,_MouseButtonAction4,_DirectInputValue4,_ListSelectionValue4]
				];
};
_array