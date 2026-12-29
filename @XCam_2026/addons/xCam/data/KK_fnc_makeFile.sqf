// Function by Killzone_Kid
// modified by Silola

switch (typeName _this) do
{
	case "STRING" 	: { _this = _this + "|" + (missionNamespace getVariable ["__temp", ""]); "make_file" callExtension _this; };
	case "TEXT" 	: { missionNamespace setVariable [ "__temp", (missionNamespace getVariable ["__temp", ""]) + str _this + "\n" ]; };
	case "ARRAY" 	: { missionNamespace setVariable ["__temp", nil]; };
};