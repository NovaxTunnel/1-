extends Node3D

@export var segment_scene: PackedScene
@export var total_segments: int = 20
@export var segment_length: float = 20.0

var segments = []
var last_z = 0.0

func _ready():
    for i in range(total_segments):
        spawn_segment()

func _process(_delta):
    var player_z = get_parent().get_node("Player").global_position.z
    if player_z < last_z + (total_segments * segment_length / 2.0):
        spawn_segment()
        remove_old_segment()

func spawn_segment():
    var seg = segment_scene.instantiate()
    seg.position.z = last_z
    add_child(seg)
    segments.append(seg)
    last_z -= segment_length

func remove_old_segment():
    if segments.size() > total_segments + 5:
        var old = segments.pop_front()
        old.queue_free()
