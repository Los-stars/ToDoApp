//
//  TasksViewController.swift
//  ToDoApp
//
//  Created by Amir on 07.03.2026.
//

import UIKit
import CoreData

class TasksViewController: UIViewController , UITableViewDelegate, UITableViewDataSource{
    
    @IBOutlet weak var taskCnt: UILabel!
    //    private var todos = [Todos]()
    private var todo = DataManager.shared.fetchAll()
    @IBOutlet weak var tableView: UITableView!
    private var allTodos = [ToDo]()
    private var filteredTodos = [ToDo]()
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        setupSearchField()
//        loadData()
        
        tableView.reloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        let freshData = DataManager.shared.fetchAll()
        self.allTodos = freshData // Update the master record
        self.todo = freshData     // Update the display record
        
        self.taskCnt.text = "\(freshData.count) Задач"
        self.tableView.reloadData()
    }
    
// Реализация через JSON не была понятно структура и для чего в итоге был нужен JSON
//    private func loadData() {
//            // Assuming todos.json is in your project bundle
//            guard let url = Bundle.main.url(forResource: "todos", withExtension: "json"),
//                  let data = try? Data(contentsOf: url) else { return }
//
//            do {
//                let response = try JSONDecoder().decode(TodoResponse.self, from: data)
//                self.todos = response.todos
//                print(self.todos)
//                tableView.reloadData()
//            } catch {
//                print("Error parsing JSON: \(error)")
//            }
//        }
    
    func setupSearchField() {
            let searchField = UITextField(frame: CGRect(x: 20, y: 120, width: 320, height: 36))
            searchField.backgroundColor = UIColor.customGray
            searchField.textColor = .white
            searchField.layer.cornerRadius = 10
            searchField.clipsToBounds = true
            
            // Добавляем таргет на изменение текста
            searchField.addTarget(self, action: #selector(searchChanged(_:)), for: .editingChanged)
            
            let placeholderAttr: [NSAttributedString.Key: Any] = [
                .foregroundColor: UIColor.gray,
                .font: UIFont.systemFont(ofSize: 18)
            ]
            searchField.attributedPlaceholder = NSAttributedString(string: "Search", attributes: placeholderAttr)
            
            let imageView = UIImageView(frame: CGRect(x: 15, y: 8, width: 20, height: 20))
            imageView.image = UIImage(systemName: "magnifyingglass")
            imageView.tintColor = .gray
            imageView.contentMode = .scaleAspectFit
            
            let leftViewContainer = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 36))
            leftViewContainer.addSubview(imageView)
            
            searchField.leftView = leftViewContainer
            searchField.leftViewMode = .always
            
            view.addSubview(searchField)
        }
    
    @objc func searchChanged(_ sender: UITextField) {
        guard let searchText = sender.text, !searchText.isEmpty else {
            // If search is empty, show everything
            self.todo = allTodos
            tableView.reloadData()
            return
        }
        
        // Filter from the master list (allTodos) and assign to the display list (todo)
        self.todo = allTodos.filter { item in
            let titleMatch = item.title?.localizedCaseInsensitiveContains(searchText) ?? false
            let descMatch = item.desc?.localizedCaseInsensitiveContains(searchText) ?? false
            return titleMatch || descMatch
        }
        
        tableView.reloadData()
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.todo.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "TasksTableViewCell", for: indexPath) as? TasksTableViewCell else {
                return UITableViewCell()
            }
            
            let item = todo[indexPath.row]
            let titleString = item.title ?? ""
            
            // Устанавливаем базовые значения
            cell.desc.text = item.desc
            cell.date.text = item.date
            
            // Проверяем состояние выполнения и настраиваем стиль
            if item.isComplete {
                let attributedString = NSMutableAttributedString(string: titleString)
                attributedString.addAttribute(.strikethroughStyle,
                                              value: NSUnderlineStyle.single.rawValue,
                                              range: NSRange(location: 0, length: attributedString.length))
                cell.title.attributedText = attributedString
                cell.title.textColor = .lightGray
                cell.desc.textColor = .lightGray
                cell.date.textColor = .lightGray
                cell.myCheckbox.setImage(UIImage(named: "icon-true"), for: .normal)
            } else {
                cell.title.attributedText = NSAttributedString(string: titleString)
                cell.title.textColor = .white
                cell.desc.textColor = .white
                cell.date.textColor = .white
                cell.myCheckbox.setImage(UIImage(named: "icon-false"), for: .normal)
            }
            
            cell.myCheckbox.tag = indexPath.row
            cell.myCheckbox.removeTarget(nil, action: nil, for: .allEvents)
            cell.myCheckbox.addTarget(self, action: #selector(checkboxTapped(_:)), for: .touchUpInside)
            
            return cell
    }
    
    @objc func checkboxTapped(_ sender: UIButton) {
        let rowIndex = sender.tag
        let item = todo[rowIndex]
            
        item.isComplete.toggle()

        DataManager.shared.saveContext()
            
        let indexPath = IndexPath(row: rowIndex, section: 0)
        tableView.reloadRows(at: [indexPath], with: .none)
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.performSegue(withIdentifier: "seque", sender: self)
    }
    
    func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
        
        return UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { suggestedActions in
            
            // 1. Создаем действия (кнопки)
            let edit = UIAction(title: "Редактировать", image: UIImage(systemName: "pencil")) { action in
                let taskToEdit = self.todo[indexPath.row]
                guard let editVC = self.storyboard?.instantiateViewController(identifier: "EditTaskViewController") as? EditTaskViewController else { return }
                editVC.loadViewIfNeeded()
                    
                editVC.titleTextField.text = taskToEdit.title
                editVC.dateLabel.text = taskToEdit.date
                editVC.descTextView.text = taskToEdit.desc
                editVC.isCompleted = taskToEdit.isComplete
                editVC.todo = taskToEdit
                editVC.modalPresentationStyle = .fullScreen
                self.present(editVC, animated: true)
            }
            
            let share = UIAction(title: "Поделиться", image: UIImage(systemName: "shareplay")) { action in
                // Логика шаринга
            }
            
            let delete = UIAction(title: "Удалить", image: UIImage(systemName: "trash"), attributes: .destructive) { action in
                let taskToDelete = self.todo[indexPath.row]
                self.showAlert(title: "Успешно", message: "Данные успешно удалены"){
                    DataManager.shared.deleteTask(taskToDelete)
                    self.todo.remove(at: indexPath.row)
                    tableView.reloadData()
                }
            }
            
            // 2. Создаем меню и добавляем в него действия
            return UIMenu(title: "", children: [edit, share, delete])
        }
    }
    
    @IBAction func addTask(_ sender: Any) {
        guard let new = storyboard?.instantiateViewController(identifier: "AddTaskViewController") as? AddTaskViewController else { return }
        new.modalPresentationStyle = .fullScreen
        self.present(new, animated: true)
    }
    
    func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        }
        alert.addAction(okAction)
        present(alert, animated: true)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
