//
//  AddTaskViewController.swift
//  ToDoApp
//
//  Created by Amir on 08.03.2026.
//

import UIKit

class AddTaskViewController: UIViewController {

    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var descTextField: UITextView!
    override func viewDidLoad() {
        super.viewDidLoad()
        descTextField.layer.cornerRadius = 10

        // Do any additional setup after loading the view.
    }
    @IBAction func addTask(_ sender: Any) {
        guard let titleLabel = titleTextField.text else {return}
        guard let descLabel = descTextField.text else {return}
        if titleLabel.isEmpty || descLabel.isEmpty{
            showAlert(title: "Ошибка", message: "Нужно заполнить все поля чтобы сохранить задачу")
        }else{
            let currentDate = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd/MM/yyyy"
            let currentDateString = formatter.string(from: currentDate)
            DataManager.shared.save(titleLabel, descLabel, currentDateString, isComplete: false)
            showAlert(title: "Отлично", message: "Задача сохранена"){
                guard let new = self.storyboard?.instantiateViewController(withIdentifier: "TasksViewController") as? TasksViewController else {return}
                self.dismiss(animated: true)
            }
        }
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
