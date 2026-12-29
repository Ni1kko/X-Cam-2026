//////////////////////////////////
//    X-Cam (Arma 3) Version 1.05
//    Script by Silola
//    silola@freenet.de
//////////////////////////////////

disableSerialization;

private ["_keys","_i","_index"];

_i = 0;_index = 0;

_keys =	[
			"Key                        Description",
			"[Space]                     Deselect objects, cancels selections, cancels functions, cancel loading process (project & prefab).",
			"[W,A,S,D]                   Camera movment (if the camera is not attached)",
			"[W,A,S,D] + [Alt]            Faster camera movment (if the camera is not attached)",
			"[W,A,S,D]                   Sets the camera to the north|south|east|west side of the object (if the camera is attached)",
			"[W,A,S,D] + [Shift]         Sets the north|south|east|west side of the object to the camera orientation (if the camera is attached)",
			"[Return]                    Starts a frame selection for saved objects, transfers pre-selected objects into a selection, confirms a object deletion",
			"[Shift] + [Return]           Starts a frame selection for map objects",
			"[Home]                     Aligns the object or selection to the north, moves the camera to the players position (if no object is selected)",
			"[End]                       Places object(s) to the ground, selects the last object from the current project (if no object is selected)",
			"[Insert]                     If no object is selected >>> places the player unit to the position of the cursor",
			"[Insert]                     If only one object is selected >>> Saves the object into the project",
			"[Insert]                     If an object selection is activ >>> places the whole object selection to the position of the cursor (reference object)",
			"[Win]                       Shows the 'Randomize' or 'Automatic' or 'Player' window (hold down the key)",
			"[0-9]                        Changes the object detection distance ( 0.10 | 0.20 | 0.40 | 0.80 | 1.50 | 2.50 | 4.00 | 7.00 | 10.00 | 15.00 )",
			"[Shift] + [mousewheel]      Rotates an object or selection in 5 deg steps",
			"[Strg] + [mousewheel]       Changes the height of an object or selection stepwise",
			"[Shift] + [LMB]              Rotates an object or selection steplessly",
			"[Strg] + [LMB]              Changes the height of an object or selection steplessly",
			"[PgUp]                      Rotates an object or selection in 45 deg steps (clockwise)",
			"[PgDn]                      Rotates an object or selection in 45 deg steps (counterclockwise)",
			"[Alt] + [PgUp]              Rotates all objects of a selection around their own axis in 45 deg steps (clockwise)",
			"[Alt] + [PgDn]              Rotates all objects of a selection around their own axis in 45 deg steps (counterclockwise)",
			"[BackSpace]                 Adds the focused object to the current selection or deletes the focused object from the current selection",
			"[C]                          Copy object, copy object selection",
			"[E]                          Places object(s) to the last known position",
			"[Shift] + [E]                 Places object(s) to the last saved position",
			"[I]                          Switchs the Slope behaviour [On] / [Off]",
			"[U]                          Switchs the ASL mode [On] / [Off] / with position change",
			"[Shift] + [U]                 Switchs the ASL mode [On] / [Off] / without position change",
			"[Alt] + [U]                   Switchs the ASL mode permanent [On]",
			"[F]                          Adds the selected or focused object to the current selected favorite list",
			"[Shift] + [F]                 Adds all objects from the selected class to the current selected favorite list",
			"[X]                          Restricts the movement of objects on the X-axis of the referece object (hold down the key).",
			"[X] + [Shift]                 Restricts the movement of objects on their own X-axis (hold down the keys).",
			"[Y]                          Restricts the movement of objects on the Y-axis of the referece object (hold down the key).",
			"[Y] + [Shift]                 Restricts the movement of objects on their own Y-axis (hold down the keys).",
			"[Z]                          Adjusts the height of the selected object to the height of the focused object",
			"[P]                          Sets the position of the selected object to the position of the focused object",
			"[Q]                          Switchs between different copy directions (N,E,S,W)",
			"[Shift] + [Q]                 Switchs between different copy directions (up + down)",
			"[Tab]                        Adjusts the selected object to the focused object (Default = orientation)",
			"[G]                          Creates a new object group, selects a saved object group",
			"[Shift] + [G]                Adds a object group to the current selection",
			"[H]                          Restores the last available selection",
			"[R]                          Defines a new reference object (works only with objects within a selection)",
			"[R]                          Replaces a single object or all objects of a selection (works only with objects without a selection)",
			"[T]                          Starts the selection brush for saved objects ([Shift] + mousewheel, [Strg] + mousewheel to adjust)",
			"[Shift] + [T]                Starts the selection brush for map objects ([Shift] + mousewheel, [Strg] + mousewheel to adjust)",
			"[L]                          Starts the delete brush ([Shift] + mousewheel, [Strg] + mousewheel to adjust)",
			"[O]                          Starts the multi brush ([Shift] + mousewheel change size, [Strg] + mousewheel change object distance)",
			"[B]                          Starts the placement brush (if a temporary object is selected)",
			"[B]                          Starts the secondary movement methode (if saved object is in focus or selected)",
			"[K]                          Sets objects damage value to 1 (if a saved object is in focus and not selected)",
			"[V]                          Shows / hides all the UI elements of the X-Cam",
			"[M]                          Opens / closes the map window",
			"[Pause]                      Loads the default windows layout",
			"[Shift] + [Pause]             Saves the current windows layout as the new default layout",
			"[0] (NumPad)                 Resets the random scale- and pitchbank values for the current selected objects",
			"[8] (NumPad)                 Moves an object or selection to the north (in distance of the boundingbox of the referenz object)",
			"[6] (NumPad)                 Moves an object or selection to the east (in distance of the boundingbox of the referenz object)",
			"[2] (NumPad)                 Moves an object or selection to the south (in distance of the boundingbox of the referenz object)",
			"[4] (NumPad)                 Moves an object or selection to the west (in distance of the boundingbox of the referenz object)",
			"[7] (NumPad)                 Moves an object or selection up (in distance of the boundingbox of the referenz object)",
			"[7] (NumPad) + [Alt]         Moves an object or selection up (in distance of the basic grid size)",
			"[1] (NumPad)                 Moves an object or selection down (in distance of the boundingbox of the referenz object)",
			"[1] (NumPad) + [Alt]         Moves an object or selection down (in distance of the basic grid size)",
			"[+] (NumPad)                 Increases the count of the selected favorite object for the brush function",
			"[-] (NumPad)                 Decreases the count of the selected favorite object for the brush function",
			"[Arrow up]                   Scroll up in the favorite list or scroll up in the object type list",
			"[Arrow down]                Scroll down in the favorite list or scroll down in the object type list",
			"[Arrow left]                  Scroll up in the object list",
			"[Arrow right]                 Scroll down in the object list"
		];

lbclear 4305;

while{_i < count _keys} do
{
	_index = lbAdd [4305, (_keys select _i)];lbSetData [4305, _index, str(_i)];
	lbSetPicture [4305, _index, "\a3\Modules_F_Bootcamp\Data\IconHint.paa"];
	lbSetPictureColor [4305, _index, ((cXam_Color_Array select 36) select 0)];
	lbSetTooltip [4305, _index, (_keys select _i)];
	_i = _i + 1;
};

lbSetCurSel [4305,0];