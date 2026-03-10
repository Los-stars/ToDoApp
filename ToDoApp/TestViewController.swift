//
//  TestViewController.swift
//  ToDoApp
//
//  Created by Amir on 07.03.2026.
//

import UIKit

class TestViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let myCheckbox = Checkbox(frame: CGRect(x: 100, y: 100, width: 40, height: 40))
                
        // Increase the symbol size using Configuration if needed
        let config = UIImage.SymbolConfiguration(pointSize: 25, weight: .bold)
        myCheckbox.setPreferredSymbolConfiguration(config, forImageIn: .normal)
                
        view.addSubview(myCheckbox)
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
