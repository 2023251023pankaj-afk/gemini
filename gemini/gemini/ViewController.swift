//
//  ViewController.swift
//  gemini
//
//  Created by Pankaj Singh on 12/10/25.
//

import UIKit
import SwiftUI
let hosting = UIHostingController(rootView: Keyboard())
class ViewController:  UIViewController {
    override func viewDidLoad() {
        
        super.viewDidLoad()
        let keyboardView = Keyboard()

                let hostingController = UIHostingController(rootView: keyboardView)

                addChild(hostingController)

                view.addSubview(hostingController.view)

                hostingController.didMove(toParent: self)

              
                hostingController.view.translatesAutoresizingMaskIntoConstraints = false
                NSLayoutConstraint.activate([
                    hostingController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                    hostingController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                    hostingController.view.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
                    
                ])

    }
    
  
    @IBAction func Tologin(_ sender: UIButton) {
        performSegue(withIdentifier: "ToLoginVC", sender: nil)
    }
    
    @IBAction func cross(_ sender: UIButton) {
        performSegue(withIdentifier: "BackToMainVC", sender: nil)
    }
}
