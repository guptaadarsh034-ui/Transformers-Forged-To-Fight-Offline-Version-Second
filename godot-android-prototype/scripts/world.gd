extends Node3D

const PLAYER = preload("res://scripts/player.gd")
const ENEMY = preload("res://scripts/npc.gd")
const VEHICLE = preload("res://scripts/vehicle.gd")
const HUD = preload("res://scripts/mobile_hud.gd")

var player: CharacterBody3D
var hud: CanvasLayer
var enemies_left := 3

func _ready() -> void:
	_setup_environment()
	_build_arena()
	player = PLAYER.new()
	player.name = "Player"
	player.position = Vector3(0, 1.2, 8)
	add_child(player)
	var vehicle = VEHICLE.new()
	vehicle.position = Vector3(5, 0.1, 5)
	add_child(vehicle)
	for p in [Vector3(-7, 0.8, -5), Vector3(7, 0.8, -7), Vector3(0, 0.8, -12)]:
		var enemy = ENEMY.new()
		enemy.position = p
		enemy.player = player
		enemy.defeated.connect(_on_enemy_defeated)
		add_child(enemy)
	hud = HUD.new()
	add_child(hud)
	hud.attack_pressed.connect(player.perform_attack)
	hud.interact_pressed.connect(_on_interact)
	hud.set_status("SIGNAL IN THE ASHES  |  HOSTILES: 3")

func _setup_environment() -> void:
	var env := WorldEnvironment.new()
	var data := Environment.new()
	data.background_mode = Environment.BG_COLOR
	data.background_color = Color(0.025, 0.035, 0.055)
	data.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	data.ambient_light_color = Color(0.38, 0.48, 0.62)
	data.ambient_light_energy = 0.8
	data.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.environment = data
	add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -28, 0)
	sun.light_energy = 1.5
	sun.shadow_enabled = true
	add_child(sun)

func _build_arena() -> void:
	_add_box(Vector3(0, -0.5, 0), Vector3(48, 1, 48), Color(0.13, 0.16, 0.19))
	for x in [-18.0, 18.0]:
		for z in [-17.0, -7.0, 4.0, 15.0]:
			_add_box(Vector3(x, 3.5, z), Vector3(5, 7, 5), Color(0.19, 0.23, 0.28))
	for i in range(12):
		var x := -16.0 + float(i) * 2.9
		_add_box(Vector3(x, 0.04, -1), Vector3(1.4, 0.08, 0.18), Color(0.85, 0.63, 0.16))
	for p in [Vector3(-9, 0.6, 3), Vector3(10, 0.6, -10), Vector3(-12, 0.6, -12)]:
		_add_box(p, Vector3(2, 1.2, 2), Color(0.28, 0.34, 0.39))

func _add_box(pos: Vector3, size: Vector3, color: Color) -> void:
	var body := StaticBody3D.new()
	body.position = pos
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.82
	mesh.material_override = mat
	body.add_child(mesh)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	body.add_child(collision)
	add_child(body)

func _on_enemy_defeated() -> void:
	enemies_left = maxi(0, enemies_left - 1)
	hud.set_status("HOSTILES REMAINING: %d" % enemies_left)
	if enemies_left == 0:
		hud.set_status("SECTOR SECURED  |  MISSION COMPLETE")

func _on_interact() -> void:
	player.try_enter_nearby_vehicle(get_children())
