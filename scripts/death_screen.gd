extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible=false
	#process_mode=Node.PROCESS_MODE_WHEN_PAUSED
	$VBoxContainer/RetryButton.pressed.connect(on_retry_pressed)
	$VBoxContainer/ExitButton.pressed.connect(on_exit_pressed)
	
func show_deathscreen():
	visible=true
	#get_tree().paused

func on_retry_pressed():
	#get_tree().paused=false
	get_tree().reload_current_scene()	
	
func on_exit_pressed():
	#get_tree().paused=false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	
