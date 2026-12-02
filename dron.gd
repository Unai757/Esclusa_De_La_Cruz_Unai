extends CharacterBody2D

@export var rapidez: float=200.0
@onready var jugador: CharacterBody2D = $"../Jugador"


func _physics_process(_delta: float) -> void:
	if jugador:
		var direccion := global_position.direction_to(jugador.global_position)
		velocity = direccion * rapidez
		move_and_slide()


func _on_zona_dano_body_entered(_body: Node2D) -> void:
	get_tree().call_deferred("reload_current_scene")
