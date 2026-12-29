//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_mode","_wp","_unit"];

_mode = _this select 0;_wp = [];_unit = objNull;

switch (_mode) do
{
	case 0:	{
				if(count (crew xCam_Nearest_Object) > 0) then
				{
					_wp = (waypointPosition [(group xCam_Nearest_Object), (currentWaypoint (group xCam_Nearest_Object))]);
					if(((xCam_Visual_Val select 0) select 3) == 1) then {{if(!(_x == (vehicle _x))) then {[(vehicle _x),[1,1,0,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group  xCam_Nearest_Object))};
					if(((xCam_Visual_Val select 0) select 2) == 1) then {{if(!(_x == xCam_Nearest_Object)) then {[_x,[1,1,0,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group  xCam_Nearest_Object))};
					if(((xCam_Visual_Val select 0) select 1) == 1) then {{if(_x == xCam_Nearest_Object) then {[_x,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group  xCam_Nearest_Object))};
					if(((xCam_Visual_Val select 0) select 4) == 1) then {[(group xCam_Nearest_Object),[1,1,0,1],((xCam_Visual_Val select 0) select 6),1] call xCam_fCalcBoxGroup};
					if(((xCam_Visual_Val select 0) select 0) == 1) then {{if(!(_x == (leader (group  xCam_Nearest_Object)))) then {if(!(_x in (crew (vehicle (leader (group  xCam_Nearest_Object)))))) then {drawLine3D [[((visiblePosition (leader (group  xCam_Nearest_Object))) select 0),((visiblePosition (leader (group  xCam_Nearest_Object))) select 1),1], [((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], [1,1,0,1]]}}} foreach (units (group  xCam_Nearest_Object))};
					if(((xCam_Visual_Val select 2) select 0) == 1) then {{if(!(isNull (assignedTarget _x))) then {drawLine3D [[((visiblePosition (assignedTarget _x)) select 0),((visiblePosition (assignedTarget _x)) select 1),1],[((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], ((xCam_Visual_Val select 2) select 6)]}} foreach (units (group  xCam_Nearest_Object))};
					if(((xCam_Visual_Val select 2) select 1) == 1) then {{if(!(isNull (assignedTarget _x))) then {[(assignedTarget _x),((xCam_Visual_Val select 2) select 6),((xCam_Visual_Val select 2) select 5)] call xCam_fCalcBoxTarget}} foreach (units (group  xCam_Nearest_Object))};
					if((((xCam_Visual_Val select 1) select 1) == 1) && (((xCam_Visual_Val select 1) select 3) == 0)) then {[_wp,((xCam_Visual_Val select 1) select 6),((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWay};
					if((((xCam_Visual_Val select 1) select 0) == 1) && (((xCam_Visual_Val select 1) select 2) == 0)) then {drawLine3D [[((visiblePosition (leader (group  xCam_Nearest_Object))) select 0),((visiblePosition (leader (group  xCam_Nearest_Object))) select 1),1], [(_wp select 0),(_wp select 1),((((xCam_Visual_Val select 1) select 5) select 2) / 2)], ((xCam_Visual_Val select 1) select 6)]};
				}
				else
				{
					if(((xCam_Visual_Val select 0) select 1) == 1) then {[xCam_Nearest_Object,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen};
				};
				if((((xCam_Visual_Val select 1) select 2) > 0) || (((xCam_Visual_Val select 1) select 3) > 0)) then {[(group xCam_Nearest_Object),((xCam_Visual_Val select 1) select 6),((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWP};
			};
	case 1:	{
				if(!(format["%1",xCam_Group_Temp] == "<NULL-group>")) then
				{
					_unit = xCam_Unit_Temp;_wp = (waypointPosition [(group _unit), (currentWaypoint (group _unit))]);
					if(((getPosATL _unit) select 2) > 3) then
					{
						if(((xCam_Visual_Val select 0) select 3) == 1) then {{if(!(_x == (vehicle _x))) then {[(vehicle _x),[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 2) == 1) then {{if(!(_x == _unit)) then {[_x,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 1) == 1) then {{if(_x == _unit) then {if((lbsize 2001) == 0) then {[_x,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed} else {[_x,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed}}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 4) == 1) then {[(group _unit),[1,1,1,1],((xCam_Visual_Val select 0) select 6),1] call xCam_fCalcBoxGroup};
						if((((xCam_Visual_Val select 1) select 1) == 1) && (((xCam_Visual_Val select 1) select 3) == 0)) then {[[(_wp select 0),(_wp select 1),((getPosATL _unit) select 2)],[1,1,1,1],((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxClosed};
						if((((xCam_Visual_Val select 1) select 0) == 1) && (((xCam_Visual_Val select 1) select 2) == 0)) then {drawLine3D [[((visiblePosition (leader (group _unit))) select 0),((visiblePosition (leader (group _unit))) select 1),1], [(_wp select 0),(_wp select 1),((getPosATL _unit) select 2)], ((xCam_Visual_Val select 1) select 6)]};
					}
					else
					{
						if(((xCam_Visual_Val select 0) select 3) == 1) then {{if(!(_x == (vehicle _x))) then {[(vehicle _x),[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 2) == 1) then {{if(!(_x == _unit)) then {[_x,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 1) == 1) then {{if(_x == _unit) then {if((lbsize 2001) == 0) then {[_x,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen} else {[_x,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 4) == 1) then {[(group _unit),[1,1,1,1],((xCam_Visual_Val select 0) select 6),1] call xCam_fCalcBoxGroup};
						if((((xCam_Visual_Val select 1) select 1) == 1) && (((xCam_Visual_Val select 1) select 3) == 0)) then {[_wp,[1,1,1,1],((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWay};
						if((((xCam_Visual_Val select 1) select 0) == 1) && (((xCam_Visual_Val select 1) select 2) == 0)) then {drawLine3D [[((visiblePosition (leader (group _unit))) select 0),((visiblePosition (leader (group _unit))) select 1),1], [(_wp select 0),(_wp select 1),((((xCam_Visual_Val select 1) select 5) select 2) / 2)], [1,1,1,1]]};
					};
					if((((xCam_Visual_Val select 1) select 2) > 0) || (((xCam_Visual_Val select 1) select 3) > 0)) then {[(group _unit),[1,1,1,1],((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWP};
					if(((xCam_Visual_Val select 0) select 0) == 1) then {{if(!(_x == (leader (group _unit)))) then {if(!(_x in (crew (vehicle (leader (group _unit)))))) then {drawLine3D [[((visiblePosition (leader (group _unit))) select 0),((visiblePosition (leader (group _unit))) select 1),1], [((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], [1,1,1,1]]}}} foreach (units (group _unit))};
					if(((xCam_Visual_Val select 2) select 0) == 1) then {{if(!(isNull (assignedTarget _x))) then {drawLine3D [[((visiblePosition (assignedTarget _x)) select 0),((visiblePosition (assignedTarget _x)) select 1),1], [((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], ((xCam_Visual_Val select 2) select 6)]}} foreach (units (group _unit))};
					if(((xCam_Visual_Val select 2) select 1) == 1) then {{if(!(isNull (assignedTarget _x))) then {[(assignedTarget _x),((xCam_Visual_Val select 2) select 6),((xCam_Visual_Val select 2) select 5)] call xCam_fCalcBoxTarget}} foreach (units (group _unit))};
				};
			};
	case 2:	{
				if(count (crew xCam_Unit_Selected) > 0) then
				{
					_unit = (driver xCam_Unit_Selected);_wp = (waypointPosition [(group xCam_Unit_Selected), (currentWaypoint (group xCam_Unit_Selected))]);
					if(((getPosATL _unit) select 2) > 3) then
					{
						if(((xCam_Visual_Val select 0) select 3) == 1) then {{if(!(_x == (vehicle _x))) then {[(vehicle _x),((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 2) == 1) then {{if(!(_x == _unit)) then {[_x,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 1) == 1) then {{if(_x == _unit) then {[_x,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 4) == 1) then {[(group _unit),((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6),1] call xCam_fCalcBoxGroup};
						if((((xCam_Visual_Val select 1) select 1) == 1) && (((xCam_Visual_Val select 1) select 3) == 0)) then {[[(_wp select 0),(_wp select 1),((getPosATL _unit) select 2)],((xCam_Visual_Val select 1) select 6),((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxClosed};
						if((((xCam_Visual_Val select 1) select 0) == 1) && (((xCam_Visual_Val select 1) select 2) == 0)) then {drawLine3D [[((visiblePosition (leader (group _unit))) select 0),((visiblePosition (leader (group _unit))) select 1),1], [(_wp select 0),(_wp select 1),((getPosATL _unit) select 2)], ((xCam_Visual_Val select 1) select 6)]};
					}
					else
					{
						if(((xCam_Visual_Val select 0) select 3) == 1) then {{if(!(_x == (vehicle _x))) then {[(vehicle _x),((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 2) == 1) then {{if(!(_x == _unit)) then {[_x,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 1) == 1) then {{if(_x == _unit) then {[_x,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group _unit))};
						if(((xCam_Visual_Val select 0) select 4) == 1) then {[(group _unit),((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6),1] call xCam_fCalcBoxGroup};
						if((((xCam_Visual_Val select 1) select 1) == 1) && (((xCam_Visual_Val select 1) select 3) == 0)) then {[_wp,((xCam_Visual_Val select 1) select 6),((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWay};
						if((((xCam_Visual_Val select 1) select 0) == 1) && (((xCam_Visual_Val select 1) select 2) == 0)) then {drawLine3D [[((visiblePosition (leader (group _unit))) select 0),((visiblePosition (leader (group _unit))) select 1),1], [(_wp select 0),(_wp select 1),((((xCam_Visual_Val select 1) select 5) select 2) / 2)], ((xCam_Visual_Val select 1) select 6)]};
					};
					if((((xCam_Visual_Val select 1) select 2) > 0) || (((xCam_Visual_Val select 1) select 3) > 0)) then {[(group _unit),((xCam_Visual_Val select 1) select 6),((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWP};
					if(((xCam_Visual_Val select 0) select 0) == 1) then {{if(!(_x == (leader (group _unit)))) then {if(!(_x in (crew (vehicle (leader (group _unit)))))) then {drawLine3D [[((visiblePosition (leader (group _unit))) select 0),((visiblePosition (leader (group _unit))) select 1),1], [((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], ((xCam_Visual_Val select 0) select 7)]}}} foreach (units (group _unit))};
					if(((xCam_Visual_Val select 2) select 0) == 1) then {{if(!(isNull (assignedTarget _x))) then {drawLine3D [[((visiblePosition (assignedTarget _x)) select 0),((visiblePosition (assignedTarget _x)) select 1),1], [((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], ((xCam_Visual_Val select 2) select 6)]}} foreach (units (group _unit))};
					if(((xCam_Visual_Val select 2) select 1) == 1) then {{if(!(isNull (assignedTarget _x))) then {[(assignedTarget _x),((xCam_Visual_Val select 2) select 6),((xCam_Visual_Val select 2) select 5)] call xCam_fCalcBoxTarget}} foreach (units (group _unit))};
				}
				else
				{
					if(((xCam_Visual_Val select 0) select 1) == 1) then {[xCam_Unit_Selected,((xCam_Visual_Val select 0) select 7),((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen};
					if((((xCam_Visual_Val select 1) select 2) > 0) || (((xCam_Visual_Val select 1) select 3) > 0)) then {[(group xCam_Unit_Selected),((xCam_Visual_Val select 1) select 6),((xCam_Visual_Val select 1) select 5)] call xCam_fCalcBoxWP};
				};
			};
	case 3:	{
				if(count (crew xCam_Mouse_Object) > 0) then
				{
					if(((xCam_Visual_Val select 0) select 0) == 1) then {{if(!(_x == (leader (group ((crew xCam_Mouse_Object) select 0))))) then {if(!(_x in (crew (vehicle (leader (group ((crew xCam_Mouse_Object) select 0))))))) then {drawLine3D [[((visiblePosition (leader (group ((crew xCam_Mouse_Object) select 0)))) select 0),((visiblePosition (leader (group ((crew xCam_Mouse_Object) select 0)))) select 1),1], [((visiblePosition _x) select 0),((visiblePosition _x) select 1),1], [1,1,1,1]]}}} foreach (units (group ((crew xCam_Mouse_Object) select 0)))};
					if(((xCam_Visual_Val select 0) select 2) == 1) then {{if(!(_x == xCam_Mouse_Object)) then {[_x,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxOpen}} foreach (units (group ((crew xCam_Mouse_Object) select 0)))};
				};
				if(((xCam_Visual_Val select 0) select 1) == 1) then {[xCam_Mouse_Object,[1,1,1,1],((xCam_Visual_Val select 0) select 6)] call xCam_fCalcBoxClosed};
				if(((xCam_Visual_Val select 0) select 4) == 1) then {[(group xCam_Mouse_Object),[1,1,1,1],((xCam_Visual_Val select 0) select 6),1] call xCam_fCalcBoxGroup};
			};
	default	{};
};