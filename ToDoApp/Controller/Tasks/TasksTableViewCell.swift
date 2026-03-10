//
//  TasksTableViewCell.swift
//  ToDoApp
//
//  Created by Amir on 07.03.2026.
//

import UIKit

class TasksTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var desc: UILabel!
    @IBOutlet weak var date: UILabel!
    @IBOutlet weak var title: UILabel!
    
    let myCheckbox = Checkbox(frame: CGRect(x: 20, y: 12, width: 24, height: 48))
    
    override func awakeFromNib() {
            super.awakeFromNib()
            setupCheckbox()
        }

    private func setupCheckbox() {
        myCheckbox.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(myCheckbox)
        
        // Configure appearance
        let config = UIImage.SymbolConfiguration(pointSize: 25, weight: .bold)
        myCheckbox.setPreferredSymbolConfiguration(config, forImageIn: .normal)
    }
    
}
