extends Area3D

@onready var prompt: Label3D = $Label3D

var player_nearby: Node3D = null
var collecting := false

func _ready() -> void:
	prompt.visible = false
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		player_nearby = body
		prompt.visible = true

func _on_body_exited(body: Node3D) -> void:
	if body == player_nearby:
		player_nearby = null
		prompt.visible = false

func _process(_delta: float) -> void:
	if not is_instance_valid(player_nearby) or collecting:
		return

	if Input.is_action_just_pressed("interact"):
		collecting = true
		await player_nearby.play_pickup_animation()
		queue_free()
