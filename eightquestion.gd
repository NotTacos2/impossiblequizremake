extends Control
@onready var themed_timer: Node2D = $Themedtimer

var timer_end = false
var buttonclicked = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Button2.visible = false
	themed_timer.visible = false
	if Global.diffculty == 1:
		themed_timer.visible = true
		await themed_timer.Timer(2.0)
		timer_end = true
	if Global.diffculty == 2:
		themed_timer.visible = true
		await themed_timer.Timer(1.8)
		timer_end = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label3.text = "Lives: " + str(Global.lives)
	if Global.lives <= 0:
		get_tree().change_scene_to_file("res://gameover.tscn")
		
	if timer_end:
		Global.lives = 0
		get_tree().change_scene_to_file("res://gameover.tscn")

func _on_label_8_mouse_entered() -> void:
	if buttonclicked == true:
		Global.lives -= 3


func _on_button_pressed() -> void:
	$Button2.visible = true
	buttonclicked = true
	$Label2.text = "Click the other side button\n Don't touch anything else!"


func _on_label_7_mouse_entered() -> void:
	if buttonclicked == true:
		Global.lives -= 3


func _on_label_4_mouse_entered() -> void:
	if buttonclicked == true:
		Global.lives -= 3


func _on_button_2_pressed() -> void:
	if Global.diffculty == 2:
		Global.pickrandomlevel()
	else:
		get_tree().change_scene_to_file("res://ninequestion.tscn")
