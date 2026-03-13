class_name BaseObject extends Resource
## The base class for all objects. It defines the properties that determine the behaviour and shape
## of the object

## defines the properties of the object
enum ObjectType {Node, Window}
## defines the final render and limitations of resizing and connection ports
enum ObjectShape {SQUARE_RECT, CIRCLE, CYLINDER, ROUND_RECT, OVAL}
var object_type: ObjectType
var object_shape: ObjectShape
