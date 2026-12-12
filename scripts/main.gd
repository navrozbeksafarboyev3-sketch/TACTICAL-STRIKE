extends Node3D

const PlayerController = preload("res://scripts/player.gd")
const TrainingBot = preload("res://scripts/bot.gd")

func _ready() -> void:
	_build_arena()
	var player = PlayerController.new()
	player.name = "Player"
	player.position = Vector3(0, 1.2, 5)
	add_child(player)
	var bot = TrainingBot.new()
	bot.name = "TrainingBot"
	bot.position = Vector3(0, 1, -5)
	add_child(bot)

func _build_arena() -> void:
	var floor_body := StaticBody3D.new()
	floor_body.name = "ArenaFloor"
	var floor_mesh := MeshInstance3D.new()
	var plane := BoxMesh.new()
	plane.size = Vector3(32, 1, 32)
	floor_mesh.mesh = plane
	var floor_material := StandardMaterial3D.new()
	floor_material.albedo_color = Color(0.20, 0.24, 0.29)
	floor_mesh.material_override = floor_material
	floor_body.add_child(floor_mesh)
	var floor_collision := CollisionShape3D.new()
	var floor_shape := BoxShape3D.new()
	floor_shape.size = plane.size
	floor_collision.shape = floor_shape
	floor_body.add_child(floor_collision)
	floor_body.position.y = -0.5
	add_child(floor_body)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, -25, 0)
	sun.light_energy = 1.3
	add_child(sun)

	var world := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	environment.sky = Sky.new()
	environment.sky.sky_material = ProceduralSkyMaterial.new()
	world.environment = environment
	add_child(world)
