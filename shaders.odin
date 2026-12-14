// ----------------------------------------------------------------------------------------------------
// head

package main

import rl "vendor:raylib"

// ----------------------------------------------------------------------------------------------------
// consts

SCREEN_WIDTH :: 640
SCREEN_HEIGHT :: 480

SCREEN_BACKGROUND_COLOR :: rl.Color{0, 50, 70, 255}

SPHERE_SIZE :: 5.0

// ----------------------------------------------------------------------------------------------------
// types

// ----------------------------------------------------------------------------------------------------
// vars

shader: rl.Shader
camera: rl.Camera3D

// ----------------------------------------------------------------------------------------------------
// procs

// ----------------------------------------------------------------------------------------------------
// begin
main :: proc() {
	rl.SetConfigFlags({.VSYNC_HINT})

	rl.InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "")
	defer rl.CloseWindow()
	
	shader = rl.LoadShader("shaders/vs.glsl", "shaders/fs.glsl")
	defer rl.UnloadShader(shader)

	lightSource := [3]f32{1,1,1}
	lightSourceLoc := rl.GetShaderLocation(shader, "u_lightSource")

	camera = rl.Camera3D{
		{100, 100, 100},
		0,
		{0, 1, 0},
		20,
		.ORTHOGRAPHIC
	}
	
	for !rl.WindowShouldClose() {
		lightSource = rl.Vector3RotateByAxisAngle(lightSource, {0,1,0}, 0.01)
		rl.SetShaderValue(shader, lightSourceLoc, &lightSource, .VEC3)

		rl.BeginDrawing()
		defer rl.EndDrawing()

		rl.ClearBackground(SCREEN_BACKGROUND_COLOR)
		rl.DrawRectangle(25, 25, SCREEN_WIDTH-50, SCREEN_HEIGHT-50, rl.BLACK)

		rl.BeginMode3D(camera)
		defer rl.EndMode3D()

		rl.DrawSphereEx(lightSource*SPHERE_SIZE, 0.1, 32, 32, rl.BEIGE)

		rl.BeginShaderMode(shader)
		defer rl.EndShaderMode()

		rl.DrawSphereEx(0, SPHERE_SIZE, 32, 32, 0)
	}
}
// ----------------------------------------------------------------------------------------------------
// end
