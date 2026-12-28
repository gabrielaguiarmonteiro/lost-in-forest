extends CharacterBody2D

var velocidade = 100.0
var pulo = -470.0
var gravidade = 1000.0

func _physics_process(delta):

	if not is_on_floor():
		velocity.y += gravidade * delta

	var direcao = 0

	if Input.is_action_pressed("ui_right"):
		direcao = 1
		$Animacao.play("Direita")

	if Input.is_action_pressed("ui_left"):
		direcao = -1
		$Animacao.play("Esquerda")

	velocity.x = direcao * velocidade

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = pulo
		$"Som Pulo".play()

	move_and_slide()
