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


import "core:fmt"
import "core:slice"
import rl "raylib"
import "core:math/rand"

// Constants

SCREEN_WIDTH :: 1000
SCREEN_HEIGHT :: 800

FONT_SIZE_TITLE:: 40

BACKGROUND_COLOR :: rl.Color{254, 217, 164, 255*0.8}

ColorCollection :: struct {
    light_brown: rl.Color,
    dark_brown: rl.Color,
    pink: rl.Color,
}

COLORS := ColorCollection{
    light_brown = rl.Color{115, 69, 1, u8(255*0.8)},
    dark_brown = rl.Color{59, 44, 20, 255},
    pink = rl.Color{252, 170, 191, 255},
}

Circle :: struct {
    x: f32,
    y: f32,
    radius: f32,
    color: rl.Color,
}



main :: proc() {

    rl.SetConfigFlags({.WINDOW_RESIZABLE})

    rl.InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Py Question")
    defer rl.CloseWindow() 
    rl.SetTargetFPS(60)

    sprite := rl.LoadTexture("assets/python-logo.png")
    defer rl.UnloadTexture(sprite)

    sprite_width := f32(sprite.width) 
    sprite_height := f32(sprite.height)

    scale := f32(0.1)

    // Scaled dimensions
    scaled_width := f32(sprite.width) * scale
    scaled_height := f32(sprite.height) * scale
    
    position := rl.Vector2{
        (f32(rl.GetScreenWidth()) - scaled_width) / 2,
        (f32(rl.GetScreenHeight()) - scaled_height) / 2
    }

    rotation := f32(0)

    speed := f32(450.0)  


    // - - - CIRCLES - - - 
    circles := [4]Circle {
        Circle {
            x = f32(rand.int31_max(SCREEN_WIDTH  - 140)),
            y = f32(rand.int31_max(SCREEN_HEIGHT  - 140)),
            radius = 70,
            color = COLORS.light_brown,
        },
        Circle {
            x = f32(rand.int31_max(SCREEN_WIDTH  - 140)),
            y = f32(rand.int31_max(SCREEN_HEIGHT  - 140)),
            radius = 70,
            color = COLORS.dark_brown,
        },
        Circle {
            x = f32(rand.int31_max(SCREEN_WIDTH  - 140)),
            y = f32(rand.int31_max(SCREEN_HEIGHT  - 140)),
            radius = 70,
            color = COLORS.pink,
        },
        Circle {
            x = f32(rand.int31_max(SCREEN_WIDTH  - 140)),
            y = f32(rand.int31_max(SCREEN_HEIGHT  - 140)),
            radius = 70,
            color = rl.RED,
        },

    }


    // = = = = = = = = = = GAME LOOP = = = = = = = = = =    

    for !rl.WindowShouldClose() { // Detect window close button or ESC key
        // HANDLE THE INPUT
        if rl.IsKeyDown(rl.KeyboardKey.UP){
            position.y -= speed * rl.GetFrameTime()
        }

        if rl.IsKeyDown(rl.KeyboardKey.DOWN) {
            position.y += speed * rl.GetFrameTime()
        }
        if rl.IsKeyDown(rl.KeyboardKey.LEFT) {
            position.x -= speed * rl.GetFrameTime()
        }
        if rl.IsKeyDown(rl.KeyboardKey.RIGHT) {
            position.x += speed * rl.GetFrameTime()
        }

        rl.BeginDrawing()
        defer rl.EndDrawing()
        rl.ClearBackground(BACKGROUND_COLOR)

        title :: "MOVE Py and Get a Question!"
        
        rl.DrawText(
            title, rl.GetScreenWidth()/2 - rl.MeasureText(title, FONT_SIZE_TITLE)/2,
            rl.GetScreenHeight()/50,
            FONT_SIZE_TITLE, 
            rl.DARKBROWN
            )


        rl.DrawTextureEx(sprite, position, rotation, scale, rl.WHITE)

        for circle in circles {
            rl.DrawCircle(
                i32(circle.x),
                i32(circle.y),
                circle.radius,
                circle.color
            )
        }



    }


}