extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction: -1, 0, 1
	var direction = Input.get_axis("move_left", "move_right")
	
	# Flip the Sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	# Apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	# player.gd (snippet — merge with your existing movement code)

@export var fall_y_threshold := 1200.0  # when y > this -> fall fail
@export var landing_window_time := 0.7  # seconds after leaving edge to land

var is_in_air := false
var landing_timer := 0.0
var can_win := false

func _physics_processs(delta):
	# your movement and jump logic here...
	_check_air_and_fall(delta)

func _on_jump():
	# call this when the player starts a jump (from ground)
	is_in_air = true
	landing_timer = landing_window_time
	# enable win detection for the time window
	can_win = true

func _check_air_and_fall(delta):
	if is_on_floor():
		# landed. if landing_timer still > 0 and can_win is true, we don't decide here;
		# WinZone's body_entered will handle success. Clear air state.
		is_in_air = false
		landing_timer = 0.0
		can_win = false
	else:
		# in air
		if can_win:
			landing_timer -= delta
			if landing_timer <= 0.0:
				# landing window expired — disable win detection
				can_win = false

	# fall check:
	if position.y > fall_y_threshold:
		_on_fall()

func _on_fall():
	print("Player fell -> restart")
	_respawn_or_restart()

func _respawn_or_restart():
	# example simple respawn: reset position to start
	var start_pos = get_node_or_null("/root/Level/Respawn")
	if start_pos:
		global_position = start_pos.global_position
		velocity = Vector2.ZERO
	else:
		# fallback reload scene
		get_tree().reload_current_scene()
