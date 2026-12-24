extends VehicleBody3D

@export var target_speed: float = 0.5

func _physics_process(delta):
    linear_velocity.z = -target_speed
    var space_state = get_world_3d().direct_space_state
    var query = PhysicsRayQueryParameters3D.create(global_position, global_position + -global_transform.basis.z * 10.0)
    var result = space_state.intersect_ray(query)
    if result:
        apply_steering(0.5)
    else:
        apply_steering(0.0)
