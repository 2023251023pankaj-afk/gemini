//
//  HomeViewController.swift
//  gemini
//
//  Created by Pankaj Singh on 30/12/25.
//
import UIKit

class HomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    }

    @IBAction func logoutTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}
