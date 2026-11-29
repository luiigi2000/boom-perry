extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	if $DifButton/OptionButton.selected == -1:
		$DifButton/OptionButton.selected = 3
	Autoload.difficulty = $DifButton/OptionButton.selected
	get_tree().change_scene_to_file("res://Scenes/main.tscn")


func _on_dif_button_pressed() -> void:
	$DifButton/OptionButton.show_popup()
