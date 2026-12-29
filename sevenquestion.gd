extends Control
@onready var themed_timer: Node2D = $Themedtimer
@onready var endless_score: Node2D = $Endlessscore

var timer_end = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label11.visible = false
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
	$Label10.text = "Lives: " + str(Global.lives)
	if Global.lives == 0:
		if Global.diffculty == 2:
			if Global.endlessscore > Global.endlesshighscore:
				Global.endlesshighscore = Global.endlessscore
				Global.endlessscore = 0
		get_tree().change_scene_to_file("res://gameover.tscn")
		
	if timer_end:
		Global.lives = 0


func _on_label_7_mouse_entered() -> void:
	$Label7.visible = true
	$Label7.text = "NO."


func _on_label_7_mouse_exited() -> void:
	$Label7.text = " "


func _on_label_7_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.lives -= 1
			$Label11.visible = true


func _on_label_9_mouse_entered() -> void:
	$Label9.text = "NO NO NO"

func _on_label_9_mouse_exited() -> void:
	$Label9.text = " "

func _on_label_9_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.lives -= 1
			$Label11.visible = true


func _on_label_6_mouse_entered() -> void:
	$Label6.text = "lwk I'm dead"


func _on_label_6_mouse_exited() -> void:
	$Label6.text = " "


func _on_label_6_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.lives -= 1
			$Label11.visible = true


func _on_label_8_mouse_entered() -> void:
	$Label8.text = "here!"


func _on_label_8_mouse_exited() -> void:
	$Label8.text = " "


func _on_label_8_gui_input(event: InputEvent) -> void: # correct one
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if Global.diffculty == 2:
				Global.endlessscore += 1
				Global.pickrandomlevel()
			else:
				get_tree().change_scene_to_file("res://eightquestion.tscn")


func _on_label_5_mouse_entered() -> void:
	$Label5.text = "you doing great? I am"


func _on_label_5_mouse_exited() -> void:
	$Label5.text = " "


func _on_label_5_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.lives -= 1
			$Label11.visible = true


func _on_label_4_mouse_entered() -> void:
	$Label4.text = "hey wsg"


func _on_label_4_mouse_exited() -> void:
	$Label4.text = " "


func _on_label_4_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.lives -= 1
			$Label11.visible = true


func _on_label_3_mouse_entered() -> void:
	$Label3.text = "NOT HERE!"


func _on_label_3_mouse_exited() -> void:
	$Label3.text = " "


func _on_label_3_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.lives -= 1
			$Label11.visible = false
