extends StaticBody3D

@onready var player : CharacterBody3D = get_tree().current_scene.get_node("Player")
@onready var rayCast : RayCast3D = player.interactionRayCast

var openedVector : Vector3 = rotation + Vector3(0,deg_to_rad(105),0)
var closedVector : Vector3 = rotation 

var opened = false

func isLookingAt():
	if not rayCast.is_colliding():
		return false
		
	return rayCast.get_collider() == self
	
func triggerDoor():
	var doorTween = create_tween()
	doorTween.tween_property(self,"global_rotation",(closedVector if opened else openedVector),0.75)
	await doorTween.finished
	opened = not opened

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if isLookingAt():
			triggerDoor()
