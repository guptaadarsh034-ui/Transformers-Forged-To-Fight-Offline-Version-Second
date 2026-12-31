extends CharacterBody3D

var driver: Node3D
var driving := false
var speed := 10.0

func _ready() -> void:
	add_to_group("vehicles")
	var hull := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3(2.5, 0.9, 4.0)
	hull.mesh = box
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.75, 0.39, 0.08)
	mat.metallic = 0.65
	hull.material_override = mat
	hull.position.y = 0.75
	add_child(hull)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(2.5, 1.5, 4.0)
	collision.shape = shape
	collision.position.y = 0.75
	add_child(collision)

func toggle_driver(candidate: Node3D) -> void:
	if driving:
		driving = false
		driver = null
		return
	driver = candidate
	driving = true
	driver.global_position = global_position + Vector3(0, 1.2, 0)

func _physics_process(_delta: float) -> void:
	if not driving or not is_instance_valid(driver):
		return
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var local_dir := Vector3(input_dir.x, 0, input_dir.y)
	var forward := -global_transform.basis.z
	var right := global_transform.basis.x
	var direction := (right * local_dir.x + forward * -local_dir.z).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	if direction.length() > 0.1:
		look_at(global_position + direction, Vector3.UP)
	move_and_slide()
	driver.global_position = global_position + Vector3(0, 1.1, 0)
