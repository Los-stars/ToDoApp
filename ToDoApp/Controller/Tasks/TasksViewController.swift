//
//  TasksViewController.swift
//  ToDoApp
//
//  Created by Amir on 07.03.2026.
//

import UIKit

class TasksViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupSearchField()
        
    }
    
    func setupSearchField() {
        // 1. Создаем поле (подставьте нужные размеры)
        let searchField = UITextField(frame: CGRect(x: 20, y: 120, width: 320, height: 36))
        
        // 2. Цвета и скругление
        searchField.backgroundColor = UIColor.customGray
        searchField.textColor = .white
        searchField.layer.cornerRadius = 10 // Половина высоты для идеального круга
        searchField.clipsToBounds = true
        
        // 3. Настройка Placeholder (цвет как на скриншоте)
        let placeholderAttr: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.gray,
            .font: UIFont.systemFont(ofSize: 18)
        ]
        searchField.attributedPlaceholder = NSAttributedString(string: "Search", attributes: placeholderAttr)
        
        // 4. Добавляем иконку лупы слева
        let imageView = UIImageView(frame: CGRect(x: 15, y: 0, width: 20, height: 20))
        imageView.image = UIImage(systemName: "magnifyingglass")
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFit
        
        // Контейнер для отступа иконки
        let leftViewContainer = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 20))
        leftViewContainer.addSubview(imageView)
        
        searchField.leftView = leftViewContainer
        searchField.leftViewMode = .always
        
        view.addSubview(searchField)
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
