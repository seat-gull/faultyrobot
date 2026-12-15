extends CanvasLayer
@onready var hearts = [$"HBoxContainer/Heart1",$"HBoxContainer/Heart2",$"HBoxContainer/Heart3"]
@onready var died= get_parent().get_node("died")
var player

func _ready():
	died.visible=false
	player= get_parent().get_node("Player")
var health = 3
func updateHealth():
	if health >= 2:
		var atlas = AtlasTexture.new()
		atlas.atlas = preload("res://assets/health.png")
		atlas.region = Rect2(16,0,16,16)
		hearts[health-1].texture = atlas
		await get_tree().create_timer(0.2).timeout
		atlas.region = Rect2(32,0,16,16)
		hearts[health-1] = atlas
		health -= 1
	else:
		var atlas = AtlasTexture.new()
		atlas.atlas = preload("res://assets/health.png")
		atlas.region = Rect2(16,0,16,16)
		hearts[health-1].texture = atlas
		await get_tree().create_timer(0.2).timeout
		atlas.region = Rect2(32,0,16,16)
		hearts[health-1] = atlas
		health -= 1
		await get_tree().create_timer(1).timeout
		died.show()
		await get_tree().create_timer(2.5).timeout
		get_tree().change_scene_to_file("res://scenes/title page.tscn")
