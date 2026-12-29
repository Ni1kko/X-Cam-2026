//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_ctrl","_delay","_data","_i","_index"];

_ctrl = _this select 0;_delay = (xCam_Cam_Delay select 0);_data = [];_i = 0;_index = 0;

switch (_ctrl) do
{
	case 7006:	{
					lbclear 7009;
					onMapSingleClick "mc = [_pos,(lbData[7006, lbCurSel 7006])] spawn xCam_fMapAction";
					if(((toArray(lbData[7006, lbCurSel 7006])) select 0) == 91) then
					{
						_data = ((call compile (lbData[7006, lbCurSel 7006])) select 1);
						for "_i" from 0 to ((count _data) - 1) do
						{
							_index = lbAdd [7009, (_data select _i)];
							lbSetData [7009, _index, (_data select _i)];
							lbsetcolor[7009, _index, ((cXam_Color_Array select 7) select 0)];
						};
						lbSetCurSel [7009, 0];
					};
				};
	case 7009:	{
					((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7009) ctrlSetTooltip (lbData[7009, lbCurSel 7009]);
				};
	Default {};
};
ctrlSetFocus ((uiNamespace getVariable "xCam_Ctrls") displayCtrl 7000);
if(xCam_nMode == 1) then
{
	[0,57,0,0,0,1,0] spawn xCam_fKeyControl;
};