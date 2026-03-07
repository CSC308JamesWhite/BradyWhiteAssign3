//
//  detailsViewController.swift
//  BradyWhiteAssign3
//
//  Created by James White on 3/6/26.
//

import UIKit

class detailsViewController: UIViewController {

    @IBOutlet weak var recipeTextView: UILabel!
    @IBOutlet weak var dishImageView: UIImageView!
    @IBOutlet weak var dishLabel: UILabel!
    
    var passedDishName: String?
    var passedRecipe: String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        dishLabel.text = passedDishName
        recipeTextView.text = passedRecipe
        
        if let name = passedDishName {
            dishImageView.image = UIImage(named: name.lowercased())
        }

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
