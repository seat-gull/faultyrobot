extends Area2D

var speed = 100
@onready var health = get_parent().get_parent().get_node("health")


func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > get_viewport_rect().size.y + 50:
		queue_free()

func _on_body_entered(body) -> void:
	if body.is_in_group("Player"):
		print("hit")
		health.play("hit")
		await get_tree().create_timer(0.5).timeout
		health.play("gone")
		
		queue_free()
