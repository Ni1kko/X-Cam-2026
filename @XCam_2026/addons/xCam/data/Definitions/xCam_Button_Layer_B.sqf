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
		_DefinitionName		=	"Definition Dammage";
		
		_ButtonId1				=	3012;
		_ToolTipText1			=	"Group setdammage 1";
		_ButtonText1			=	["GD1"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {{_x setdammage 1} foreach units xCam_Group_Temp} else {{_x setdammage 1} foreach units xCam_Group_Selected}}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	[];
		
		_ButtonId2				=	3013;
		_ToolTipText2			=	"Unit setdammage 1";
		_ButtonText2			=	["UD1"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Unit_Temp setdammage 1} else {xCam_Unit_Selected setdammage 1}}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	[];
		
		_ButtonId3				=	3014;
		_ToolTipText3			=	"Vehicle setdammage 1";
		_ButtonText3			=	["VD1"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {(vehicle xCam_Unit_Temp) setdammage 1} else {(vehicle xCam_Unit_Selected) setdammage 1}}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	[];
		
		_ButtonId4				=	3015;
		_ToolTipText4			=	"Crew setdammage 1";
		_ButtonText4			=	["CD1"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {{_x setdammage 1} foreach (crew (vehicle xCam_Unit_Temp))} else {{_x setdammage 1} foreach (crew (vehicle xCam_Unit_Selected))}}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
		
		_ButtonId5				=	3016;
		_ToolTipText5			=	"Set group dammage";
		_ButtonText5			=	["GDv"];
		_lButtonVariable5		=	[];
		_lButtonFunction5		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {{_x setdammage _value} foreach units xCam_Group_Temp} else {{_x setdammage _value} foreach units xCam_Group_Selected}}];
		_rButtonVariable5		=	[];
		_rButtonFunction5		=	[];
		_MouseButtonAction5		=	[false,0];
		_DirectInputValue5		=	["SCALAR",["_value > 0","_value <= 1"],0.1];
		_ListSelectionValue5	=	[];
		
		_ButtonId6				=	3017;
		_ToolTipText6			=	"Set unit dammage";
		_ButtonText6			=	["UDv"];
		_lButtonVariable6		=	[];
		_lButtonFunction6		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Unit_Temp setdammage _value} else {xCam_Unit_Selected setdammage _value}}];
		_rButtonVariable6		=	[];
		_rButtonFunction6		=	[];
		_MouseButtonAction6		=	[false,0];
		_DirectInputValue6		=	["SCALAR",["_value > 0","_value <= 1"],0.1];
		_ListSelectionValue6	=	[];
		
		_ButtonId7				=	3018;
		_ToolTipText7			=	"Set vehicle dammage";
		_ButtonText7			=	["VDv"];
		_lButtonVariable7		=	[];
		_lButtonFunction7		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {(vehicle xCam_Unit_Temp) setdammage _value} else {(vehicle xCam_Unit_Selected) setdammage _value}}];
		_rButtonVariable7		=	[];
		_rButtonFunction7		=	[];
		_MouseButtonAction7		=	[false,0];
		_DirectInputValue7		=	[];
		_ListSelectionValue7	=	["SCALAR",["0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1"],3];
		
		_ButtonId8				=	3022;
		_ToolTipText8			=	"Set HitPoint dammage";
		_ButtonText8			=	["HPD"];
		_lButtonVariable8		=	[];
		_lButtonFunction8		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {(vehicle xCam_Unit_Temp) setHitPointDamage ["hitEngine", _value]} else {(vehicle xCam_Unit_Selected) setHitPointDamage ["hitEngine", _value]}}];
		_rButtonVariable8		=	[];
		_rButtonFunction8		=	[];
		_MouseButtonAction8		=	[false,0];
		_DirectInputValue8		=	[];
		_ListSelectionValue8	=	["SCALAR",["0.1","0.2","0.3","0.4","0.5","0.6","0.7","0.8","0.9","1"],3];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 1:
	{
		_DefinitionName		=	"Definition Behaviour";
		
		_ButtonId1				=	3012;
		_ToolTipText1			=	"Group Behaviour Mode";
		_ButtonText1			=	["GBM"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Group_Temp setbehaviour _value} else {xCam_Group_Selected setbehaviour _value}}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	["STRING",["CARELESS","SAVE","AWARE","COMBAT","STEALTH"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {behaviour (leader xCam_Group_Temp)} else {behaviour (leader xCam_Group_Selected)}}];
		
		_ButtonId2				=	3013;
		_ToolTipText2			=	"Group Combat Mode";
		_ButtonText2			=	["GCM"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Unit_Temp setcombatmode _value} else {xCam_Unit_Selected setcombatmode _value}}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	["STRING",["BLUE","GREEN","WHITE","YELLOW","RED"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {combatmode (leader xCam_Group_Temp)} else {combatmode (leader xCam_Group_Selected)}}];
		
		_ButtonId3				=	3014;
		_ToolTipText3			=	"Group Speed Mode";
		_ButtonText3			=	["GSM"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Group_Temp setspeedmode _value} else {xCam_Group_Selected setspeedmode _value}}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	["STRING",["LIMITED","NORMAL","FULL"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {speedmode xCam_Group_Temp} else {speedmode xCam_Group_Selected}}];
		
		_ButtonId4				=	3015;
		_ToolTipText4			=	"Group UnitPos";
		_ButtonText4			=	["GUP"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {{_x setunitpos _value} foreach units xCam_Group_Temp} else {{_x setunitpos _value} foreach units xCam_Group_Selectd}}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	["STRING",["AUTO","UP","MIDDLE","DOWN"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {unitpos (leader xCam_Group_Temp)} else {unitpos (leader xCam_Group_Selected)}}];
		
		_ButtonId5				=	3016;
		_ToolTipText5			=	"Unit UnitPos";
		_ButtonText5			=	["UUP"];
		_lButtonVariable5		=	[];
		_lButtonFunction5		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Unit_Temp setunitpos _value} else {xCam_Unit_Selected setunitpos _value}}];
		_rButtonVariable5		=	[];
		_rButtonFunction5		=	[];
		_MouseButtonAction5		=	[false,0];
		_DirectInputValue5		=	[];
		_ListSelectionValue5	=	["STRING",["AUTO","UP","MIDDLE","DOWN"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {unitpos xCam_Unit_Temp} else {unitpos xCam_Unit_Selected}}];
		
		_ButtonId6				=	3017;
		_ToolTipText6			=	"Group set Formation";
		_ButtonText6			=	["GSF"];
		_lButtonVariable6		=	[];
		_lButtonFunction6		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Group_Temp setformation _value} else {xCam_Group_Selected setformation _value}}];
		_rButtonVariable6		=	[];
		_rButtonFunction6		=	[];
		_MouseButtonAction6		=	[false,0];
		_DirectInputValue6		=	[];
		_ListSelectionValue6	=	["STRING",["COLUMN","STAG COLUMN","WEDGE","ECH LEFT","ECH RIGHT","VEE","LINE","FILE","DIAMOND"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {formation xCam_Group_Temp} else {formation xCam_Group_Selected}}];
		
		_ButtonId7				=	3018;
		_ToolTipText7			=	"Group select Leader";
		_ButtonText7			=	["GSL"];
		_lButtonVariable7		=	[];
		_lButtonFunction7		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Group_Temp selectleader (driver xCam_Unit_Temp)} else {xCam_Group_Selected selectleader (driver xCam_Unit_Selected)}}];
		_rButtonVariable7		=	[];
		_rButtonFunction7		=	[];
		_MouseButtonAction7		=	[false,0];
		_DirectInputValue7		=	[];
		_ListSelectionValue7	=	[];
		
		_ButtonId8				=	3022;
		_ToolTipText8			=	"Unit SetRank";
		_ButtonText8			=	["USR"];
		_lButtonVariable8		=	[];
		_lButtonFunction8		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Unit_Temp setrank _value} else {xCam_Unit_Selected setrank _value}}];
		_rButtonVariable8		=	[];
		_rButtonFunction8		=	[];
		_MouseButtonAction8		=	[false,0];
		_DirectInputValue8		=	[];
		_ListSelectionValue8	=	["STRING",["PRIVATE","CORPORAL","SERGEANT","LIEUTENANT","CAPTAIN","MAJOR","COLONEL"],{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {rank xCam_Unit_Temp} else {rank xCam_Unit_Selected}}];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 2:
	{
		_DefinitionName		=	"Definition Special";
		
		_ButtonId1				=	3012;
		_ToolTipText1			=	"Unit Eject";
		_ButtonText1			=	["UEJ"];
		_lButtonVariable1		=	[];
		_lButtonFunction1		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {xCam_Unit_Temp addBackpack "B_Parachute";xCam_Unit_Temp action ["EJECT",(vehicle xCam_Unit_Temp)];unassignvehicle xCam_Unit_Temp} else {xCam_Unit_Selected addBackpack "B_Parachute";xCam_Unit_Selected action ["EJECT",(vehicle xCam_Unit_Selected)];unassignvehicle xCam_Unit_Selected}}];
		_rButtonVariable1		=	[];
		_rButtonFunction1		=	[];
		_MouseButtonAction1		=	[false,0];
		_DirectInputValue1		=	[];
		_ListSelectionValue1	=	[];
		
		_ButtonId2				=	3013;
		_ToolTipText2			=	"Group Eject";
		_ButtonText2			=	["GEJ"];
		_lButtonVariable2		=	[];
		_lButtonFunction2		=	[{if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then {{_x action ["EJECT",(vehicle _x)];unassignvehicle _x} foreach units xCam_Group_Temp} else {{_x action ["EJECT",(vehicle _x)];unassignvehicle _x} foreach units xCam_Group_Selected}}];
		_rButtonVariable2		=	[];
		_rButtonFunction2		=	[];
		_MouseButtonAction2		=	[false,0];
		_DirectInputValue2		=	[];
		_ListSelectionValue2	=	[];
		
		_ButtonId3				=	3014;
		_ToolTipText3			=	"Unit force flashlight";
		_ButtonText3			=	["UFF"];
		_lButtonVariable3		=	[];
		_lButtonFunction3		=	[{[0] execVM "\xCam\xCam\data\User\Sil_Force_FlashLight.sqf"}];
		_rButtonVariable3		=	[];
		_rButtonFunction3		=	[];
		_MouseButtonAction3		=	[false,0];
		_DirectInputValue3		=	[];
		_ListSelectionValue3	=	[];
		
		_ButtonId4				=	3015;
		_ToolTipText4			=	"Group force flashlight";
		_ButtonText4			=	["GFF"];
		_lButtonVariable4		=	[];
		_lButtonFunction4		=	[{[1] execVM "\xCam\xCam\data\User\Sil_Force_FlashLight.sqf"}];
		_rButtonVariable4		=	[];
		_rButtonFunction4		=	[];
		_MouseButtonAction4		=	[false,0];
		_DirectInputValue4		=	[];
		_ListSelectionValue4	=	[];
		
		_ButtonId5				=	3016;
		_ToolTipText5			=	"Not defined";
		_ButtonText5			=	[""];
		_lButtonVariable5		=	[];
		_lButtonFunction5		=	[];
		_rButtonVariable5		=	[];
		_rButtonFunction5		=	[];
		_MouseButtonAction5		=	[false,0];
		_DirectInputValue5		=	[];
		_ListSelectionValue5	=	[];
		
		_ButtonId6				=	3017;
		_ToolTipText6			=	"Not defined";
		_ButtonText6			=	[""];
		_lButtonVariable6		=	[];
		_lButtonFunction6		=	[];
		_rButtonVariable6		=	[];
		_rButtonFunction6		=	[];
		_MouseButtonAction6		=	[false,0];
		_DirectInputValue6		=	[];
		_ListSelectionValue6	=	[];
		
		_ButtonId7				=	3018;
		_ToolTipText7			=	"Not defined";
		_ButtonText7			=	[""];
		_lButtonVariable7		=	[];
		_lButtonFunction7		=	[];
		_rButtonVariable7		=	[];
		_rButtonFunction7		=	[];
		_MouseButtonAction7		=	[false,0];
		_DirectInputValue7		=	[];
		_ListSelectionValue7	=	[];
		
		_ButtonId8				=	3022;
		_ToolTipText8			=	"Not defined";
		_ButtonText8			=	[""];
		_lButtonVariable8		=	[];
		_lButtonFunction8		=	[];
		_rButtonVariable8		=	[];
		_rButtonFunction8		=	[];
		_MouseButtonAction8		=	[false,0];
		_DirectInputValue8		=	[];
		_ListSelectionValue8	=	[];
	};
//-------------------------------------------------------------------------------------------------------------------------
	case 3:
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