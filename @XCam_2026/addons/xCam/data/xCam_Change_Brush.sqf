//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;
private ["_val","_id"];

_val = _this select 0;_id = _this select 1;

switch (_id) do
{
	case 0:	{
				if(_val > 0) then
				{
					switch (xCam_Brush_Values select _id) do
					{
						case 360:	{xCam_Brush_Values set[_id, 0]};
						case 180:	{xCam_Brush_Values set[_id, 360]};
						case 90:	{xCam_Brush_Values set[_id, 180]};
						case 45:	{xCam_Brush_Values set[_id, 90]};
						default		{xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) + 1)]};
					};
				}
				else
				{
					if((xCam_Brush_Values select _id) != 45) then
					{
						switch (xCam_Brush_Values select _id) do
						{
							case 360:	{xCam_Brush_Values set[_id, 180]};
							case 180:	{xCam_Brush_Values set[_id, 90]};
							case 90:	{xCam_Brush_Values set[_id, 45]};
							case 0:		{xCam_Brush_Values set[_id, 360]};
							default		{xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) - 1)]};
						};
					};
				};
				ctrlSetText[5026, format["%1",(xCam_Brush_Values select _id)]];
			};
	case 1:	{
				if(_val > 0) then
				{
					xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) + (call compile (ctrlText 5033)))];
				}
				else
				{
					xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) - (call compile (ctrlText 5033)))];
				};
				ctrlSetText[5027, format["%1",(xCam_Brush_Values select _id)]];
			};
	case 2:	{
				if(_val > 0) then
				{
					xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) + (call compile (ctrlText 5033)))];
				}
				else
				{
					if((xCam_Brush_Values select _id) > 0) then
					{
						xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) - (call compile (ctrlText 5033)))];
						if((xCam_Brush_Values select _id) < 0) then {xCam_Brush_Values set[_id,0]};
					};
				};
				ctrlSetText[5028, format["%1",(xCam_Brush_Values select _id)]];
			};
	case 3:	{
				if(_val > 0) then
				{
					xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) + (call compile (ctrlText 5033)))];
				}
				else
				{
					if((xCam_Brush_Values select _id) > 0) then
					{
						xCam_Brush_Values set[_id, ((xCam_Brush_Values select _id) - (call compile (ctrlText 5033)))];
						if((xCam_Brush_Values select _id) < 0) then {xCam_Brush_Values set[_id,0]};
					};
				};
				ctrlSetText[5019, format["%1",(xCam_Brush_Values select _id)]];
			};
	case 4:	{
				if(_val > 0) then
				{
					switch (xCam_Brush_Values select _id) do
					{
						case -1:	{xCam_Brush_Values set[_id, 0]};
						case 0:		{xCam_Brush_Values set[_id, 1]};
						default	{};
					};
				}
				else
				{
					switch (xCam_Brush_Values select _id) do
					{
						case 1:	{xCam_Brush_Values set[_id, 0]};
						case 0:	{xCam_Brush_Values set[_id, -1]};
						default	{};
					};
				};
				ctrlSetText[5020, format["%1",(xCam_Brush_Values select _id)]];
			};
	default	{};
};