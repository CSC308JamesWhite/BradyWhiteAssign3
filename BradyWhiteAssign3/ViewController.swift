//
//  ViewController.swift
//  BradyWhiteAssign3
//
//  Created by James White on 2/24/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var statusLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func manualSegueButtonTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "toDetail", sender: "Spaghetti")
    }
    
    @IBAction func programmaticButtonTapped(_ sender: UIButton) {
        if let detailVC = storyboard?.instantiateViewController(withIdentifier: "DetailVC") as? detailsViewController {
            detailVC.passedDishName = "Pizza"
            detailVC.passedRecipe = "To make pizza. roll out dough, add sauce and cheese, then bake at 220°C for 20 minutes."
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }
    
    @IBAction func BurgerprogrammaticButtonTapped(_ sender: UIButton) {
        if let detailVC = storyboard?.instantiateViewController(withIdentifier: "DetailVC") as? detailsViewController {
            detailVC.passedDishName = "Burger"
            detailVC.passedRecipe = "To make a Burger, fry a bun, add your choice of patty, lettuce, tomato, and cheese, then top with another bun."
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetail",
            let destination = segue.destination as? detailsViewController{
                destination.passedDishName = sender as? String
                destination.passedRecipe = "To prepare spaghetti, boil 200g of water, add 100g of spaghetti, simmer for 8 minutes, then drain."
            }
        }
    
    @IBAction func unwindToHome(_ segue: UIStoryboardSegue) {
        if let source = segue.source as? reviewViewController {
            statusLabel.text = "Your rating: \(source.selectedRating) / 5"
        }
    }
    

}

