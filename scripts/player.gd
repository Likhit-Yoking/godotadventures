extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
#const DEATH_Y=1000.0


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var message_label: Label=$MessageLabel
@onready var collisionbody: CollisionShape2D = $CollisionShape2D
@onready var death_screen: Control = get_node("../CanvasLayer/DeathScreen")
var DEATH_Y=130.0
var is_dead=false
#var dying_in_air=false

func _ready(): #Reminder to keep level y coords at similiar level
	is_dead = false 
	if death_screen:
		death_screen.visible=false

func show_message(text:String,duration=2.0)->void:
	message_label.text=text
	message_label.visible=true
	await get_tree().create_timer(duration).timeout
	message_label.visible=false

func die():
	if is_dead:
		return
	is_dead = true  # prevent repeated death
	#print("Death animation playing")
	animated_sprite.play("death")
	set_physics_process(false)
	#set_process(false)
	collisionbody.disabled = true  # ← disable collisions instead of queue_free
	#get_tree().paused=true
	await animated_sprite.animation_finished
	await get_tree().create_timer(0.5).timeout
	death_screen.show_deathscreen()
	'''await get_tree().create_timer(3.0).timeout
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()'''

	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Fall until grounded if dying in a
		

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	
	#FLip the sprite
	if direction>0:
		animated_sprite.flip_h=false
	elif direction<0:
		animated_sprite.flip_h=true
		
	#Play animations
	if is_on_floor():
		if direction==0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision=get_slide_collision(i)
		if collision.get_collider().is_in_group("enemies"):
			set_physics_process(false)
			die()
			
	if position.y > DEATH_Y:
		die()
		
	'''if dying_in_air:
		velocity.y += 900 * delta # Apply gravity
		move_and_slide()
		if is_on_floor():
			dying_in_air=false
			animated_sprite.play("death")
	#print(global_position.y'''
