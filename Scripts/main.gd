extends Node2D


@onready var cam = $MainCamera
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MainCamera.make_current()
	spawn_bubbles()
	Autoload.main = self
	while true:
		await get_tree().create_timer(randf_range(2,10)).timeout
		var mine = preload("res://mine.tscn").instantiate()
		add_child(mine)
	


func spawn_bubbles():
	add_child(preload("res://bubble_image.tscn").instantiate())
