//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

private	["_string"];

_string = (ctrlText 1504);

if(_string in ["Please enter a valid favorit name","Please enter a valid name","Please enter a valid prefab name","Please enter a search string","Please enter a valid project name"]) then
{
	ctrlSetText[1504, ""];
};