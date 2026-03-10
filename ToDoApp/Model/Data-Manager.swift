import Foundation
import UIKit
import CoreData

class DataManager{
    static let shared = DataManager()
    private let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    func save(_ title : String, _ desc: String,_ date: String, isComplete: Bool){
        let todo = ToDo(context: context)
        todo.title = title
        todo.desc = desc
        todo.date = date
        todo.isComplete = isComplete
        do{
            try context.save()
        }catch{
            print("Error in save: \(error)")
        }
    }
    
    func fetchAll() -> [ToDo]{
        let fetchReguest : NSFetchRequest<ToDo> = ToDo.fetchRequest()
        
        do {
            let todo = try context.fetch(fetchReguest)
            return todo
        }catch{
            print("Error in save: \(error)")
            return []
        }
    }
    
    func deleteTask(_ todo: ToDo){
        context.delete(todo)
        
        do{
            try context.save()
        }catch{
            print("Error in save: \(error)")
        }
    }
    
    func update(_ todo: ToDo, title: String, desc: String, date: String, isComplete: Bool) {
        // 1. Меняем значения свойств у существующего объекта
        todo.title = title
        todo.desc = desc
        todo.date = date
        todo.isComplete = isComplete
        
        // 2. Сохраняем изменения в контексте
        saveContext()
    }
    
    func saveContext() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Error saving context: \(error)")
            }
        }
    }
}
