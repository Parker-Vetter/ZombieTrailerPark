class_name Unit
extends Resource

@export var maxHealth: int = 0
@export var damage: int = 0
@export var move_speed: int = 0
@export var team: Teams.Team = Teams.Team.PLAYER

func get_M_Health():
	return maxHealth

func get_Damage():
	return damage

func get_moveSpeed():
	return move_speed

func get_team():
	return team

func set_team(newTeam: Teams.Team):
	team = newTeam
