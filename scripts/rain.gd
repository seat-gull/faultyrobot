extends Node2D
@export var raindrop: PackedScene
@onready var clouds: Sprite2D = $"../Underground/CloudBox/clouds/Clouds"
var timer = Timer.new()
var spawn_interval = 0.1


func _ready() -> void:
	clouds.visible=false
	await get_tree().create_timer(10).timeout
	clouds.show()
	await get_tree().create_timer(5).timeout
	rainstorm()
	await get_tree().create_timer(5).timeout
	clouds.hide()
	timer.stop()

func rainstorm():
	add_child(timer)
	timer.wait_time = spawn_interval
	timer.timeout.connect(spawn_drop)
	timer.start()
	
func spawn_drop():
	var drop = raindrop.instantiate()
	drop.position = Vector2(randf_range(0, get_viewport_rect().size.x), -50)
	add_child(drop)
