extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -600.0


@onready var COYOTETIMER = $Timer


var coyote = false
var jumped = true


func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta*2.5
	
	# coyote
	if !is_on_floor() and (coyote == false and jumped == false):
		COYOTETIMER.start()
		coyote = true
	
	# jump
	if Input.is_action_pressed("jump") and jumped == false and (is_on_floor() or coyote == true):
		jumped = true
		velocity.y = JUMP_VELOCITY
	elif is_on_floor() and jumped:
		jumped = false

	# left right input
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# move
	move_and_slide()


# coyote
func _on_timer_timeout() -> void:
	coyote = false
