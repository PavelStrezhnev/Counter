//
//  ViewController.swift
//  Counter
//
//  Created by Pavel Strezh on 24.06.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var counterButton: UIButton!
    
    var numberOnCounter: Int = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Инициализирую UILable и UIButton.
        counterLabel.text = "Значение счетчика: \(numberOnCounter)"

        counterButton.setTitle("TAP ME!", for: .normal)
        counterButton.setTitleColor(.darkGray, for: .normal)
    }
    
    @IBAction func counterButtonTap(_ sender: Any) {
        numberOnCounter += 1
        counterLabel.text = "Значение счетчика: \(numberOnCounter)"
        counterButton.setTitle("\(numberOnCounter)", for: .normal)
    }
}

