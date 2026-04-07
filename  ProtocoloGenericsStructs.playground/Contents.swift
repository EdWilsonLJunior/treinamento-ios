
protocol Entidade: Identifiable {
    var id: String { get }
    var nome: String { get }
}

struct Pessoa: Entidade {
    var id: String
    var nome: String
    var cidade: String
}

struct Produto: Entidade {
    var id: String
    var nome: String
    var preco: Double
}

struct Acoes <T: Entidade> {
    
    private var vetor: [T] = []
    
    mutating func adicionar(valor: T) {
        vetor.append(valor)
    }
    
    func listar() -> [T] {
        return vetor
    }
}

var acoes = Acoes<Pessoa>()
var acoes2 = Acoes<Produto>()

var pessoa1 = Pessoa(id: "1", nome: "Arthur", cidade: "São Paulo")
var pessoa2 = Pessoa(id: "2", nome: "Ana", cidade: "Rio de Janeiro")

var produto1 = Produto(id: "1", nome: "Iphone", preco: 999.99)
var produto2 = Produto(id: "2", nome: "MacBook", preco: 1299.99)

acoes.adicionar(valor: pessoa1)
acoes.adicionar(valor: pessoa2)

print(acoes.listar())

acoes2.adicionar(valor: produto1)
acoes2.adicionar(valor: produto2)

print(acoes2.listar())






