extends Node3D
class_name Instancer3D

signal created_scene

@export var scene : Array[PackedScene] ##The available scenes this instancer can spawn.
@export var randomize = false ##Whether or not this scenes will be spawned in a random order
#@export var spawn_all = false ##Check this if you want all scenes to spawn at once. Ignores random.


@export var spawn_to_root = true ##Whether spawned scenes will be a child of this instancer or the root node
@export var inherit_transform = true ##Whther spawned scenes will have this instancer's transform or not

var index = 0
var spawned_scenes = []

func create():
	var instance
	if randomize:
		instance = scene.pick_random().instantiate()
	else:
		instance = scene[index].instantiate()
		if index + 1 > len(scene)-1:
			index = 0
		else :
			index += 1
	
	if spawn_to_root:
		get_tree().root.add_child(instance)
	else:
		add_child(instance)
	
	if inherit_transform:
		instance.global_transform = global_transform
	
	spawned_scenes.append(instance)

func cleanup():
	for i in spawned_scenes:
		i.queue_free()

func delete_scene_by_index(index):
	spawned_scenes[index].queue_free()
