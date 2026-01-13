extends ColorRect

@export var songName: String = "Song Name"
@export var authorName: String = "Author"

func _ready() -> void :
    $SongName.text = songName
    $Author.text = authorName
