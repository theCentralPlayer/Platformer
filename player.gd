extends CharacterBody2D

# Movement speeds
var jog_speed = 200
var run_speed = 400
var current_speed = 200

# Physics feel
var acceleration = 1200
var friction = 1000
var gravity = 900

# Jump
var jump_velocity = -400
var max_jumps = 2
var jumps_left = 2

# Double tap detection
var last_left_tap = 0.0
var last_right_tap = 0.0
var double_tap_time = 0.25

var running = false


func _physics_process(delta):

	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		jumps_left = max_jumps

	# Jump + double jump
	if Input.is_action_just_pressed("ui_accept") and jumps_left > 0:
		velocity.y = jump_velocity
		jumps_left -= 1


	# Detect double tap LEFT
	if Input.is_action_just_pressed("ui_left"):
		var t = Time.get_ticks_msec() / 1000.0
		if t - last_left_tap < double_tap_time:
			running = true
		last_left_tap = t

	# Detect double tap RIGHT
	if Input.is_action_just_pressed("ui_right"):
		var t = Time.get_ticks_msec() / 1000.0
		if t - last_right_tap < double_tap_time:
			running = true
		last_right_tap = t


	# Get movement input
	var direction = Input.get_axis("ui_left", "ui_right")

	# If player stops moving → stop running
	if direction == 0:
		running = false


	# Choose speed
	if running:
		current_speed = run_speed
	else:
		current_speed = jog_speed


	# Movement with acceleration
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * current_speed, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)


	move_and_slide()
