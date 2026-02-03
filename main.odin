package py_question

// ***** IDEA PARKING LOT *****
// ▗▄▄▄▖▗▖  ▗▖▗▄▄▄▖▗▖  ▗▖▗▄▄▄▖▗▄▄▄▖ ▗▄▄▖
// ▐▌   ▐▛▚▖▐▌▐▌   ▐▛▚▞▜▌  █  ▐▌   ▐▌
// ▐▛▀▀▘▐▌ ▝▜▌▐▛▀▀▘▐▌  ▐▌  █  ▐▛▀▀▘ ▝▀▚▖
// ▐▙▄▄▖▐▌  ▐▌▐▙▄▄▖▐▌  ▐▌▗▄█▄▖▐▙▄▄▖▗▄▄▞▘

// As Enemies for the game we can use Other languages logos
// They will have power according to real life, for example
// C++ very powerful and heavy, capable of more damage
// C very powerful and light, speed, capable of damage, but it kills himself too,
// and shouts "Null Pointer!!" or "SEGMENTATION FAULT!!" something like that, funny
// The we have Rust, porwerful too, we can Lua, we can have OCaml, Scala, JavaScript

//  ---------------- PURPOSE OF THE GAME ----------------
// Answer as many questions as possible, correctly,
// while avoiding getting killed by The enemy Languages!
//  -----------------------------------------------------


import "core:fmt"
import "core:math/rand"
import "core:slice"
import rl "raylib"

// Constants

SCREEN_WIDTH :: 1200
SCREEN_HEIGHT :: 800

FONT_SIZE_TITLE :: 30

BACKGROUND_COLOR :: rl.Color{254, 217, 164, 255 * 0.8}

// FONT FAMILY
font_size := f32(80)
custom_font := rl.LoadFontEx(
	"./resources/fonts/0xProtoNerdFontMono-Regular.ttf",
	i32(font_size),
	nil,
	0,
)

ColorCollection :: struct {
	light_brown: rl.Color,
	dark_brown:  rl.Color,
	pink:        rl.Color,
}

COLORS := ColorCollection {
	light_brown = rl.Color{115, 69, 1, u8(255 * 0.8)},
	dark_brown  = rl.Color{59, 44, 20, 255},
	pink        = rl.Color{252, 170, 191, 255},
}

Circle :: struct {
	x:      f32,
	y:      f32,
	radius: f32,
	color:  rl.Color,
	id:     i8,
}


