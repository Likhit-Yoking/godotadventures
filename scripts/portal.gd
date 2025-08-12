extends Area2D

const FILE_BEGIN="res://scenes/Level"
var unlocked=false

func _on_body_entered(body):
	if body.is_in_group("Player") and unlocked:
		var current_scene_file=get_tree().current_scene.scene_file_path #res://scenes/level1.tscn
		var next_level_number=current_scene_file.to_int()+1; #2 if going from level 1 to 2
		var next_level_path=FILE_BEGIN+str(next_level_number)+".tscn"
		get_tree().change_scene_to_file(next_level_path)
	elif body.is_in_group("Player") and !unlocked:
		body.show_message("Need to collect all coins!")
		
		
		
		
