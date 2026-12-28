extends Node2D

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _on_botão_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_menu.tscn")

func _on_amigos_body_entered(body: Node2D) -> void:
	if body.name == "Patrick":
		
		var main = get_parent()
		var patrick = main.get_node("Patrick")
		
		main.get_node("Fase1/Amigos/Colisao").disabled = true
		main.get_node("Fase1/Barreiras").collision_enabled = false
		
		main.get_node("Fase2/Barreiras 2").collision_enabled = true
		main.get_node("Fase2/RedFaces/Colisao").disabled = false
		main.get_node("Fase2/Placa/Colisao").disabled = false
		
		
		main.get_node("Fase1").hide()
		main.get_node("Fase2").show()
		
		patrick.position = main.posicao_inicial
		patrick.velocity = Vector2.ZERO
