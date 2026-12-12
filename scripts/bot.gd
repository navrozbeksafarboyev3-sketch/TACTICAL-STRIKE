extends CharacterBody3D

var health := 100
var body_mesh: MeshInstance3D

func _ready() -> void:
	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.45
	shape.height = 1.8
	collision.shape = shape
	add_child(collision)
	body_mesh = MeshInstance3D.new()
	var capsule_mesh := CapsuleMesh.new()
	capsule_mesh.radius = 0.45
	capsule_mesh.height = 1.8
	body_mesh.mesh = capsule_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.75, 0.18, 0.12)
	body_mesh.material_override = material
	add_child(body_mesh)

func take_damage(amount: int) -> void:
	health -= amount
	if health <= 0:
		health = 100
		global_position = Vector3(randf_range(-10, 10), 1, randf_range(-10, 10))
