//
//  reviewViewController.swift
//  BradyWhiteAssign3
//
//  Created by James White on 3/6/26.
//

import UIKit

class reviewViewController: UIViewController {

    
    @IBOutlet var starButtons: [UIButton]!
    @IBOutlet weak var ratingLabel: UILabel!
    var selectedRating: Int = 0
    
    @IBAction func starTapped(_ sender: UIButton) {
        selectedRating = sender.tag+1
        updateStars()
    }
    
    func updateStars(){
        for button in starButtons {
            let imageName = button.tag+1 <= selectedRating ? "star.fill" : "star"
            button.setImage(UIImage(systemName: imageName), for: .normal)
        }
        ratingLabel.text = "Your Rating: \(selectedRating) / 5"
    }
    @IBAction func submutButton(_ sender: Any) {
        guard selectedRating > 0 else {
            let alert = UIAlertController(title: "Select rating", message: "Please select a rating before submitting.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated:true)
            return
        }
        performSegue(withIdentifier: "unwindToHome", sender: self)
    }
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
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
