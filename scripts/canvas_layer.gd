extends CanvasLayer
@onready var hearts = [$"HBoxContainer/Heart1",$"HBoxContainer/Heart2",$"HBoxContainer/Heart3"]
@onready var died= get_parent().get_node("died")
@onready var player = get_parent().get_node("Player")

func _ready():
	died.visible=false
var health = 3
func updateHealth():
	if health > 0:
		var atlas = AtlasTexture.new()
		atlas.atlas = preload("res://assets/health.png")
		#Make heart white
		atlas.region = Rect2(16,0,16,16)
		hearts[health-1].texture = atlas
		await get_tree().create_timer(0.2).timeout
		#Make heart black
		atlas.region = Rect2(32,0,16,16)
		hearts[health-1] = atlas
		health -= 1
	if health < 1:
		player.can_move = false
		await get_tree().create_timer(0.5).timeout
		
		died.show()	
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_file("res://scenes/title page.tscn")
