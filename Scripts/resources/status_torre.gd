extends Resource
class_name StatusTorre 

const LIMITE_MAGIAS: int = 10

@export var nome: String
@export var preco: int
@export var dano: int
@export var vel: float
@export var alcance: float
@export var sprite: CompressedTexture2D
@export var projectile: CompressedTexture2D
@export var magias: Array[StatusMagia] = []
@export var magias_quantidade: int

func pode_adicionar_magia() -> bool:
	return magias.size() < LIMITE_MAGIAS
