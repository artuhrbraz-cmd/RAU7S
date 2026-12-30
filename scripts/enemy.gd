extends CharacterBody3D
class_name RAU7SEnemy

var target: Node3D
var health := 75
var speed := 2.1
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var hit_flash := 0.0
var material: StandardMaterial3D

func _ready() -> void:
    add_to_group("enemies")
    material = StandardMaterial3D.new()
    material.albedo_color = Color(0.35, 0.12, 0.09)
    material.roughness = 0.78
    var mesh := MeshInstance3D.new()
    var capsule := CapsuleMesh.new()
    capsule.radius = 0.48
    capsule.height = 1.8
    mesh.mesh = capsule
    mesh.position.y = 0.9
    mesh.material_override = material
    add_child(mesh)
    var shape := CollisionShape3D.new()
    var capsule_shape := CapsuleShape3D.new()
    capsule_shape.radius = 0.48
    capsule_shape.height = 1.8
    shape.shape = capsule_shape
    shape.position.y = 0.9
    add_child(shape)

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta
    if is_instance_valid(target):
        var offset := target.global_position - global_position
        offset.y = 0.0
        if offset.length() > 1.6:
            var dir := offset.normalized()
            velocity.x = dir.x * speed
            velocity.z = dir.z * speed
            rotation.y = atan2(dir.x, dir.z)
        else:
            velocity.x = move_toward(velocity.x, 0.0, 8.0 * delta)
            velocity.z = move_toward(velocity.z, 0.0, 8.0 * delta)
    move_and_slide()

func take_hit(damage: int, impulse: Vector3) -> void:
    health -= damage
    velocity += impulse * 4.0
    material.albedo_color = Color(0.95, 0.3, 0.12)
    hit_flash = 0.12
    if health <= 0:
        queue_free()

func _process(delta: float) -> void:
    if hit_flash > 0.0:
        hit_flash -= delta
        if hit_flash <= 0.0:
            material.albedo_color = Color(0.35, 0.12, 0.09)
