if (isDedicated || {is3DEN}) exitWith {};
if (!isNil "xCam_DisableAutoInit" && {xCam_DisableAutoInit}) exitWith {};
if (!isNil "xCam_Initialized") exitWith {};

[] execVM "\xCam\xCam\data\xCam_Init_Process.sqf";
