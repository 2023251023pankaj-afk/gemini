//
//  LoginViewController.swift
//  gemini
//
//  Created by Pankaj Singh on 30/12/25.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var usernameField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var errorLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        errorLabel.isHidden = true
    }

    @IBAction func loginTapped(_ sender: UIButton) {
        let username = usernameField.text ?? ""
        let password = passwordField.text ?? ""

        if username.isEmpty || password.isEmpty {
            showError("Please fill all fields")
            return
        }

        if UserManager.shared.login(username: username, password: password) {
            goToHome()
        } else {
            showError("Invalid ID or Password")
        }
    }

    private func showError(_ message: String) {
        errorLabel.text = message
        errorLabel.isHidden = false
    }

    private func goToHome() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let homeVC = storyboard.instantiateViewController(withIdentifier: "HomeViewController")
        homeVC.modalPresentationStyle = .fullScreen
        present(homeVC, animated: true)
    }
}
