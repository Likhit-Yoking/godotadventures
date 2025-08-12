extends Node2D

const SPEED=60;

var direction=1
@onready var raycast_right: RayCast2D = $Raycast_Right
@onready var raycast_left: RayCast2D = $Raycast_Left
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if raycast_left.is_colliding():
		direction=1
		animated_sprite_2d.flip_h=false
	if raycast_right.is_colliding():
		direction=-1
		animated_sprite_2d.flip_h=true
	position.x+=SPEED*direction*delta
	
