//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private	["_org","_type","_pos1","_pos2","_dist","_curLB","_array","_i","_obj","_list","_d","_action","_data","_rad","_rot","_model","_pic","_ix","_isOK","_mS","_cdata","_po","_val","_r"];

_org = _this select 0;_type = "";_dist = 0;_pos1 = [];_pos2 = [];_curLB = 0;_action = true;_i = 0;_dir = 0;_d = 0;_list = 0;_obj = objNull;_po = [];_val = 0;_r = 0;
_rad = 0;_rot = 0;_model = "";_pic = "";_array = [];_ix = 0;_isOK = 0;_mS = 0.1;_cdata = [];_data = [];xCam_Loading = false;

{[_x,0,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4];xCam_Brush_Objects = [];
ctrlshow [2750, true];ctrlenable [2750, true];xCam_PreSelected_Objects = [];lbSetCurSel [2107, 0];

xCam_Brush_String = [_org,(xCam_Mouse_Object getvariable "xCamPicData"),(xCam_Mouse_Object getvariable "xCamModData")];

while{_action} do
{
	while{xCam_Brush_Typ == 5} do
	{
		sleep 0.01;
		if(((xCam_Visual_Val select 5) select 1) == 1) then {if(count xCam_Brush_Objects > 0) then {ctrlshow [5035, true]}} else {ctrlshow [5035, false];ctrlenable [5035, false]};
		if((xCam_Mouse_Para select 4) == 1) then
		{
			if(xCam_Brush_Repeat == 1) then
			{
				if(((xCam_Key_Para select 0) == 0) && ((xCam_Key_Para select 1) == 0)) then
				{
					if(!(xCam_Searching)) then
					{
						xCam_Searching = true;
						//if((xCam_Key_Para select 5) == 1) then {_mS = 0.01} else {_mS = 0.1};
						_obj = xCam_Mouse_Object;xCam_Brush_Repeat = 0;
						
						if((xCam_Brush_Values select 3) == 0) then
						{	
							_obj setVariable ["xCamPitchVal","[0,0,0]",false];
						}
						else
						{
							_r = [((-(xCam_Brush_Values select 3)) + (random ((xCam_Brush_Values select 3) * 2))),((-(xCam_Brush_Values select 3)) + (random ((xCam_Brush_Values select 3) * 2))),0];
							_obj setVariable ["xCamPitchVal",format["%1",_r],false];
						};
						
						if((xCam_Brush_Values select 2) == 0) then
						{
							_obj setVariable ["xCamScaleVal","1",false];_obj setVariable ["xCamSlopeVal","0",false];
						}
						else
						{
							switch (xCam_Brush_Values select 4) do
							{
								case -1:	{_obj setVariable ["xCamScaleVal",format["%1",(1 - (random (xCam_Brush_Values select 2)))],false]};
								case 0:		{_obj setVariable ["xCamScaleVal",format["%1",((1 - (xCam_Brush_Values select 2)) + (random ((xCam_Brush_Values select 2) * 2)))],false]};
								case 1:		{_obj setVariable ["xCamScaleVal",format["%1",(1 + (random (xCam_Brush_Values select 2)))],false]};
								default		{};
							};
						};
						if(xCam_Asl_Mode == 0) then {_obj setVariable ["xCamAslVal","-100",false]} else {_obj setVariable ["xCamAslVal",format["%1",xCam_Asl_Value],false]};
						if(xCam_Slo) then {_obj setVariable ["xCamSlopeVal","1",false]} else {_obj setVariable ["xCamSlopeVal","0",false]};
						_obj setVariable ["xCamSimMode","1",false];
						xCam_Brush_Objects pushback _obj;
						if(!(xCam_Loading)) then
						{
							xCam_Loading = true;
							sleep _mS;
							if([(typeof _obj),0] call xCam_fFindMulti) then
							{
								_type = (xCam_Brush_String select 0);_pic = (xCam_Brush_String select 1);_model = (xCam_Brush_String select 2);
								xCam_Mouse_Object = createVehicle [_type,[0,0,0], [], 0, "NONE"];
								if(!(xCam_Sim)) then {xCam_Mouse_Object allowDamage false;xCam_Mouse_Object enableSimulation false};
							}
							else
							{
								_data = xCam_Multi_Objects select (random ((count xCam_Multi_Objects) - 1));
								_model = (_data select 2);_pic = (_data select 1);
								xCam_Mouse_Object = createVehicle [(_data select 0),[0,0,0], [], 0, "NONE"];
								if(!(xCam_Sim)) then {xCam_Mouse_Object allowDamage false;xCam_Mouse_Object enableSimulation false};
							};
							if(!((xCam_Brush_Values select 1) == 0)) then {_obj setPosATL [(getPosATL _obj select 0),(getPosATL _obj select 1),(0 + (random (xCam_Brush_Values select 1)))]};
							xCam_Temp_Created = xCam_Mouse_Object;xCam_Key_Para set[4, xCam_Basis_Dir];
							if((xCam_Brush_Values select 0) in [45,90,180]) then
							{
								switch (xCam_Brush_Values select 0) do
								{
									case 180:	{_po = [0,180];_val = (_po select (random ((count _po) - 1)))};
									case 90:	{_po = [0,90,180,270];_val = (_po select (random ((count _po) - 1)))};
									case 45:	{_po = [0,45,90,135,180,225,270,315];_val = (_po select (random ((count _po) - 1)))};
									default	{};
								};
								_dir = ((xCam_Key_Para select 4) + _val);
							}
							else
							{
								_dir = (((xCam_Key_Para select 4) - (xCam_Brush_Values select 0)) + (random (2 * (xCam_Brush_Values select 0))));
							};
							xCam_Key_Para set[4, _dir];
							xCam_Mouse_Object setdir _dir;
							xCam_Mouse_Object setVariable ["xCamModData",_model,false];
							xCam_Mouse_Object setVariable ["xCamPicData",_pic,false];

							xCam_Loading = false;
						};
						xCam_Searching = false;
					};
				};
			};
		};
	};
	if(xCam_Brush_Typ == 0) then
	{
		if(count xCam_Brush_Objects > 0) then
		{
			xCam_Button_Action = 0;ctrlshow [5035, false];ctrlenable [5035, false];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
			{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			ctrlSetText[2027, " Delete all single brush objects ?"];
			ctrlSetText[1504, "Press [Ok] to confirm"];
			ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 1000);

			waituntil{(xCam_Button_Action > 0)};

			if(xCam_Button_Action == 1) then
			{
				xCam_Button_Action = 0;xCam_Brush_Typ = 5;
				ctrlshow [2750, false];ctrlenable [2750, false];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			}
			else
			{
				{deletevehicle _x} foreach xCam_Brush_Objects;
				sleep 0.1;
				xCam_Logic setpos (position xCam_Mouse_Object);
				ctrlshow [2750, false];ctrlenable [2750, false];
				{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
				xCam_Brush_Filter = [];xCam_Button_Action = 0;xCam_Brush_Typ = 0;_action = false;
				if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
				[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
			};
		}
		else
		{
			xCam_Logic setpos (position xCam_Mouse_Object);
			ctrlshow [2750, false];ctrlenable [2750, false];
			{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
			xCam_Brush_Filter = [];xCam_Button_Action = 0;xCam_Brush_Typ = 0;_action = false;
			if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
			[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
		};
	}
	else
	{
		ctrlshow [5035, false];ctrlenable [5035, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1498,1507,1508,1509,1510,1511,1512,2028,1858,1859,2029];
		{ctrlshow [_x, true];ctrlenable [_x, true]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		ctrlSetText[2027, " Saving single brush objects ..."];
		ctrlSetText[1504, ""];xCam_Button_Action = 0;_action = false;
		{ctrlenable [_x, false]}foreach [1502,1503];
		_ix = [0] call xCam_fGetNextGroup;
		
		{
			_pic = (_x getvariable "xCamPicData");_model = (_x getvariable "xCamModData");
			call compile format["%1 pushback _x",xCam_Cur_Obj_Group];
			_cdata = [[((getPosATL _x) select 0),((getPosATL _x) select 1),((getPosATL _x) select 2)] call KK_fPositionToString,(direction _x),xCam_Cur_Obj_Group];
			_x setVariable ["xCamObjData",format["%1",_cdata],false];_x setVariable ["xCamCreated","1",false];
			_x setVariable ["xCamFirstData",format["%1",_cdata],false];_x setVariable ["xCamProName",xCam_Cur_Pro_Name,false];
			_x setVariable ["xCamOldData",format["%1",_cdata],false];_x setVariable ["xCamFirstType",format["%1",(typeof _x)],false];_x setVariable ["xCamPreId",format["%1",_ix],false];
			_x setVariable ["xCamFirstValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
			_x setVariable ["xCamOldValue",format["%1",[(call compile (_x getvariable "xCamScaleVal")),(call compile (_x getvariable "xCamAslVal")),(call compile (_x getvariable "xCamPitchVal"))]],false];
			if((lbsize 2107) == 0) then {_index = lbAdd [2107, ""];lbSetData [2107, _index, ""]};
			_index = lbAdd [2107, (typeof _x)];lbSetData [2107, _index, (typeof _x)];
			lbsetcolor[2107, _index, ((cXam_Color_Array select 7) select 0)];
			lbSetPicture [2107, _index, _pic];
			lbSetPictureColor [2107, _index, ((cXam_Color_Array select 36) select 0)];
			lbSetTooltip [2107, _index, format["Dir: %1 | Scale: %2 | Pitch: %3 | ASL: %4",(direction _x),(_x getvariable "xCamScaleVal"),(_x getvariable "xCamPitchVal"),(_x getvariable "xCamAslVal")]];
			ctrlSetText[1504, str(_x)];ctrlSetText[2027, format[" Saving multi brush objects ... %1",(_d + 1)]];			
			_d = _d + 1;
		}	foreach xCam_Brush_Objects;
		
		ctrlshow [2750, false];ctrlenable [2750, false];
		{ctrlshow [_x, false];ctrlenable [_x, false]}foreach [1499,1500,1501,1502,1503,1504,1505,1506,2027,1856,1857,2030];
		xCam_Brush_Filter = [];xCam_Button_Action = 0;xCam_Brush_Typ = 0;_action = false;
		if((xCam_Visual_Val select 6) < 0) then {{[_x,1,0] spawn xCam_fShowHideList} foreach [0,1,2,3,4]};
		[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
	};
};
xCam_Brush_Objects = [];