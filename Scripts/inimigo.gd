extends PathFollow2D

@export_category("Parametros do Inimigo")
@export var status: StatusInimigo

@onready var sprite: Sprite2D = $Sprite2D
@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var hitbox: Area2D = $Area2D
@onready var vida_label: RichTextLabel = $Vida
@onready var enemy_controller: Node = $"../../enemy_controller"
@onready var level_manager = get_tree().get_first_node_in_group("game_controller")

var vida
var finalizado: bool = false

func _ready() -> void:
	var vida_base: int = status.vida + enemy_controller.wave
	if enemy_controller.boss:
		vida = enemy_controller.calcular_vida_boss(vida_base, enemy_controller.wave)
	else:
		vida_base += enemy_controller.progressao_vida_comum(enemy_controller.wave)
		if status.tipo == StatusInimigo.Tipo.ALIEN:
			vida = max(1, roundi(vida_base * enemy_controller.fator_dificuldade) / 2)
		else:
			vida = max(1, roundi(vida_base * enemy_controller.fator_dificuldade))
	vida_label.text = "Vida: " + str(vida)
	sprite.texture = status.sprite
	hitbox.add_to_group("inimigos")

func _process(delta: float) -> void:
	_mover(delta)
	rotation = rad_to_deg(90)
	scale.x = 0.75
	scale.y = 0.75
	vida_label.rotation = -global_rotation
	vida_label.global_position = global_position + Vector2(-vida_label.size.x * abs(scale.x) / 2.0, -100.0)
	_fim_do_caminho()
	
func _mover(delta: float) -> void:
	progress += delta * status.vel
func receber_dano(valor: int):
	if finalizado:
		return

	vida -= valor
	vida_label.text = "Vida: " + str(vida)
	if vida <= 0:
		finalizado = true
		match enemy_controller.wave:
			1, 2, 3, 4, 5:
				if enemy_controller.boss:
					level_manager.ganhar_dinheiro(10)
				else:
					level_manager.ganhar_dinheiro(2)
			6, 7, 8, 9, 10:
				if enemy_controller.boss:
					level_manager.ganhar_dinheiro(15)
				else:
					level_manager.ganhar_dinheiro(3)
			11, 12, 13, 14, 15:
				if enemy_controller.boss:
					level_manager.ganhar_dinheiro(20)
				else:
					level_manager.ganhar_dinheiro(4)
			16, 17, 18, 19, 20:
				if enemy_controller.boss:
					level_manager.ganhar_dinheiro(25)
				else:
					level_manager.ganhar_dinheiro(5)
			_:
				level_manager.ganhar_dinheiro(6)
		enemy_controller.registrar_abate()
		queue_free()
func _fim_do_caminho():
	if not finalizado and progress_ratio >= 1.0:
		finalizado = true
		enemy_controller.registrar_vazamento(status.dano)
		queue_free()
