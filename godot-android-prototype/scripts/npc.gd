extends CharacterBody3D

signal defeated
var player: Node3D
var health := 100
var attack_timer := 0.0
var move_speed := 2.8

func _ready() -> void:
	add_to_group("enemies")
	var mesh := MeshInstance3D.new()
	var shape_mesh := CapsuleMesh.new()
	shape_mesh.radius = 0.5
	shape_mesh.height = 1.8
	mesh.mesh = shape_mesh
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.72, 0.16, 0.09)
	mat.metallic = 0.82
	mat.roughness = 0.28
	mesh.material_override = mat
	mesh.position.y = 0.9
	add_child(mesh)
	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.5
	shape.height = 1.8
	collision.shape = shape
	collision.position.y = 0.9
	add_child(collision)

func _physics_process(delta: float) -> void:
	if health <= 0 or not is_instance_valid(player):
		return
	attack_timer = maxf(0.0, attack_timer - delta)
	var offset := player.global_position - global_position
	offset.y = 0
	var distance := offset.length()
	if distance > 2.0 and distance < 24.0:
		var dir := offset.normalized()
		velocity.x = dir.x * move_speed
		velocity.z = dir.z * move_speed
		look_at(global_position + dir, Vector3.UP)
	else:
		velocity.x = move_toward(velocity.x, 0.0, 8.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 8.0 * delta)
	if not is_on_floor():
		velocity.y -= 22.0 * delta
	else:
		velocity.y = 0
	move_and_slide()
	if distance <= 2.2 and attack_timer <= 0.0:
		attack_timer = 1.1
		player.take_damage(8)

func take_damage(amount: int) -> void:
	if health <= 0:
		return
	health -= amount
	if health <= 0:
		queue_free()
		defeated.emit()
