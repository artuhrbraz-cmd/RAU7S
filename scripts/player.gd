extends CharacterBody3D
class_name RAU7SPlayer

@export var walk_speed := 5.2
@export var sprint_speed := 8.0
@export var jump_velocity := 5.2
@export var mouse_sensitivity := 0.0025
@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/SpringArm3D/Camera3D

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var health := 100
var attack_cooldown := 0.0
var camera_yaw := 0.0
var camera_pitch := -0.22

func _ready() -> void:
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if not OS.has_feature("mobile") else Input.MOUSE_MODE_VISIBLE
    camera_pivot.rotation.x = camera_pitch

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventKey and event.keycode == KEY_ESCAPE and event.pressed:
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
    if event is InputEventMouseButton and event.pressed and not OS.has_feature("mobile"):
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
    if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
        _rotate_camera(event.relative)
    if event is InputEventScreenDrag:
        _rotate_camera(event.relative * 1.25)

func _rotate_camera(delta: Vector2) -> void:
    camera_yaw -= delta.x * mouse_sensitivity
    camera_pitch = clamp(camera_pitch - delta.y * mouse_sensitivity, -0.85, 0.18)
    camera_pivot.rotation = Vector3(camera_pitch, camera_yaw, 0.0)

func _physics_process(delta: float) -> void:
    attack_cooldown = maxf(0.0, attack_cooldown - delta)
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity

    var input_2d := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var basis := camera_pivot.global_transform.basis
    var direction := (basis.x * input_2d.x + -basis.z * input_2d.y)
    direction.y = 0.0
    direction = direction.normalized()

    var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
    if direction.length() > 0.05:
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
        var target_angle := atan2(direction.x, direction.z)
        rotation.y = lerp_angle(rotation.y, target_angle, 12.0 * delta)
    else:
        velocity.x = move_toward(velocity.x, 0.0, walk_speed * 7.0 * delta)
        velocity.z = move_toward(velocity.z, 0.0, walk_speed * 7.0 * delta)

    move_and_slide()
    if Input.is_action_just_pressed("attack") and attack_cooldown <= 0.0:
        attack_cooldown = 0.55
        _perform_attack()

func _perform_attack() -> void:
    var forward := -global_transform.basis.z
    for body in get_tree().get_nodes_in_group("enemies"):
        if body is Node3D and global_position.distance_to(body.global_position) < 2.8:
            var to_enemy := (body.global_position - global_position).normalized()
            if forward.dot(to_enemy) > 0.15 and body.has_method("take_hit"):
                body.take_hit(25, forward)
