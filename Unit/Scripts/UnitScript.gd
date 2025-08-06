extends Sprite2D
var Type: Unit
var health: int
var damage: int
var speed: int
var seeEnemy: bool = false
var attacker: Sprite2D
var team: Teams.Team
var timer: Timer

func setVariables():
	health = Type.get_M_Health()
	damage = Type.get_Damage()
	speed = Type.get_moveSpeed()
	team = Type.get_team()
	timer = $AttackTimer

func _process(delta: float) -> void:
	if (seeEnemy && timer.is_stopped()):
		#Attack
		Attack()
		
	elif (seeEnemy):
		pass
	else:
		#Move
		Move(delta)

func Move(deltatime: float):
	if team == Teams.Team.PLAYER:
		global_position.x += speed * deltatime
	else:
		global_position.x -= speed * deltatime

func Attack():
	if attacker == null:
		seeEnemy = false
	else:
		attacker.takeDamage(damage)
		timer.start(.5)

func getTeam() -> Teams.Team:
	return team

func setType(type: Unit):
	Type = type

func takeDamage(d: int):
	if(health > d):
		health -= d
	else:
		queue_free()

func _on_hurt_enemy_check_box_area_entered(area: Area2D) -> void:
	if (not seeEnemy && area.get_parent().getTeam() != team):
		seeEnemy = true
		attacker = area.get_parent()
