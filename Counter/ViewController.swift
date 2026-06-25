//
//  ViewController.swift
//  Counter
//
//  Created by Pavel Strezh on 24.06.2026.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var buttonClearHistory: UIButton!
    @IBOutlet weak var counterTextView: UITextView!
    @IBOutlet weak var counterReset: UIButton!
    @IBOutlet weak var counterMinus: UIButton!
    @IBOutlet weak var counterPlus: UIButton!
    @IBOutlet weak var counterLabel: UILabel!
    
    var counterAmount: Int = 0
    var history: String = "История изменений:"
    
    let dateFormatter = DateFormatter()

    let date = Date()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        counterLabel.text = "Значение счётчика: 0"
        counterTextView.text = history
        counterTextView.isEditable = false
        counterReset.setTitle("RESET", for: .normal)
        counterPlus.backgroundColor = .red
        counterMinus.backgroundColor = .blue
        
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .medium
        dateFormatter.locale = Locale(identifier: "ru_RU")
    }

    @IBAction func tapPlus(_ sender: Any) {
        counterAmount += 1
        counterLabel.text = "Значение счётчика: \(counterAmount)"
        // после просмотра подсказки разобрался как красиво представить дату и время
        counterTextView.text = counterTextView.text + "\n" + "\(dateFormatter.string(from: date)): " + "значение изменено на +1"
        
    }
    
    @IBAction func tapMinus(_ sender: Any) {
        if counterAmount > 0 {
            counterAmount -= 1
            counterLabel.text = "Значение счётчика: \(counterAmount)"
            counterTextView.text = counterTextView.text + "\n" + "\(dateFormatter.string(from: date)): " + "значение изменено на -1"
        } else {
            counterTextView.text = counterTextView.text + "\n" + "\(dateFormatter.string(from: date)): " + "попытка уменьшить значение счётчика ниже 0"
        }
    }
    
    @IBAction func tapReset(_ sender: Any) {
        counterAmount = 0
        counterLabel.text = "Значение счётчика: 0"
        counterTextView.text = counterTextView.text + "\n" + "\(dateFormatter.string(from: date)): " + "значение сброшено"
    }
    
    @IBAction func tapClearHistory(_ sender: Any) {
        counterTextView.text = "История изменений:" + "\n" + "\(dateFormatter.string(from: date)): " + "история очищена"
    }
    
}

