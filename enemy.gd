extends CharacterBody3D

@export var speed = 6.0
@export var waypoints : Folder

var recentWaypoints = []
var recentAmount = 2

var currentWaypoint
var targetPosition = null
signal reachedWaypoint

var moving = false

func _physics_process(_delta: float) -> void:
	if global_position.distance_to(targetPosition) >= 0.2 and moving:
		var direction = global_position.direction_to(targetPosition)
		velocity = direction * speed
		move_and_slide()
	
	if global_position.distance_to(targetPosition) <= 0.2 and moving:
		moving = false
		reachedWaypoint.emit()
		print("REACHED CHECKPOINT")

func pickRandomWaypoint():
	var currentWaypoints = waypoints.get_children()
	
	for waypoint in recentWaypoints:
		currentWaypoints.erase(waypoint)
	
	var randomWaypoint = currentWaypoints.pick_random()
	recentWaypoints.append(randomWaypoint)
	
	if recentWaypoints.size() > recentAmount:
		recentWaypoints.pop_front()
	
	if randomWaypoint != currentWaypoint:
		return randomWaypoint
	else:
		return pickRandomWaypoint()

func _ready() -> void:
	targetPosition = global_position
	
	while true:
		var randomWaypoint = pickRandomWaypoint()
		currentWaypoint = randomWaypoint
		targetPosition = randomWaypoint.global_position
		moving = true
		await reachedWaypoint
		await get_tree().create_timer(1.0).timeout
		
		#for waypoint in waypoints.get_children():
			#if waypoint != currentWaypoint:
				#moving = true
				#currentWaypoint = waypoint
				#targetPosition = waypoint.global_position
				#await reachedWaypoint
				#await get_tree().create_timer(1.0).timeout
