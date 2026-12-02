/*
	These are simple defaults for your project.
 */

world
	fps = 25		// 25 frames per second
	icon_size = 32	// 32x32 icon size by default

	view = 9		// show up to 9 tiles outward from center (19x19 view)

	mob = /mob/uninitialized

	name="reDBDU alpha";status="<b><br><font size=-2>Testing</font><br></b>"
	hub="RazzKojiro.DragonballDestinyUnleashed";hub_password="Cooper21!";visibility=1

	//Tick()

mob
	//step_size = 8 // Make mobs move 8 pixels per tick when walking
	step_size = 4        // Allows smooth 4-pixel movement increments
	bound_x = 4          // Shrink the bounding box from the left edge
	bound_y = 4          // Shrink the bounding box from the bottom edge
	bound_width = 18     // Leave room for sprites to overlap visually
	bound_height = 26

	Move()

		if(!initialized)
			return

		..()

obj
	step_size = 8 // Make objects move 8 pixels per tick when walking
