//
//  ViewController.swift
//  3sprintCounterHarder
//
//  Created by Fedor Orlow on 26.08.25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var historyTextView: UITextView!
    
    private var counter = 0
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
        return formatter
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        counterLabel.text = "Значения счётчика: \(counter)"
        historyTextView.text = "История изменений"
    }
    
    @IBAction func plusTapped(_ sender: UIButton) {
        counter += 1
        updateLabel()
        addHistory("значение изменено на +1")
    }
    
    @IBAction func minusTapped(_ sender: UIButton) {
        if counter > 0 {
            counter -= 1
            updateLabel()
            addHistory("значение изменено на -1")
        } else {
            addHistory("Попытка уменьшить значение счётчика ниже 0")
        }
    }
    
    @IBAction func resetTapped(_ sender: UIButton) {
        counter = 0
        updateLabel()
        addHistory("Значение сброшено")
    }
    
    private func updateLabel() {
        counterLabel.text = "Значения счётчика: \(counter)"
    }
    
    private func addHistory(_ action: String) {
        let timestamp = dateFormatter.string(from: Date())
        historyTextView.text += "\n\(timestamp): \(action)"
        
        let range = NSRange(location: historyTextView.text.count - 1, length: 1)
        historyTextView.scrollRangeToVisible(range)
    }
    
}

