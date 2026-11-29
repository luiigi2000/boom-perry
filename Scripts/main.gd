extends Node2D


@onready var cam = $MainCamera
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MainCamera.make_current()
	spawn_bubbles()
	Autoload.main = self
	print(12-2*Autoload.difficulty)
	while true:
		if not Autoload.difficulty == 1:
			await get_tree().create_timer(randf_range(1,14-2*Autoload.difficulty)).timeout
		else:
			await get_tree().create_timer(randf_range(1,20)).timeout
		var mine = preload("res://Scenes/mine.tscn").instantiate()
		add_child(mine)
	


func spawn_bubbles():
	add_child(preload("res://Scenes/bubble_image.tscn").instantiate())
	for mine in get_tree().get_nodes_in_group("mine"):
		mine.explode()
