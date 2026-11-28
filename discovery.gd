extends Node2D


@onready var label = $Text

func display_discovery(animal: String):
	label.text = "[wave] You discovered a " + animal + "!!![/wave]"
