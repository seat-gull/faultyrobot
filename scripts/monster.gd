extends StaticBody2D

#@onready var player= get_parent().get_node("Player")
#var hook_pos = Vector2()
#var SPEED = 400
#var hooked = false
#var arm_length = 500
#var current_arm_length
#var motion = Vector2()
#func _on_ready() -> void:
	#arm_length=current_arm_length
#func move(delta):
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if Input.is_action_pressed("ui_right"):
		#velocity.x = direction * SPEED
	#elif Input.is_action_pressed("ui_left"):
		#velocity.y = direction * SPEED
	#else:
		#motion.x=0
		#motion.y=0
#
#func _physics_process(delta):
	#hook()
	#queue_redraw()
	#if hooked:
		#swing(delta)
		#motion *= 0.9 #speed
	#move_and_slide()
#func _draw():
	#var pos= global_position
	#if hooked:
		#draw_line(Vector2(0,0),to_local(hook_pos),Color(),3,true)
	#else:
		#return
		#
		#var colliding= $Raycast.is_colliding()
		#var collide_point= $Raycast.get_collision_point()
		#if colliding and pos.distance_to(collide_point)<arm_length:
			#draw_line(Vector2(0,0),to_local(collide_point),Color(1,1,1,0.25),0.5, true)
			#
#func hook():
	#$Raycast.look_at(player.global_position)
	#if Input.is_action_just_pressed("interact"):
		#hook_pos= get_hook_pos()
		#if hook_pos:
			#hooked = true
			#current_arm_length=global_position.distance_to(hook_pos)
#
#func get_hook_pos():
	#for Ray in $Raycast.get_children():
		#if Ray.is_colliding():
			#return Ray.get_collision_point()
#
#func swing(delta):
	#var radius = global_position-hook_pos
	#if motion.length() < 0.01 or radius.length()< 10:return
	#var angle = acos(radius.dot(motion)/(radius.length()*motion.length()))
	#var radius_vel = cos(angle) * motion.length()
	#motion += radius.normalized() - radius_vel
	#
	#if global_position.distance_to(hook_pos) > current_arm_length:
		#global_position = hook_pos + radius.normalized() * current_arm_length
	#motion += (hook_pos-global_position).normalized() * 3000 * delta
			
	
	
		
