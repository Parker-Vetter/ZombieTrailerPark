extends Node2D

var I_AM_PLAYER_SPAWNER: bool = true
var timer: Timer
var UnitResource: PackedScene = load("res://Unit/Unit.tscn")
var spawnLine: Line2D
@export var playerUnit: Unit
@export var enemyUnit: Unit
@export var playerUnitList: Node
@export var enemyUnitList: Node


func _ready() -> void:
	I_AM_PLAYER_SPAWNER = checkName()
	spawnLine = $SpawnLine
	
	# Grab the first Timer child, or use some other logic if needed
	timer = get_node_or_null("Timer") if has_node("Timer") else get_child(1) as Timer
	
	if timer:
		timer.connect("timeout", Callable(self, "_on_Timer_timeout"))

func checkName() -> bool:
	return self.name == "PlayerSpawner"

# This function will be called when the timer times out
func _on_Timer_timeout() -> void:
	if I_AM_PLAYER_SPAWNER:
		createUnit(playerUnit)
	else:
		createUnit(enemyUnit)

func createUnit(unitType: Unit):
	var UnitInstance: Sprite2D = UnitResource.instantiate()
	if !I_AM_PLAYER_SPAWNER:
		UnitInstance.rotation_degrees = 180
		enemyUnitList.add_child(UnitInstance)
	else:
		playerUnitList.add_child(UnitInstance)
	
	UnitInstance.setType(unitType)
	UnitInstance.setVariables()
	
	var pointsArray: PackedVector2Array = spawnLine.points
	var newYPosition = randf_range(pointsArray[0].y, pointsArray[1].y)
	
	UnitInstance.global_position = Vector2(spawnLine.global_position.x,spawnLine.global_position.y + newYPosition) 
