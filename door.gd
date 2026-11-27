extends StaticBody3D

@onready var player : CharacterBody3D = get_tree().current_scene.get_node("Player")
@onready var rayCast : RayCast3D = player.interactionRayCast

@export var openedVector : Vector3
@export var closedVector : Vector3

var opened = false

func isLookingAt():
	if not rayCast.is_colliding():
		return false
		
	return rayCast.get_collider() == self
	
func triggerDoor():
	if opened:
		print("CLOSE")
		self.rotation = closedVector
		opened = false
	else:
		print("OPEN")
		self.rotation = openedVector
		opened = true

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if isLookingAt():
			triggerDoor()
