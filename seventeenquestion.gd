extends Control
@onready var themed_timer: Node2D = $Themedtimer

var timer_end = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label4.visible = false
	await themed_timer.Timer(2.0)
	timer_end = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label2.text = "Lives: " + str(Global.lives)
	if Global.lives == 0:
		get_tree().change_scene_to_file("res://gameover.tscn")
		
	if timer_end:
		Global.lives = 0
		get_tree().change_scene_to_file("res://gameover.tscn")


func _on_button_4_pressed() -> void:
	get_tree().change_scene_to_file("res://eightteenquestion.tscn")


func _on_button_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true


func _on_button_2_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true


func _on_button_3_pressed() -> void:
	Global.lives -= 1
	$Label4.visible = true
