extends Node

var score=0
var totalcoins=0
#var portal:Node=null
@onready var score_label: Label = $ScoreLabel
@onready var portals = $"../Portals"


func _ready():
	await get_tree().process_frame;
	await get_tree().process_frame;
	var coins=get_tree().get_nodes_in_group("Coins")
	totalcoins=coins.size()
	#print(totalcoins)
	

func add_points():
	score+=1
	#print(score)
	#score_label.text="Congratulations!"
	score_label.text="Congratulations!\n\nYou collected " + str(score) + " coins."
	if score==totalcoins && portals!=null :
		for portal in portals.get_children():
			# Check if the portal has a script and the variable "unlocked"
			if portal.get_script() and "unlocked" in portal:
				portal.unlocked = true

		#print("All portals unlocked!")
