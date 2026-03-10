import UIKit

class Checkbox: UIButton {
    
    // Images for the states
    let checkedImage = UIImage(named: "icon-true")
    let uncheckedImage = UIImage(named: "icon-false")
    
    // Bool property to track state
    var isChecked: Bool = false {
        didSet {
            self.updateImage()
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        self.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        updateImage()
        
        // Optional: Style the tint color
        self.tintColor = .systemBlue
    }
    
    @objc private func buttonTapped() {
        isChecked.toggle()
    }
    
    private func updateImage() {
        let image = isChecked ? checkedImage : uncheckedImage
        self.setImage(image, for: .normal)
    }
}


struct TodoResponse: Codable {
    let todos: [Todos]
}

struct Todos: Codable{
    let id: Int
    let todo: String
    let completed: Bool
    let userId: Int
}
