extends Control
@onready var themed_timer: Node2D = $Themedtimer
@onready var endless_score: Node2D = $Endlessscore

var timer_end = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label4.visible = false
	if Global.skip == false:
		$Button5.visible = false
	themed_timer.visible = false
	endless_score.visible = false
	if Global.diffculty == 1:
		themed_timer.visible = true
		await themed_timer.Timer(2.0)
		timer_end = true
	if Global.diffculty == 2:
		endless_score.visible = true
		themed_timer.visible = true
		await themed_timer.Timer(1.8)
		timer_end = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label3.text = "Lives: " + str(Global.lives)
	if Global.lives == 0:
		if Global.diffculty == 2:
			if Global.endlessscore > Global.endlesshighscore:
				Global.endlesshighscore = Global.endlessscore
				Global.endlessscore = 0
		get_tree().change_scene_to_file("res://gameover.tscn")
		
	if timer_end:
		Global.lives = 0


func _on_button_5_pressed() -> void:
	Global.skip = false
	get_tree().change_scene_to_file("res://fourteenquestion.tscn")


func _on_button_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true


func _on_button_2_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true


func _on_button_4_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true


func _on_button_3_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true


func _on_label_mouse_entered() -> void:
	$Label.add_theme_color_override("font_color", Color.RED)


func _on_label_mouse_exited() -> void:
	$Label.add_theme_color_override("font_color", Color.WHITE)


func _on_label_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if Global.diffculty == 2:
				Global.endlessscore += 1
				Global.pickrandomlevel()
			else:
				get_tree().change_scene_to_file("res://fourteenquestion.tscn")
