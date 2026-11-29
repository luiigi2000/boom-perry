extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Text.text = "[wave]" + "You popped a total of " + str(Autoload.score) + " bubbles!" + "[/wave]"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Autoload.reset()
	if $DifButton/OptionButton.selected != -1:
		Autoload.difficulty = $DifButton/OptionButton.selected
	get_tree().change_scene_to_file("res://Scenes/main.tscn")


func _on_dif_button_pressed() -> void:
	$DifButton/OptionButton.show_popup()
