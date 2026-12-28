extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.hardcoreunlocked == false:
		$RichTextLabel2.text = "Normal: 16 questions, normal gameplay.
Hardcore: You need to complete normal diffculty first, this diffculty is not for the weak.
Endless: You need to complete hardcore diffculty first, endless but kills you more than hardcore."
	if Global.hardcoreunlocked == true && Global.endlessunlocked == false:
		$RichTextLabel2.text = "Normal: 16 questions, normal gameplay.
Hardcore: Remix! Questions will be all timed and there will be 24 questions. Be prepared. If you run out of time on a question, it will be a instant game over. Also no skips.
Endless: You need to complete hardcore diffculty first, endless but kills you more than hardcore."


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://control.tscn")


func _on_button_2_pressed() -> void:
	Global.diffculty = 0
	get_tree().change_scene_to_file("res://firstquestion.tscn")


func _on_button_3_pressed() -> void:
	if Global.hardcoreunlocked == false:
		return
	Global.diffculty = 1
	get_tree().change_scene_to_file("res://firstquestion.tscn")


func _on_button_4_pressed() -> void:
	if Global.endlessunlocked == false:
		return
	Global.diffculty = 2
	Global.pickrandomlevel()
