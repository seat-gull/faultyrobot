extends StaticBody2D

@onready var player= get_parent().get_node("Player")
var hook_pos = Vector2()
var hooked = false
var arm_length = 500
var current_arm_length
func _on_ready() -> void:
	arm_length=current_arm_length

func _physics_process(delta):
	print("position")
	hook()
	queue_redraw()
	if hooked:
		pass
func hook():
	$Raycast.look_at(player.global_position)
	if Input.is_action_just_pressed("interact"):
		hook_pos= get_hook_pos()
		if hook_pos:
			hooked = true
			current_arm_length=global_position.distance_to(hook_pos)

func get_hook_pos():
	for Ray in $Raycast.get_child(1):
		if Ray.is_colliding():
			return Ray.get_collision_point()
		
