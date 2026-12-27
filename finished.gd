extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label4.visible = false
	if Global.hardcoreunlocked == false:
		$Label4.visible = true
		Global.hardcoreunlocked = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label2.text = "You had " + str(Global.lives) + " lives left"


func _on_button_pressed() -> void:
	Global.lives = 3
	Global.skip = false
	get_tree().change_scene_to_file("res://firstquestion.tscn")


func _on_button_2_pressed() -> void:
	Global.lives = 3
	Global.skip = false
	get_tree().change_scene_to_file("res://control.tscn")
