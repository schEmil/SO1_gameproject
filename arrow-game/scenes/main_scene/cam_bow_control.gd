extends Node
@export var cam : GuidedCam3D
@export var bow_tag_to_follow : String = "bow1"

func _ready() -> void:
	BowGlobal.arrow_fired.connect(arrow_fired)
	BowGlobal.arrow_hit_something.connect(arrow_hit)
	BowGlobal.target_hit.connect(target_hit)
	BowGlobal.bow_charge_started.connect(bow_charge_started)

func arrow_fired(arrow : ArrowBody3D):
	var cam_guide : CamGuide = CamGuide.new()
	cam_guide.position = Vector3(-0.25,0.2,1.0)
	cam_guide.rotation_degrees.x = 70.0
	cam_guide.rotation_degrees.z = -10.0
	cam_guide.rotation_degrees.y = -10.0
	cam_guide.guide_lerp_speed = 8.0
	cam_guide.tags = ["arrow_cam"]
	arrow.add_child(cam_guide)
	cam.cur_cam_guide = cam_guide
	

func arrow_hit(arrow : ArrowBody3D, thing : Node3D, hit_point : Vector3, normal : Vector3):
	if thing is Target:
		return
	for c in arrow.get_children():
		if c is CamGuide:
			if c == cam.cur_cam_guide:
				cam.cur_cam_guide = get_bow_cam_guide()
	

func target_hit(target : Target,hit_by : ArrowBody3D,points : float):
	for c in target.get_children():
		if c is CamGuide and c.tags.has("target_scored"):
			cam.cur_cam_guide = c
			await get_tree().create_timer(1.0).timeout
			break
	cam.cur_cam_guide = get_bow_cam_guide()

func bow_charge_started(bow_tags : Array[String]):
	if bow_tags.has(bow_tag_to_follow):
		cam.cur_cam_guide = get_bow_cam_guide()


func get_bow_cam_guide():
	for c :CamGuide in get_tree().get_nodes_in_group("cam_guide"):
		if c.tags.has("bow"):
			return c
