extends Area2D

var speed = 100
@onready var killzone: Area2D = $"../../Killzone"


func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > get_viewport_rect().size.y + 50:
		queue_free()

func _on_body_entered(body) -> void:
	if body.is_in_group("Player"):
		killzone.killPlayer()
		queue_free()
	else:
		queue_free()
