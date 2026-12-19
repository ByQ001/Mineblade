extends CharacterBody2D

var speed := 200.0
var Health := 3

var input_vector := Vector2.ZERO
var last_facing := Vector2.DOWN
var roll_dir := Vector2.ZERO
var roll_duration := 1.0
var roll_speed := 3.0
var roll_timer := 0
var cooldown_timer := 0.0

enum States {
	Idle,
	Walk,
	Roll,
	Hit,
	Floor_check,
	Drown
}

var current_state = States.Idle

func exit_state():
	pass

func enter_state():
	match current_state:
		States.Roll:
			roll_dir = input_vector.normalized()
			roll_timer = 8

func change_state(new_state):
	if current_state == new_state:
		return
	exit_state()
	current_state = new_state
	enter_state()

func _process(delta: float) -> void:
	input_vector = Input.get_vector("Left", "Right", "Up", "Down")
	match current_state:
		# -- Idle --
		States.Idle:
			if input_vector != Vector2.ZERO:
				change_state(States.Walk)
		# -- Walk --
		States.Walk:
			if input_vector == Vector2.ZERO:
				change_state(States.Idle)
			if Input.is_action_just_pressed("Roll"):
				change_state(States.Roll)

func _physics_process(delta: float) -> void:
	input_vector = Input.get_vector("Left", "Right", "Up", "Down")
	print(current_state)
	match current_state:
		# -- Idle --
		States.Idle:
			velocity = Vector2.ZERO
		# -- Walk --
		States.Walk:
			velocity = input_vector.normalized() * speed
			move_and_slide()
		# -- Roll --
		States.Roll:
			velocity = roll_dir * speed * roll_speed
			roll_timer -= delta
			if roll_timer <= 0:
				change_state(States.Floor_check)
			move_and_slide()
		# -- Floor check --
		States.Floor_check:
			change_state(States.Idle)
		# -- Drown --
		States.Drown:
			change_state(States.Idle)

#this is testing hack time becouse it broke and my time was erased and all so it just typing for no reason realy but
#i hope that there is an solution like maby if a change the waketime file to the ond name than it will start counting them
# and then i would rename it you know?
# test 2: the hours are set to zero? why? idk but i hope this will work but if not then idk help
# test 3: changed the name again tu the sword-or-um adn we will see if that thing worked 54m 21s so good luck ig?
# test 3.1: it didn't add more time to the project? 57m 59s<<< emeber the nubers bro!
# test thing: it works by now 58m 47s<<< reme,ber again!! test with it repo in so
# test thing 2: works with repo
# test 4: renamed it to minesblade and not mineblade with is small but different you know?
