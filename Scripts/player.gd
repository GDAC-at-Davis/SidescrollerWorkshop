extends CharacterBody2D

# ======================================================
# Part 1:
# What are annotations?
# Neat little tokens that make variable handling easier
# ======================================================

@export var movement_speed : float
@export var jump_height : float
@export var gravity : float
@onready var sprite : AnimatedSprite2D = $PlayerSprite

# ======================================================
# Part 2:
# Input handling and movement
# ======================================================

func get_lr_input():
	var direction = Input.get_axis("left", "right")
	return direction

func _process(delta: float) -> void:
	anim_state()

func _physics_process(delta: float) -> void:
	# gravity! move_and_slide handles everything based on velocity, so we need to add gravity manually.
	velocity.y += gravity * delta
	
	# Godot makes movement in CharacterBody2Ds easy
	# try setting the x component of "velocity" to the product of lr_direction and movement_speed
	var lr_direction = get_lr_input()
	velocity.x = lr_direction * movement_speed
	
	# we still need to register impulse input
	if Input.is_action_just_pressed("jump") and is_on_floor():
		# set the y component to - jump speed. In Godot, negative is up
		velocity.y = -jump_height
	
	# this is will handle our movement!
	move_and_slide()

# ======================================================
# Part 3:
# Setting up animations
# I'll show you how to import images into animations and name them

# We're also going to set up a collider
# ======================================================

# ======================================================
# Part 4:
# Animation handling
# ======================================================

# by now, we've set up our animations and labeled them something reasonable like "Walk", "JumpStart", etc
func anim_state():
	# here we define the conditions that determine hat state our player is in
	if velocity.x > 0:
		sprite.flip_h = false
	elif velocity.x < 0:
		sprite.flip_h = true
	
	if velocity.x != 0 and is_on_floor():
		sprite.play("walk")
	elif velocity.x == 0 and is_on_floor():
		sprite.play("idle")
	
	if Input.is_action_just_pressed("what?") and is_on_floor():
		sprite.play("jumpStart")
	if velocity.y < 0:
		sprite.play("jump")
	if velocity.y > 0:
		sprite.play("jumpFall")
	
