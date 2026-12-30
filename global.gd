extends Node

var lives = 3
var skip = false
var diffculty = 0
var hardcoreunlocked = false
var endlessunlocked = false
var endlessscore = 0
var endlesshighscore = 0


func pickrandomlevel():
	var num = randi_range(1, 24)
	print(num)
	if num == 1:
		get_tree().change_scene_to_file("res://firstquestion.tscn")
	if num == 2:
		get_tree().change_scene_to_file("res://secondquestion.tscn")
	if num == 3:
		get_tree().change_scene_to_file("res://thirdquestion.tscn")
	if num == 4:
		get_tree().change_scene_to_file("res://fourquestion.tscn")
	if num == 5:
		get_tree().change_scene_to_file("res://fivequestion.tscn")
	if num == 6:
		get_tree().change_scene_to_file("res://sixquestion.tscn")
	if num == 7:
		get_tree().change_scene_to_file("res://sevenquestion.tscn")
	if num == 8:
		get_tree().change_scene_to_file("res://eightquestion.tscn")
	if num == 9:
		get_tree().change_scene_to_file("res://ninequestion.tscn")
	if num == 10:
		get_tree().change_scene_to_file("res://tenquestion.tscn")
	if num == 11:
		get_tree().change_scene_to_file("res://elevenquestion.tscn")
	if num == 12:
		get_tree().change_scene_to_file("res://twelvequestion.tscn")
	if num == 13:
		get_tree().change_scene_to_file("res://thirteenquestion.tscn")
	if num == 14:
		get_tree().change_scene_to_file("res://fourteenquestion.tscn")
	if num == 15:
		get_tree().change_scene_to_file("res://fifteenquestion.tscn")
	if num == 16:
		get_tree().change_scene_to_file("res://sixteenquestion.tscn")
	if num == 17:
		get_tree().change_scene_to_file("res://seventeenquestion.tscn")
	if num == 18:
		get_tree().change_scene_to_file("res://eightteenquestion.tscn")
	if num == 19:
		get_tree().change_scene_to_file("res://nineteenquestion.tscn")
	if num == 20:
		get_tree().change_scene_to_file("res://twentyquestion.tscn")
	if num == 21:
		get_tree().change_scene_to_file("res://twentyonequestion.tscn")
	if num == 22:
		get_tree().change_scene_to_file("res://twentytwoquestion.tscn")
	if num == 23:
		get_tree().change_scene_to_file("res://twentythreequestion.tscn")
	if num == 24:
		get_tree().change_scene_to_file("res://twentyfourquestion.tscn")
