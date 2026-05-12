extends Control

var player_in_range: bool = true

@onready var bonsaiInfo = $"../../UI/BonsaiInfo"

var bonsai = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	showUI()
	showInfo()


func showUI():
	# Assume body is the player
	if Input.is_action_just_pressed("click"):
		player_in_range = !player_in_range
		

func checkBonsai():
	bonsai = GameManager.player.check_collision()
	return bonsai

func showInfo():
	checkBonsai()
	bonsaiInfo.visible = player_in_range
	if bonsai != null :
		var bonsai_name = bonsaiInfo.get_node('Control/Panel/MarginContainer/FlowContainer/bonsai_name')
		bonsai_name.text = str(bonsai.bonsai.species)
	
		var bonsai_health = bonsaiInfo.get_node('Control/Panel/MarginContainer/FlowContainer/bonsai_health')
		bonsai_health.text = "Health: " + str(bonsai.bonsai.health)
	
		var bonsai_growth = bonsaiInfo.get_node('Control/Panel/MarginContainer/FlowContainer/bonsai_growth')
		bonsai_growth.text = "Growth: " + str(bonsai.bonsai.growth)