main :: proc() {

	// rl.SetConfigFlags({.WINDOW_RESIZABLE})

	rl.InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Py Question")
	defer rl.CloseWindow()
	rl.SetTargetFPS(60)

	sprite := rl.LoadTexture("resources/images/python-logo.png")
	defer rl.UnloadTexture(sprite)

	sprite_width := f32(sprite.width)
	sprite_height := f32(sprite.height)

	scale := f32(0.1)

	// Scaled dimensions
	scaled_width := f32(sprite.width) * scale
	scaled_height := f32(sprite.height) * scale

	sprite_position := rl.Vector2 {
		(f32(rl.GetScreenWidth()) - scaled_width) / 2,
		(f32(rl.GetScreenHeight()) - scaled_height) / 2,
	}

	rotation := f32(0)

	speed := f32(450.0)


	title :: "MOVE Py and Get a Question!"

	title_position := rl.Vector2 {
		f32((rl.GetScreenWidth() - rl.MeasureText(title, FONT_SIZE_TITLE)) / 2),
		10, // or whatever top margin you want
	}


	// - - - CIRCLES - - -
	circles := [4]Circle {
		Circle {
			x = f32(rand.int31_max(SCREEN_WIDTH - 1)),
			y = f32(rand.int31_max(SCREEN_HEIGHT - 1)),
			radius = 40,
			color = COLORS.light_brown,
		},
		Circle {
			x = f32(rand.int31_max(SCREEN_WIDTH - 1)),
			y = f32(rand.int31_max(SCREEN_HEIGHT - 1)),
			radius = 40,
			color = COLORS.dark_brown,
		},
		Circle {
			x = f32(rand.int31_max(SCREEN_WIDTH - 1)),
			y = f32(rand.int31_max(SCREEN_HEIGHT - 1)),
			radius = 40,
			color = COLORS.pink,
		},
		Circle {
			x = f32(rand.int31_max(SCREEN_WIDTH - 1)),
			y = f32(rand.int31_max(SCREEN_HEIGHT - 1)),
			radius = 40,
			color = rl.RED,
		},
	}

	counter := 1

	for &circle in circles {
		circle.id += i8(counter)
		counter += 1
	}


	// = = = = = = = = = = GAME LOOP = = = = = = = = = =
	for !rl.WindowShouldClose() { 	// Detect window close button or ESC key
		// HANDLE THE INPUT
		if rl.IsKeyDown(rl.KeyboardKey.UP) {
			sprite_position.y -= speed * rl.GetFrameTime()
		}

		if rl.IsKeyDown(rl.KeyboardKey.DOWN) {
			sprite_position.y += speed * rl.GetFrameTime()
		}
		if rl.IsKeyDown(rl.KeyboardKey.LEFT) {
			sprite_position.x -= speed * rl.GetFrameTime()
		}
		if rl.IsKeyDown(rl.KeyboardKey.RIGHT) {
			sprite_position.x += speed * rl.GetFrameTime()
		}

		// = = = = = = = = = = = = = = = = = = = = = = = = =
		// Contain the SPRITE INSIDE THE SCREEN
		// = = = = = = = = = = = = = = = = = = = = = = = = =


		if sprite_position.y > f32(rl.GetScreenHeight() - i32(scaled_height)) {
			sprite_position.y = f32(rl.GetScreenHeight() - i32(scaled_height))
		}

		if sprite_position.y < 0 {
			sprite_position.y = 0
		}

		if sprite_position.x < 0 {
			sprite_position.x = 0
		}

		if sprite_position.x > f32(rl.GetScreenWidth() - i32(scaled_width)) {
			sprite_position.x = f32(rl.GetScreenWidth() - i32(scaled_width))
		}


		// = = = = = = = = = = = = = = = = = = = = = = = = =
		// Check if Sprite (PLAYER) touches a Circle
		// = = = = = = = = = = = = = = = = = = = = = = = = =
		rect := rl.Rectangle{300, 200, 100, 100}

		rect_position := rl.Vector2{rect.x, rect.y}

		rl.DrawRectangle(i32(rect.x), i32(rect.y), i32(rect.width), i32(rect.height), rl.GREEN)


		rl.DrawTextEx(custom_font, title, title_position, FONT_SIZE_TITLE, 0, rl.DARKBROWN)

		// --- DRAWING THE CIRCLES ---
		for &circle in circles {
			rl.DrawCircle(i32(circle.x), i32(circle.y), circle.radius, circle.color)
		}


		// --- DRAWING THE PLAYER ---

		rl.DrawTextureEx(sprite, sprite_position, rotation, scale, rl.WHITE)


		// --- COLLISION ---
		check_collision(&rect_position, &sprite_position, sprite)


		// = = = = = = = = = = = = = = BEGIN DRAWING = = = = = = = = = = =

		rl.BeginDrawing()
		defer rl.EndDrawing()

		rl.ClearBackground(BACKGROUND_COLOR)

	}
}

check_collision :: proc(object_pos, player_pos: ^rl.Vector2, player: rl.Texture2D) {
	distance := rl.Vector2Distance(object_pos^, player_pos^)
	max_distance := (f32(player.width) / 9)
	// Check collision between rectangle and rect
	message :cstring = "You died!"

	if distance < max_distance {
		// Collision detected!
		x_pos := f32(rl.GetScreenWidth() / 2 - (rl.MeasureText(message, 50))/2)
		y_pos : f32= 40
		draw_collision_message(custom_font, message, {x_pos, y_pos})
	}
}

draw_collision_message :: proc(font: rl.Font, message: cstring, position: rl.Vector2) {
	rl.DrawTextEx(font, message, position, 50, 0, rl.DARKBROWN)
}
