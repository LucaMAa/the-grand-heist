class_name Player
extends CharacterBody3D

const WALK_SPEED = 5.0
const RUN_SPEED = 9.0
const CROUCH_SPEED = 2.5
const JUMP_VELOCITY = 6.0
const MOUSE_SENSITIVITY = 0.003
const JOY_SENSITIVITY = 2.5
const MIN_PITCH = -60.0
const MAX_PITCH = 20.0
const JUMP_ANIM_START = 0.3
const JUMP_ANIM_DURATION_FACTOR = 2.0

@onready var collision: CollisionShape3D = $CollisionShape3D
@onready var pivot: Node3D = $CameraPivot
@onready var model: Node3D = $Model
@onready var anim: AnimationPlayer = $AnimationPlayer

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var crouching := false
var current_anim := ""
var jumping := false
var jump_animation := "jump"
var picking_up := false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		look_vertical(-event.relative.y * MOUSE_SENSITIVITY)

	if event.is_action_pressed("pause"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func look_vertical(amount: float) -> void:
	pivot.rotation.x = clamp(
		pivot.rotation.x + amount,
		deg_to_rad(MIN_PITCH),
		deg_to_rad(MAX_PITCH)
	)

func play_pickup_animation() -> void:
	picking_up = true
	current_anim = "picking_up"
	anim.play("picking_up")
	await anim.animation_finished
	picking_up = false
	current_anim = ""

func update_animation() -> void:
	var moving := Vector2(velocity.x, velocity.z).length() > 0.1
	var target := "idle"
	var running := Input.is_action_pressed("run")

	if picking_up:
		return

	if jumping or not is_on_floor():
		target = jump_animation
	elif crouching:
		if moving:
			target = "crouch_running" if running else "crouch_walk"
		else:
			target = "crouch"

		target = "crouch_walk" if moving else "crouch"
	elif moving:
		target = "run" if running else "walk"

	if target != current_anim:
		current_anim = target
		anim.play(target, 0.2)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("crouch"):
		crouching = not crouching
	var height := 1.0 if crouching else 2.0
	collision.shape.height = height
	collision.position.y = height / 2.0

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")

	if Input.is_action_just_pressed("jump") and is_on_floor() and not crouching:
		jumping = true
		jump_animation = "running_jump" if input_dir.length() > 0.1 else "jump"
		current_anim = jump_animation
		if jump_animation == "running_jump":
			var air_time := anim.get_animation(jump_animation).length
			velocity.y = gravity * air_time / 2.0
			anim.play(jump_animation, 0.1)
		else:
			velocity.y = JUMP_VELOCITY
			var air_time := 2.0 * JUMP_VELOCITY / gravity * JUMP_ANIM_DURATION_FACTOR
			var remaining := anim.get_animation(jump_animation).length - JUMP_ANIM_START
			anim.play(jump_animation, 0.1, remaining / air_time)
			anim.seek(JUMP_ANIM_START, true)

	var speed := WALK_SPEED
	if crouching:
		speed = CROUCH_SPEED
	elif Input.is_action_pressed("run"):
		speed = RUN_SPEED
	if jumping and jump_animation == "running_jump":
		speed = minf(speed, WALK_SPEED)

	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	var look_dir := Input.get_vector("look_left", "look_right", "look_up", "look_down")
	rotate_y(-look_dir.x * JOY_SENSITIVITY * delta)
	look_vertical(-look_dir.y * JOY_SENSITIVITY * delta)

	move_and_slide()
	if is_on_floor() and velocity.y <= 0.0:
		jumping = false
	update_animation()
