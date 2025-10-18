//
//  addPlaceVC.swift
//  FourSquare
//
//  Created by Talha Pakdil on 13.10.2025.
//

import UIKit

class addPlaceVC: UIViewController, UIImagePickerControllerDelegate & UINavigationControllerDelegate {

    
    @IBOutlet weak var placeNameText: UITextField!
    
    
    @IBOutlet weak var placeTypetext: UITextField!
    
    
    
    @IBOutlet weak var placeAtmosferText: UITextField!
    
    
    
    @IBOutlet weak var selectimage: UIImageView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        selectimage.isUserInteractionEnabled = true
        let gesture = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        selectimage.addGestureRecognizer(gesture)
        hideKeyboardWhenTappedAround()
    }
    

    @IBAction func nextButtonClicked(_ sender: Any) {
        
        if placeNameText.text != "" && placeTypetext.text != "" && placeAtmosferText.text != ""{
            if let image = selectimage.image{
                
            
                let shared = PlaceModel.sharedinstance
                shared.placeAtmosphere = placeAtmosferText.text!
                shared.placeImage = selectimage.image!
                shared.placename = placeNameText.text!
                shared.placetype = placeTypetext.text!
        
                
             
                
            }
            performSegue(withIdentifier: "toMapVC", sender: nil)
          
        }
        else{
            
            let alert = UIAlertController(title: "Error", message: "Please fill all the fields", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            present(alert, animated: true, completion: nil)
        }
        
        
       
    }
    
    @objc func imageTapped(){
        
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = .photoLibrary
        picker.allowsEditing = true
        present(picker, animated: true, completion: nil)
        
    }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        
        if let image = info[.originalImage] as? UIImage{
            
            selectimage.image = image
            dismiss(animated: true, completion: nil)
        }
    }
    

}

extension UIViewController {
    func hideKeyboardWhenTappedAround() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
}
