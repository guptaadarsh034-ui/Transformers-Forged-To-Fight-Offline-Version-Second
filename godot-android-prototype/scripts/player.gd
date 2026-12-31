extends CharacterBody3D

const SPEED := 7.0
const GRAVITY := 22.0
const ATTACK_RANGE := 3.2
var health := 100
var attack_cooldown := 0.0

func _ready() -> void:
	var mesh := MeshInstance3D.new()
	var body_mesh := CapsuleMesh.new()
	body_mesh.radius = 0.48
	body_mesh.height = 1.8
	mesh.mesh = body_mesh
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.12, 0.58, 0.78)
	mat.metallic = 0.72
	mat.roughness = 0.32
	mesh.material_override = mat
	mesh.position.y = 0.9
	add_child(mesh)
	var collision := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.48
	shape.height = 1.8
	collision.shape = shape
	collision.position.y = 0.9
	add_child(collision)
	var camera := Camera3D.new()
	camera.position = Vector3(0, 6.5, 10)
	camera.rotation_degrees = Vector3(-28, 0, 0)
	camera.current = true
	add_child(camera)

func _physics_process(delta: float) -> void:
	attack_cooldown = maxf(0.0, attack_cooldown - delta)
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0.0
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := Vector3(input_dir.x, 0, input_dir.y)
	if direction.length() > 1.0:
		direction = direction.normalized()
	velocity.x = direction.x * SPEED
	velocity.z = direction.z * SPEED
	if direction.length() > 0.1:
		look_at(global_position + direction, Vector3.UP)
	move_and_slide()

func perform_attack() -> void:
	if attack_cooldown > 0.0:
		return
	attack_cooldown = 0.55
	for node in get_tree().get_nodes_in_group("enemies"):
		if node is Node3D and global_position.distance_to(node.global_position) <= ATTACK_RANGE:
			if node.has_method("take_damage"):
				node.take_damage(34)

func try_enter_nearby_vehicle(nodes: Array) -> void:
	for node in nodes:
		if node.is_in_group("vehicles") and global_position.distance_to(node.global_position) < 4.0:
			if node.has_method("toggle_driver"):
				node.toggle_driver(self)
				return

func take_damage(amount: int) -> void:
	health = maxi(0, health - amount)
	if health == 0:
		health = 100
		global_position = Vector3(0, 1.2, 8)
