extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label2.text = " "
	if Global.diffculty == 2:
		$Label2.text = "(Your endless score was " + str(Global.endlessscore) + "!)" 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Global.lives = 3
	Global.skip = false
	get_tree().change_scene_to_file("res://firstquestion.tscn")
	

func _on_button_2_pressed() -> void:
	Global.lives = 3
	Global.skip = false
	Global.diffculty = 0
	get_tree().change_scene_to_file("res://control.tscn")
