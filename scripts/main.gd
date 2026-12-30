extends Node3D

const PlayerScript = preload("res://scripts/player.gd")
const EnemyScript = preload("res://scripts/enemy.gd")
const MobileControls = preload("res://scripts/mobile_controls.gd")

var player: CharacterBody3D
var status_label: Label
var time_alive := 0.0

func _ready() -> void:
    _build_environment()
    _build_ground()
    _build_landmarks()
    _spawn_player()
    _spawn_enemies()
    _build_hud()

func _process(delta: float) -> void:
    time_alive += delta
    if status_label and is_instance_valid(player):
        status_label.text = "RAU7S  |  PROTÓTIPO 3D\nVIDA  %03d     INIMIGOS  %02d     TEMPO  %02d:%02d" % [player.health, get_tree().get_nodes_in_group("enemies").size(), int(time_alive) / 60, int(time_alive) % 60]

func _build_environment() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    var sky := Sky.new()
    var sky_mat := ProceduralSkyMaterial.new()
    sky_mat.sky_top_color = Color(0.12, 0.20, 0.29)
    sky_mat.sky_horizon_color = Color(0.62, 0.49, 0.34)
    sky_mat.ground_bottom_color = Color(0.07, 0.075, 0.08)
    sky_mat.ground_horizon_color = Color(0.35, 0.28, 0.21)
    sky.sky_material = sky_mat
    env.sky = sky
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.48, 0.50, 0.55)
    env.ambient_light_energy = 0.55
    env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    env.glow_enabled = true
    env.glow_intensity = 0.35
    world_env.environment = env
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-42, -28, 0)
    sun.light_energy = 1.35
    sun.shadow_enabled = true
    add_child(sun)

func _build_ground() -> void:
    var ground := StaticBody3D.new()
    ground.name = "Ground"
    var mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(100, 100)
    mesh.mesh = plane
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.20, 0.22, 0.19)
    mat.roughness = 1.0
    mat.uv1_scale = Vector3(28, 28, 1)
    mesh.material_override = mat
    ground.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(100, 0.3, 100)
    collision.shape = shape
    collision.position.y = -0.15
    ground.add_child(collision)
    add_child(ground)

func _build_landmarks() -> void:
    var noise := FastNoiseLite.new()
    noise.seed = 7419
    noise.frequency = 0.12
    for i in range(46):
        var angle := float(i) * 2.399
        var radius := 12.0 + float(i % 7) * 3.2
        var x := cos(angle) * radius
        var z := sin(angle) * radius
        var h := 1.5 + absf(noise.get_noise_2d(x, z)) * 5.0
        _make_rock(Vector3(x, h * 0.5 - 0.1, z), Vector3(1.2 + h * 0.25, h, 1.1 + h * 0.2))
    for i in range(18):
        var angle := float(i) * TAU / 18.0
        var x := cos(angle) * 8.0
        var z := sin(angle) * 8.0
        _make_pillar(Vector3(x, 0, z), 2.8 + float(i % 3) * 0.7)

func _make_rock(pos: Vector3, scale_value: Vector3) -> void:
    var body := StaticBody3D.new()
    body.position = pos
    var mesh := MeshInstance3D.new()
    var rock := SphereMesh.new()
    rock.radius = 1.0
    rock.height = 2.0
    mesh.mesh = rock
    mesh.scale = scale_value
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.24, 0.25, 0.24)
    mat.roughness = 0.96
    mesh.material_override = mat
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = scale_value * 1.8
    collision.shape = shape
    body.add_child(collision)
    add_child(body)

func _make_pillar(pos: Vector3, height: float) -> void:
    var body := StaticBody3D.new()
    body.position = pos
    var mesh := MeshInstance3D.new()
    var cylinder := CylinderMesh.new()
    cylinder.top_radius = 0.42
    cylinder.bottom_radius = 0.58
    cylinder.height = height
    mesh.mesh = cylinder
    mesh.position.y = height * 0.5
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.34, 0.31, 0.26)
    mat.roughness = 0.88
    mesh.material_override = mat
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := CylinderShape3D.new()
    shape.radius = 0.58
    shape.height = height
    collision.shape = shape
    collision.position.y = height * 0.5
    body.add_child(collision)
    add_child(body)

func _spawn_player() -> void:
    player = PlayerScript.new()
    player.name = "Player"
    player.position = Vector3(0, 1.2, 0)
    add_child(player)
    var mesh := MeshInstance3D.new()
    var capsule := CapsuleMesh.new()
    capsule.radius = 0.42
    capsule.height = 1.85
    mesh.mesh = capsule
    mesh.position.y = 0.93
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.12, 0.23, 0.29)
    mat.metallic = 0.28
    mat.roughness = 0.48
    mesh.material_override = mat
    player.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := CapsuleShape3D.new()
    shape.radius = 0.42
    shape.height = 1.85
    collision.shape = shape
    collision.position.y = 0.93
    player.add_child(collision)
    var pivot := Node3D.new()
    pivot.name = "CameraPivot"
    pivot.position.y = 1.55
    player.add_child(pivot)
    var spring := SpringArm3D.new()
    spring.spring_length = 5.2
    spring.margin = 0.2
    pivot.add_child(spring)
    var camera := Camera3D.new()
    camera.current = true
    camera.fov = 72.0
    spring.add_child(camera)

func _spawn_enemies() -> void:
    for i in range(5):
        var enemy := EnemyScript.new()
        enemy.name = "Sentinel_%02d" % i
        var angle := float(i) * TAU / 5.0
        enemy.position = Vector3(cos(angle) * 15.0, 1.0, sin(angle) * 15.0)
        enemy.target = player
        add_child(enemy)

func _build_hud() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)
    var panel := PanelContainer.new()
    panel.position = Vector2(18, 18)
    panel.custom_minimum_size = Vector2(370, 70)
    layer.add_child(panel)
    status_label = Label.new()
    status_label.add_theme_font_size_override("font_size", 17)
    status_label.text = "RAU7S  |  INICIANDO..."
    panel.add_child(status_label)
    var controls := MobileControls.new()
    layer.add_child(controls)
    var help := Label.new()
    help.text = "WASD mover  •  SHIFT correr  •  ESPAÇO pular  •  E / clique atacar"
    help.position = Vector2(18, -38)
    help.anchor_top = 1.0
    help.anchor_bottom = 1.0
    help.add_theme_font_size_override("font_size", 14)
    layer.add_child(help)
