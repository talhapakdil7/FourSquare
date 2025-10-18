//
//  PlacesVC.swift
//  FourSquare
//
//  Created by Talha Pakdil on 12.10.2025.
//

import UIKit
import ParseCore

class PlacesVC: UIViewController,UITableViewDelegate,UITableViewDataSource {
   

    
    @IBOutlet weak var tableView: UITableView!
    
    var placeNameArray = [String]()
    var placeIdArray = [String]()
    var selectedaplaceId = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        
        
        navigationController?.navigationBar.topItem?.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        
        navigationController?.navigationBar.topItem?.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(logout))
        
        tableView.dataSource = self
        tableView.delegate = self
        getdataFromParse()
    }
    
  @objc func addTapped(){
      performSegue(withIdentifier: "toaddPlace", sender: nil)
      
    }
    
    func getdataFromParse(){
        
        
        let query = PFQuery(className: "Places")
        query.findObjectsInBackground { (objects, error) in
            
            if error != nil{
                self.MakeAler(titleInput: "hata", messageInput: error?.localizedDescription ?? "hata")
            }
            else{
                
                self.placeNameArray.removeAll()
                self.placeIdArray.removeAll()
                
                for object in objects ?? [PFObject](){
                    
                    if let placename = object.object(forKey: "name") as! String?{
                        
                        if let placeid = object.objectId as String?{
                            
                            self.placeNameArray.append(placename)
                            self.placeIdArray.append(placeid)
                            
                            
                        }
                        
                    }
                    
                    
                }
                self.tableView.reloadData()
            }
            
        }
        
        
        
        
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        selectedaplaceId = self.placeIdArray[indexPath.row]
        self.performSegue(withIdentifier: "toDetailVC", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "toDetailVC"{
            if let navController = segue.destination as? UINavigationController,
               let destinationvc = navController.topViewController as? detailsVC {
                destinationvc.chosenplaceId = selectedaplaceId
            }
        }
    }
    
    
   
    
    
   @objc func logout(){
       PFUser.logOutInBackground { (error) in
           if error == nil{
               
               
               self.performSegue(withIdentifier: "tovViewController", sender: nil)
               
               
               
           }
           else{
               
               self.MakeAler(titleInput: "hata", messageInput: error?.localizedDescription ?? "hata")
               
           }
       }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return self.placeNameArray.count
        
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
     
        let cell = UITableViewCell()
        cell.textLabel?.text = self.placeNameArray[indexPath.row]
        
        return cell
    }
    
    
    
    
    func MakeAler(titleInput:String, messageInput:String){
        
        let alert = UIAlertController(title: titleInput, message:messageInput, preferredStyle: .alert)
        let okButton = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okButton)
        
        present(alert,animated: true , completion: nil)
        
        
    }

}
