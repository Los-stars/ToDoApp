import UIKit

class EditTaskViewController: UIViewController {

    // MARK: - Properties
    var todo: ToDo?
    var isCompleted = false
    
    // Элементы интерфейса (создаем кодом)
    var titleTextField = UITextField()
    var dateLabel = UILabel()
    var descTextView = UITextView()

    // Создаем кнопку "Назад" в стиле iOS
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        let baseImage = UIImage(systemName: "chevron.left")
        let config = UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)
        let configuredImage = baseImage?.withConfiguration(config)
        button.setImage(configuredImage, for: .normal)
        button.setTitle(" Назад", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17)
        button.tintColor = .systemYellow
        return button
    }()
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black // Темный фон
        
        setupUI()
        loadData()
    }

    // MARK: - Setup
    private func loadData() {
        if let todo = todo {
            titleTextField.text = todo.title
            dateLabel.text = todo.date
            descTextView.text = todo.desc
            isCompleted = todo.isComplete
            print("Данные загружены: \(todo.title ?? "")")
        } else {
            // Если в консоли появится это сообщение, значит todo не передали при переходе
            print("Ошибка: объект todo равен nil")
        }
    }

    func setupUI() {
        // Настройка кнопки Назад
        backButton.frame = CGRect(x: 10, y: 50, width: 100, height: 44)
        backButton.contentHorizontalAlignment = .left
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        view.addSubview(backButton)
        
        // Настройка Title Textfield
        titleTextField.frame = CGRect(x: 20, y: 106, width: 320, height: 41)
        titleTextField.font = UIFont(name: "HelveticaNeue-Bold", size: 34)
        titleTextField.textColor = .white
        titleTextField.placeholder = "Заголовок"
        view.addSubview(titleTextField)
        
        // Настройка Date Label
        dateLabel.frame = CGRect(x: 20, y: 155, width: 200, height: 16)
        dateLabel.textColor = .lightGray
        dateLabel.font = UIFont(name: "HelveticaNeue-Regular", size: 12)
        view.addSubview(dateLabel)
        
        // Настройка description TextView
        descTextView.frame = CGRect(x: 20, y: 187, width: 350, height: 350)
        descTextView.font = UIFont(name: "HelveticaNeue-Regular", size: 16)
        descTextView.backgroundColor = .black
        descTextView.textColor = .white
        view.addSubview(descTextView)
    }

    // MARK: - Actions
    @objc private func backButtonTapped() {
        // Проверяем наличие todo и текста
        guard let currentTodo = todo else {
            print("Нечего обновлять: todo nil")
            self.dismiss(animated: true)
            return
        }
        
        let titleData = titleTextField.text ?? ""
        let descData = descTextView.text ?? ""
        let dateData = dateLabel.text ?? ""

        if titleData.isEmpty {
            showAlert(title: "Ошибка", message: "Введите заголовок")
        } else {
            // 1. Сохраняем в базу
            DataManager.shared.update(currentTodo,
                                      title: titleData,
                                      desc: descData,
                                      date: dateData,
                                      isComplete: self.isCompleted)
            
            // 2. Показываем алерт и закрываем экран
            showAlert(title: "Отлично", message: "Данные сохранены") {
                self.dismiss(animated: true, completion: nil)
            }
        }
    }

    // MARK: - Helpers
    private func showAlert(title: String, message: String, completion: (() -> Void)? = nil) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            completion?()
        }
        alert.addAction(okAction)
        present(alert, animated: true)
    }
}
