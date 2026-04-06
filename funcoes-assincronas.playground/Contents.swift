
import Foundation

func tarefa1() async {
    //Thread.sleep(forTimeInterval: 2) <- Funciona sem o async
    try? await Task.sleep(for:.seconds(2))
    
    print("Executando tarefa 1")
}

func tarefa2() async {
    //Thread.sleep(forTimeInterval: 2) <- Funciona sem o async
    try? await Task.sleep(for:.seconds(5))
    
    print("Executando tarefa 2")
}

func tarefa3() async {
    //Thread.sleep(forTimeInterval: 2) <- Funciona sem o async
    try? await Task.sleep(for:.seconds(3))
    print("Executando tarefa 3")
}

// Tarefa princial
Task {
    // Agrupar tarefas
    
    await withTaskGroup(of: Void.self) { group in
        group.addTask {
            await tarefa1()
        }
        
        group.addTask {
            await tarefa2()
        }
        
        group.addTask {
            await tarefa3()
        }
    }
    
    print("Tarefas Executadas")
}
