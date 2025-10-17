//
//  ViewController.swift
//  lab_3_veretelnyk
//
//  Created by ІПЗ-31/1 on 14.10.2025.
//

import UIKit

class ViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {

    @IBOutlet weak var pick: UIPickerView!
    let items = ["Bobik", "Mukhtar", "Barsik", "Tuzik"]

    override func viewDidLoad() {
        super.viewDidLoad()

        pick.delegate = self
        pick.dataSource = self
    }

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return items.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return items[row]
    }
}
