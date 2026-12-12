extends CanvasLayer
@onready var hearts = [$"HBoxContainer/Heart1",$"HBoxContainer/Heart2",$"HBoxContainer/Heart3"]
@onready var died= get_parent().get_node("died")

var player
func _on_ready():
	died.visible=false
	player= get_parent().get_node("Player")
var health = 3
func updateHealth():
	if health >= 1:
		var atlas = AtlasTexture.new()
		atlas.atlas = preload("res://assets/health.png")
		atlas.region = Rect2(16,0,16,16)
		hearts[health-1].texture = atlas
		await get_tree().create_timer(0.2).timeout
		atlas.region = Rect2(32,0,16,16)
		hearts[health-1] = atlas
		health -= 1
	else:
		print("die")
		died.visible=false
		await get_tree().create_timer(2.5).timeout
		get_tree().change_scene_to_file("res://scenes/title page.tscn")
