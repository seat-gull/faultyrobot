extends Node2D
@export var raindrop: PackedScene

var spawn_interval = 0.1

func _ready() -> void:
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = spawn_interval
	timer.timeout.connect(spawn_drop)
	timer.start()

func spawn_drop():
	var drop = raindrop.instantiate()
	
	drop.position = Vector2(randf_range(0, get_viewport_rect().size.x), -50)
	
	add_child(drop)
