//
//  ViewController.swift
//  Counter
//
//  Created by Pavel Strezh on 24.06.2026.
//

import UIKit

final class ViewController: UIViewController {
    
    // MARK: - IBOutlets
    
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var counterTextView: UITextView!
    @IBOutlet weak var didTapClearHistoryButton: UIButton!
    @IBOutlet weak var didTapResetButton: UIButton!
    @IBOutlet weak var didTapDecrementButton: UIButton!
    @IBOutlet weak var didTapIncrementButton: UIButton!
    
    // MARK: - Properties
    
    private var counterAmount: Int = 0
    private var history = "История изменений:"
    private lazy var dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss dd.MM.yyyy"
        return formatter
    }()
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    // MARK: - Private Methods
    
    private func setupUI() {
        counterLabel.text = "Значение счётчика: 0"
        counterTextView.text = history
        counterTextView.isEditable = false
        
        didTapResetButton.setTitle("RESET", for: .normal)
        didTapIncrementButton.backgroundColor = .red
        didTapDecrementButton.backgroundColor = .blue
    }
    
    private func appendHistory(_ text: String) -> String {
        return "\n" + "\(dateFormatter.string(from: Date())): " + "\(text)"
    }
    
    private func scrollHistoryToBottom() {
            let range = NSRange(
                location: counterTextView.text.count - 1,
                length: 1
            )
        counterTextView.scrollRangeToVisible(range)
        }

    // MARK: - IBActions
    
    @IBAction func didTapPlus(_ sender: Any) {
        counterAmount += 1
        counterLabel.text = "Значение счётчика: \(counterAmount)"
        counterTextView.text += appendHistory("значение изменено на +1")
        scrollHistoryToBottom()
    }
    
    @IBAction func didTapMinus(_ sender: Any) {
        if counterAmount > 0 {
            counterAmount -= 1
            counterLabel.text = "Значение счётчика: \(counterAmount)"
            counterTextView.text += appendHistory("значение изменено на -1")
        } else {
            counterTextView.text += appendHistory("попытка уменьшить значение счётчика ниже 0")
        }
        scrollHistoryToBottom()
    }
    
    @IBAction func didTapReset(_ sender: Any) {
        counterAmount = 0
        counterLabel.text = "Значение счётчика: 0"
        counterTextView.text += appendHistory("значение сброшено")
        scrollHistoryToBottom()
    }
    
    @IBAction func didTapResetHistory(_ sender: Any) {
        counterTextView.text = history + appendHistory("история очищена")
        scrollHistoryToBottom()
    }
    
}
