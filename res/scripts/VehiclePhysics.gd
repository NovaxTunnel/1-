extends VehicleBody3D

@export var suspension_rest_dist: float = 0.35
@export var spring_strength: float = 450.0
@export var spring_damping: float = 25.0

@onready var wheels = [$WheelFL, $WheelFR, $WheelRL, $WheelRR]

func _physics_process(delta: float):
    for wheel in wheels:
        if wheel is RayCast3D:
            _apply_suspension_force(wheel, delta)
    
    var speed = linear_velocity.length()
    apply_central_force(-global_transform.basis.z * speed * 0.8)

func _apply_suspension_force(ray: RayCast3D, delta: float):
    if ray.is_colliding():
        var contact_point = ray.get_collision_point()
        var distance = ray.global_position.distance_to(contact_point)
        var spring_dir = -ray.global_transform.basis.y
        var compression = suspension_rest_dist - distance
        var spring_force = compression * spring_strength
        var velocity = get_velocity_at_point(contact_point)
        var damping_force = velocity.dot(spring_dir) * spring_damping
        var total_force = (spring_force - damping_force) * spring_dir
        apply_force(total_force, ray.global_position - global_position)
