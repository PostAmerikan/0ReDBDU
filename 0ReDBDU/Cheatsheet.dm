/*https://www.byond.com/forum/post/1516478

+/- 16,777,216 is the largest number BYOND can handle without floating points

name: The text string representing the name of the mob.

desc: A description or examination text for the mob.

icon: The .dmi file assigned to represent the mob visually.

icon_state: The specific state string inside the icon file currently displayed.

dir: The facing direction (NORTH, SOUTH, EAST, WEST, etc.).

loc: The current location (atom, turf, or coordinates) where the mob resides.x, y, z: The numerical map coordinates of
the mob's position.

density: A boolean (0 or 1) determining if the mob blocks movement.

opacity: A boolean determining if the mob blocks sight/light.

luminosity: The brightness level emitted by the mob.

contents: A list containing other objects or atoms currently held inside the mob's inventory.

verbs: A list of verbs (actions/commands) currently available to the mob.

vars: An associative list containing all variable names and their values for that specific mob instance.

client: A reference to the connected client object if a player is controlling the mob (null for NPCs).

key: The player key associated with the mob, used for logging in and transferring control.

ckey: The canonical (lowercase, punctuation-stripped) version of the player's key.

parent_type: A path variable determining what parent object type the mob inherits from (defaults to /atom/movable).

type: Contains the type path of the mob (e.g., /mob/player).

tag: An optional unique text identifier used to locate the mob via locate().*/