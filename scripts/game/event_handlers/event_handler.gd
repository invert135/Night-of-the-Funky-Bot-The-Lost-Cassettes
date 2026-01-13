





class_name EventHandler extends Node




@export var event: StringName = &"Event Name"





func init(data: EventData) -> void :
    pass





func handle(data: EventData) -> void :
    print("Handling %s." % data)
