extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label2.text = " "
	$Label3.visible = false
	if Global.diffculty == 2:
		if Global.endlessscore > Global.endlesshighscore:
				Global.endlesshighscore = Global.endlessscore
				$Label3.visible = true
		$Label2.text = "(Your endless score was " + str(Global.endlessscore) + "!)" 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	Global.lives = 3
	Global.skip = false
	Global.endlessscore = 0
	get_tree().change_scene_to_file("res://firstquestion.tscn")
	

func _on_button_2_pressed() -> void:
	Global.lives = 3
	Global.skip = false
	Global.diffculty = 0
	Global.endlessscore = 0
	get_tree().change_scene_to_file("res://control.tscn")
