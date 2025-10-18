//
//  ViewController.swift
//  FourSquare
//
//  Created by Talha Pakdil on 12.10.2025.
//

import UIKit
import ParseCore

class SignUp: UIViewController {

    
    
    @IBOutlet weak var usernameText: UITextField!
    
    
    @IBOutlet weak var passwordText: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
            
        }
            
        
    @IBAction func signInClicked(_ sender: Any) {
        
        if usernameText.text != "" || passwordText.text != "" {
            
            
            
            PFUser.logInWithUsername(inBackground: self.usernameText.text!, password: self.passwordText.text!) { (user, error) in
                
                if error != nil {
                    
                    self.MakeAler(titleInput: "uyari", messageInput: error!.localizedDescription)
                    
                    
                }
                else {
                    self.performSegue(withIdentifier: "toPlacesVC", sender: nil)
                }
                
                
             
            }
            
        }
        else{
            
            MakeAler(titleInput: "Uyarı", messageInput: "fill the form  !")
          
        }
        
        
        
        
        
        
        
    }
    
        
    @IBAction func signUpClicked(_ sender: Any) {
        
        
        if usernameText.text != "" || passwordText.text != "" {
            
            let user = PFUser()
            
            user.username = self.usernameText.text!
            user.password = self.passwordText.text!
            
            user.signUpInBackground { (success, error) in
                
                if error != nil{
                    
                    
                    
                    
                    self.MakeAler(titleInput: "uyarı", messageInput: error?.localizedDescription ?? "uyarı")
                    
                }
                
                else{
                    
                   
                    print("giris basarili")
                    
                }
            }
            
            
            
            
            
        }
        else{
            MakeAler(titleInput: "Uyarı", messageInput: "fill the form  !")
        }
        
        
        
        
        
        
    }
    
    
    
    
    func MakeAler(titleInput:String, messageInput:String){
        
        let alert = UIAlertController(title: titleInput, message:messageInput, preferredStyle: .alert)
        let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okButton)
        
        present(alert,animated: true , completion: nil)
        
        
    }
    
    }


    
    
   
    
    
      


